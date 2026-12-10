import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/clock.dart';
import '../../../core/constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/date_key.dart';
import '../../programs/data/youtube_metadata_source.dart';
import '../../streak/models/streak_models.dart';
import '../../streak/streak_engine.dart';
import '../data/ai_provider.dart';
import 'chunk_validator.dart';

class IngestionQueueStatus {
  const IngestionQueueStatus({
    this.isRunning = false,
    this.isAiResting = false,
    this.restingMessage,
    this.needsManualTranscriptSourceId,
  });

  final bool isRunning;
  final bool isAiResting;
  final String? restingMessage;
  final int? needsManualTranscriptSourceId;
}

class IngestionQueueService {
  IngestionQueueService({
    required AppDatabase db,
    required AiProvider aiProvider,
    required YouTubeMetadataSource metadataSource,
    required Clock clock,
  })  : _db = db, // ignore: prefer_initializing_formals
        _ai = aiProvider,
        _metadata = metadataSource,
        _clock = clock; // ignore: prefer_initializing_formals

  final AppDatabase _db;
  final AiProvider _ai;
  final YouTubeMetadataSource _metadata;
  final Clock _clock;

  bool _processing = false;

  /// Ensures at least [AppConstants.lookaheadLessonDays] future lesson chunks
  /// are prepared for [programId], processing one source video at a time.
  Future<IngestionQueueStatus> processLookahead(int programId) async {
    if (_processing) return const IngestionQueueStatus(isRunning: true);
    _processing = true;

    try {
      final program = await (_db.select(_db.programs)
            ..where((t) => t.id.equals(programId)))
          .getSingleOrNull();
      if (program == null || program.isDemo) {
        return const IngestionQueueStatus();
      }

      // Recover any jobs left in 'running' from an unexpected app kill.
      await (_db.update(_db.ingestionJobs)
            ..where(
              (t) =>
                  t.programId.equals(programId) & t.status.equals('running'),
            ))
          .write(
        IngestionJobsCompanion(
          status: const Value('queued'),
          updatedAt: Value(_clock.now()),
        ),
      );

      while (true) {
        final now = _clock.now();
        final todayKey = DateKey.fromDateTime(now);
        final preparedChunks = await (_db.select(_db.chunks)
              ..where((t) => t.programId.equals(programId))
              ..orderBy([(t) => OrderingTerm.asc(t.globalOrder)]))
            .get();

        // Check how many chunks are still ahead of current schedule cursor.
        final remainingAhead = await _remainingUnservedChunksCount(
          programId: programId,
          totalChunksCount: preparedChunks.length,
          now: now,
        );

        if (remainingAhead >= AppConstants.lookaheadLessonDays) {
          return const IngestionQueueStatus();
        }

        final nextSource = await (_db.select(_db.sources)
              ..where(
                (t) =>
                    t.programId.equals(programId) &
                    t.status.equals('pending'),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)])
              ..limit(1))
            .getSingleOrNull();

        if (nextSource == null) {
          final manualSource = await (_db.select(_db.sources)
                ..where(
                  (t) =>
                      t.programId.equals(programId) &
                      t.status.equals('needsManualTranscript'),
                )
                ..limit(1))
              .getSingleOrNull();
          return IngestionQueueStatus(
            needsManualTranscriptSourceId: manualSource?.id,
          );
        }

        // Check daily free-tier video seconds quota.
        final settings = await _db.getOrCreateSettings();
        final usedToday = settings.dailyVideoSecondsDate == todayKey.toYmd()
            ? settings.dailyVideoSecondsUsed
            : 0;
        if (usedToday >= AppConstants.maxDailyFreeVideoSeconds &&
            nextSource.manualTranscript == null) {
          await _upsertJob(
            programId: programId,
            sourceId: nextSource.id,
            status: 'rateLimited',
            lastError: 'Daily free video limit reached.',
            nextRetryAt: todayKey.addDays(1).toLocalDateTime(0),
          );
          return const IngestionQueueStatus(
            isAiResting: true,
            restingMessage: "AI is resting, we'll continue tomorrow",
          );
        }

        // Respect existing retryAt backoff if rate-limited.
        final existingJob = await (_db.select(_db.ingestionJobs)
              ..where(
                (t) =>
                    t.programId.equals(programId) &
                    t.sourceId.equals(nextSource.id),
              )
              ..limit(1))
            .getSingleOrNull();
        if (existingJob?.status == 'rateLimited' &&
            existingJob?.nextRetryAt != null &&
            now.isBefore(existingJob!.nextRetryAt!)) {
          return const IngestionQueueStatus(
            isAiResting: true,
            restingMessage: "AI is resting, we'll continue tomorrow",
          );
        }

        await _upsertJob(
          programId: programId,
          sourceId: nextSource.id,
          status: 'running',
        );

        try {
          await _ingestSource(
            program: program,
            source: nextSource,
            startingGlobalOrder: preparedChunks.length,
          );
          await _upsertJob(
            programId: programId,
            sourceId: nextSource.id,
            status: 'done',
          );
        } on RateLimitException catch (e) {
          final attempts = (existingJob?.attempts ?? 0) + 1;
          final backoff = e.retryAfter ??
              Duration(minutes: (5 * (1 << (attempts - 1))).clamp(5, 1440));
          await _upsertJob(
            programId: programId,
            sourceId: nextSource.id,
            status: 'rateLimited',
            attempts: attempts,
            nextRetryAt: now.add(backoff),
            lastError: e.message,
          );
          return const IngestionQueueStatus(
            isAiResting: true,
            restingMessage: "AI is resting, we'll continue tomorrow",
          );
        }
      }
    } finally {
      _processing = false;
    }
  }

  /// Submits a user-pasted transcript for a source in `needsManualTranscript`
  /// state and immediately ingests it.
  Future<void> submitManualTranscript({
    required int sourceId,
    required String transcript,
  }) async {
    await (_db.update(_db.sources)..where((t) => t.id.equals(sourceId))).write(
      SourcesCompanion(
        manualTranscript: Value(transcript.trim()),
        status: const Value('pending'),
        statusMessage: const Value(null),
      ),
    );
    final source = await (_db.select(_db.sources)
          ..where((t) => t.id.equals(sourceId)))
        .getSingle();
    await processLookahead(source.programId);
  }

  Future<void> skipSource(int sourceId) async {
    await (_db.update(_db.sources)..where((t) => t.id.equals(sourceId))).write(
      const SourcesCompanion(
        status: Value('skipped'),
        statusMessage: Value('Skipped by user'),
      ),
    );
  }

  Future<void> _ingestSource({
    required Program program,
    required Source source,
    required int startingGlobalOrder,
  }) async {
    final manual = source.manualTranscript;
    List<AiChunkDraft> finalDrafts;

    if (manual != null && manual.isNotEmpty) {
      finalDrafts = await _ingestViaTranscript(
        source: source,
        transcript: manual,
        quizLanguage: program.quizLanguage,
      );
    } else {
      try {
        finalDrafts = await _ingestViaYoutubeVideo(
          source: source,
          quizLanguage: program.quizLanguage,
        );
        await _recordDailyVideoSeconds(source.durationSec);
      } on VideoInaccessibleException {
        // Tier 2: Fall back to YouTube captions transcript.
        final captions = await _metadata.fetchCaptionsTranscript(
          source.youtubeVideoId,
          preferredLang: program.quizLanguage,
        );
        if (captions != null && captions.isNotEmpty) {
          finalDrafts = await _ingestViaTranscript(
            source: source,
            transcript: captions,
            quizLanguage: program.quizLanguage,
          );
        } else {
          // Tier 3: Ask user for manual transcript or skip.
          await (_db.update(_db.sources)
                ..where((t) => t.id.equals(source.id)))
              .write(
            const SourcesCompanion(
              status: Value('needsManualTranscript'),
              statusMessage: Value(
                'Video is private/restricted and has no captions. Paste a transcript or skip.',
              ),
            ),
          );
          await _upsertJob(
            programId: program.id,
            sourceId: source.id,
            status: 'needsManualTranscript',
          );
          return;
        }
      }
    }

    await _db.transaction(() async {
      var order = startingGlobalOrder;
      for (var i = 0; i < finalDrafts.length; i++) {
        final draft = finalDrafts[i];
        final chunkId = await _db.into(_db.chunks).insert(
              ChunksCompanion.insert(
                programId: program.id,
                sourceId: source.id,
                chunkIndex: i,
                globalOrder: order++,
                startSec: draft.startSec,
                endSec: draft.endSec,
                title: draft.title,
                keyPointsJson: jsonEncode(draft.keyPoints),
              ),
            );
        for (var qIdx = 0; qIdx < draft.questions.length; qIdx++) {
          final q = draft.questions[qIdx];
          await _db.into(_db.questions).insert(
                QuestionsCompanion.insert(
                  chunkId: Value(chunkId),
                  questionText: q.question,
                  optionsJson: jsonEncode(q.options),
                  correctIndex: q.correctIndex,
                  explanation: q.explanation,
                  sortOrder: qIdx,
                ),
              );
        }
      }
      await (_db.update(_db.sources)..where((t) => t.id.equals(source.id)))
          .write(const SourcesCompanion(status: Value('ready')));
    });
  }

  Future<List<AiChunkDraft>> _ingestViaYoutubeVideo({
    required Source source,
    required String quizLanguage,
  }) async {
    final total = source.durationSec;
    final windows = <(int, int)>[];
    if (total > AppConstants.longVideoThresholdSec) {
      var start = 0;
      while (start < total) {
        final end = (start + AppConstants.ingestionWindowSec).clamp(0, total);
        windows.add((start, end));
        start = end;
      }
    } else {
      windows.add((0, total));
    }

    final allChunks = <AiChunkDraft>[];
    for (final (winStart, winEnd) in windows) {
      final firstAttempt = await _ai.generateChunksFromYoutubeVideo(
        youtubeVideoId: source.youtubeVideoId,
        windowStartSec: winStart,
        windowEndSec: winEnd,
        quizLanguage: quizLanguage,
      );
      final check1 = ChunkValidator.validate(
        chunks: firstAttempt,
        windowStartSec: winStart,
        windowEndSec: winEnd,
      );
      if (check1.isValid) {
        allChunks.addAll(check1.normalizedChunks);
        continue;
      }

      // Retry once with validation feedback.
      final secondAttempt = await _ai.generateChunksFromYoutubeVideo(
        youtubeVideoId: source.youtubeVideoId,
        windowStartSec: winStart,
        windowEndSec: winEnd,
        quizLanguage: quizLanguage,
        validationErrorFeedback: check1.errorMessage,
      );
      final check2 = ChunkValidator.validate(
        chunks: secondAttempt,
        windowStartSec: winStart,
        windowEndSec: winEnd,
      );
      if (check2.isValid) {
        allChunks.addAll(check2.normalizedChunks);
        continue;
      }

      // Fallback: fixed 12-minute slices + quiz-only call.
      final slices = ChunkValidator.buildFixed12MinSlices(
        windowStartSec: winStart,
        windowEndSec: winEnd,
      );
      final fallbackChunks = await _ai.generateQuizzesForFixedSlices(
        youtubeVideoId: source.youtubeVideoId,
        slices: slices,
        quizLanguage: quizLanguage,
      );
      allChunks.addAll(fallbackChunks);
    }
    return allChunks;
  }

  Future<List<AiChunkDraft>> _ingestViaTranscript({
    required Source source,
    required String transcript,
    required String quizLanguage,
  }) async {
    final firstAttempt = await _ai.generateChunksFromTranscript(
      videoTitle: source.title,
      durationSec: source.durationSec,
      timestampedTranscript: transcript,
      quizLanguage: quizLanguage,
    );
    final check1 = ChunkValidator.validate(
      chunks: firstAttempt,
      windowStartSec: 0,
      windowEndSec: source.durationSec,
    );
    if (check1.isValid) return check1.normalizedChunks;

    final secondAttempt = await _ai.generateChunksFromTranscript(
      videoTitle: source.title,
      durationSec: source.durationSec,
      timestampedTranscript: transcript,
      quizLanguage: quizLanguage,
      validationErrorFeedback: check1.errorMessage,
    );
    final check2 = ChunkValidator.validate(
      chunks: secondAttempt,
      windowStartSec: 0,
      windowEndSec: source.durationSec,
    );
    if (check2.isValid) return check2.normalizedChunks;

    final slices = ChunkValidator.buildFixed12MinSlices(
      windowStartSec: 0,
      windowEndSec: source.durationSec,
    );
    return _ai.generateQuizzesForFixedSlices(
      youtubeVideoId: source.youtubeVideoId,
      slices: slices,
      quizLanguage: quizLanguage,
      transcript: transcript,
    );
  }

  Future<int> _remainingUnservedChunksCount({
    required int programId,
    required int totalChunksCount,
    required DateTime now,
  }) async {
    final configs = await (_db.select(_db.programConfigVersions)
          ..where((t) => t.programId.equals(programId)))
        .get();
    final spans = await (_db.select(_db.programActivationPeriods)
          ..where((t) => t.programId.equals(programId)))
        .get();
    final records = await (_db.select(_db.dayRecords)
          ..where((t) => t.programId.equals(programId)))
        .get();

    final eval = StreakEngine.evaluate(
      configVersions: configs
          .map(
            (c) => ProgramConfigSnapshot(
              windowStartMin: c.windowStartMin,
              windowEndMin: c.windowEndMin,
              reminderLeadMin: c.reminderLeadMin,
              holidayWeekday: c.holidayWeekday,
              quizWeekday: c.quizWeekday,
              effectiveFromDate: DateKey.fromYmd(c.effectiveFromDate),
            ),
          )
          .toList(),
      activationSpans: spans
          .map(
            (s) => ProgramActivationSpan(
              activatedAt: s.activatedAt,
              activatedDate: DateKey.fromYmd(s.activatedDate),
              pausedAt: s.pausedAt,
              pausedDate:
                  s.pausedDate != null ? DateKey.fromYmd(s.pausedDate!) : null,
            ),
          )
          .toList(),
      completions: records
          .map(
            (r) => DayCompletionRecord(
              date: DateKey.fromYmd(r.dateYmd),
              listenedAt: r.listenedAt,
              quizAnsweredAt: r.quizAnsweredAt,
              score: r.score,
              totalQuestions: r.totalQuestions,
            ),
          )
          .toList(),
      totalChunksCount: totalChunksCount,
      nowLocal: now,
    );

    return (totalChunksCount - eval.nextChunkIndex).clamp(0, totalChunksCount);
  }

  Future<void> _recordDailyVideoSeconds(int durationSec) async {
    final todayYmd = DateKey.fromDateTime(_clock.now()).toYmd();
    final settings = await _db.getOrCreateSettings();
    final current = settings.dailyVideoSecondsDate == todayYmd
        ? settings.dailyVideoSecondsUsed
        : 0;
    await _db.updateSettings(
      AppSettingsCompanion(
        dailyVideoSecondsDate: Value(todayYmd),
        dailyVideoSecondsUsed: Value(current + durationSec),
      ),
    );
  }

  Future<void> _upsertJob({
    required int programId,
    required int sourceId,
    required String status,
    int? attempts,
    DateTime? nextRetryAt,
    String? lastError,
  }) async {
    final existing = await (_db.select(_db.ingestionJobs)
          ..where(
            (t) =>
                t.programId.equals(programId) & t.sourceId.equals(sourceId),
          )
          ..limit(1))
        .getSingleOrNull();

    if (existing == null) {
      await _db.into(_db.ingestionJobs).insert(
            IngestionJobsCompanion.insert(
              programId: programId,
              sourceId: Value(sourceId),
              jobType: 'videoChunking',
              status: Value(status),
              attempts: Value(attempts ?? 0),
              nextRetryAt: Value(nextRetryAt),
              lastError: Value(lastError),
              updatedAt: _clock.now(),
            ),
          );
    } else {
      await (_db.update(_db.ingestionJobs)
            ..where((t) => t.id.equals(existing.id)))
          .write(
        IngestionJobsCompanion(
          status: Value(status),
          attempts: attempts != null ? Value(attempts) : const Value.absent(),
          nextRetryAt: Value(nextRetryAt),
          lastError: Value(lastError),
          updatedAt: Value(_clock.now()),
        ),
      );
    }
  }
}

final ingestionQueueServiceProvider = Provider<IngestionQueueService>((ref) {
  return IngestionQueueService(
    db: ref.watch(appDatabaseProvider),
    aiProvider: ref.watch(aiProviderProvider),
    metadataSource: ref.watch(youtubeMetadataSourceProvider),
    clock: ref.watch(clockNotifierProvider),
  );
});
