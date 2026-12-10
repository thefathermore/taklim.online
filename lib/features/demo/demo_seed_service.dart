import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/clock/clock.dart';
import '../../core/constants.dart';
import '../../core/db/app_database.dart';
import '../../core/utils/date_key.dart';
import '../ingestion/data/ai_provider.dart';
import '../playback/data/stream_resolver.dart';

class DemoFakeStreamResolver implements StreamResolver {
  DemoFakeStreamResolver(this._localAudioPath);

  final String _localAudioPath;

  @override
  Future<ResolvedAudioStream> resolveAudioStream(String youtubeVideoId) async {
    return ResolvedAudioStream(
      uri: Uri.file(_localAudioPath),
      isLocalFile: true,
      mimeType: 'audio/wav',
    );
  }
}

class DemoFakeAiProvider implements AiProvider {
  @override
  Future<bool> testApiKey(String apiKey) async => true;

  @override
  Future<List<AiChunkDraft>> generateChunksFromYoutubeVideo({
    required String youtubeVideoId,
    required int windowStartSec,
    required int windowEndSec,
    required String quizLanguage,
    String? validationErrorFeedback,
  }) async =>
      const [];

  @override
  Future<List<AiChunkDraft>> generateChunksFromTranscript({
    required String videoTitle,
    required int durationSec,
    required String timestampedTranscript,
    required String quizLanguage,
    String? validationErrorFeedback,
  }) async =>
      const [];

  @override
  Future<List<AiChunkDraft>> generateQuizzesForFixedSlices({
    required String youtubeVideoId,
    required List<FixedSliceSpec> slices,
    required String quizLanguage,
    String? transcript,
  }) async =>
      const [];

  @override
  Future<List<AiQuestionDraft>> generateWeeklyQuiz({
    required List<String> chunkTitlesAndKeyPoints,
    required List<String> existingDailyQuestions,
    required String quizLanguage,
    required int questionCount,
  }) async {
    return List.generate(
      questionCount,
      (i) => AiQuestionDraft(
        question:
            'Weekly Synthesis ${i + 1}: How do short daily sessions compound over time?',
        options: const [
          'Consistent small steps build lasting mastery without burnout',
          'Longer irregular marathons replace daily recall',
          'Skipping quizzes improves retention',
          'Studying only once a month is optimal',
        ],
        correctIndex: 0,
        explanation:
            'Pairing a 15-minute daily habit with immediate active recall compounds knowledge steadily.',
      ),
    );
  }

  @override
  Future<List<SerializedPdfMatchResult>> matchSerializedPdfsToChunks({
    required List<ChunkSummaryForMatch> chunks,
    required List<DocumentSummaryForMatch> documents,
  }) async =>
      const [];

  @override
  Future<List<EbookPageRangeResult>> matchEbookPagesToChunks({
    required List<ChunkSummaryForMatch> chunks,
    required String ebookOutlineOrHeadings,
    required int totalPages,
  }) async =>
      const [];
}

class DemoSeedService {
  DemoSeedService({
    required this.db,
    required this.clock,
  });

  final AppDatabase db;
  final Clock clock;

  Future<String> ensureDemoAudioFile() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'demo', 'sample_lesson.wav'));
    if (!await file.exists()) {
      await file.parent.create(recursive: true);
      final bytes = await rootBundle.load('assets/demo/sample_lesson.wav');
      await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
    }
    return file.path;
  }

  Future<String> _ensureDemoPdfFile() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'demo', 'sample_ebook.pdf'));
    if (!await file.exists()) {
      await file.parent.create(recursive: true);
      final bytes = await rootBundle.load('assets/demo/sample_ebook.pdf');
      await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
    }
    return file.path;
  }

  Future<int> startDemoProgram() async {
    final existing = await (db.select(db.programs)
          ..where((t) => t.isDemo.equals(true))
          ..limit(1))
        .getSingleOrNull();
    if (existing != null) {
      await _switchToProgram(existing.id);
      return existing.id;
    }

    final now = clock.now();
    final today = DateKey.fromDateTime(now);
    final pdfPath = await _ensureDemoPdfFile();
    await ensureDemoAudioFile();

    // Pause any currently active program cleanly.
    final settings = await db.getOrCreateSettings();
    if (settings.activeProgramId != null) {
      await _pauseProgram(settings.activeProgramId!, now);
    }

    final programId = await db.into(db.programs).insert(
          ProgramsCompanion.insert(
            name: 'Demo: Foundations of Deep Focus',
            quizLanguage: const Value('English'),
            preferredMode: const Value('listen'),
            status: const Value('active'),
            isDemo: const Value(true),
            createdAt: now,
          ),
        );

    await db.into(db.programConfigVersions).insert(
          ProgramConfigVersionsCompanion.insert(
            programId: programId,
            windowStartMin: AppConstants.defaultWindowStartMin,
            windowEndMin: AppConstants.defaultWindowEndMin,
            reminderLeadMin: AppConstants.defaultReminderLeadMin,
            holidayWeekday: AppConstants.defaultHolidayWeekday,
            quizWeekday: AppConstants.defaultQuizWeekday,
            effectiveFromDate: today.toYmd(),
          ),
        );

    await db.into(db.programActivationPeriods).insert(
          ProgramActivationPeriodsCompanion.insert(
            programId: programId,
            activatedAt: now,
            activatedDate: today.toYmd(),
          ),
        );

    final sourceId = await db.into(db.sources).insert(
          SourcesCompanion.insert(
            programId: programId,
            youtubeVideoId: 'demo_video_01',
            title: 'Building a 15-Minute Daily Ritual',
            thumbnailUrl: '',
            durationSec: 120,
            sortOrder: 0,
            status: const Value('ready'),
          ),
        );

    final docId = await db.into(db.programDocuments).insert(
          ProgramDocumentsCompanion.insert(
            programId: programId,
            docRole: 'ebook',
            origin: 'localFile',
            title: 'Habit Foundations Companion.pdf',
            localPath: pdfPath,
            pageCount: const Value(5),
            downloadStatus: const Value('ready'),
            createdAt: now,
          ),
        );

    final titles = [
      '1. Foundations of Daily Habits',
      '2. Morning Anchors & Focus',
      '3. Active Recall After Listening',
      '4. Weekly Synthesis Thinking',
      '5. Gentle Recovery & Rest Days',
      '6. Protecting Your Window',
      '7. Listening Without Distraction',
      '8. Connecting Notes to Memory',
      '9. Steady Progress Over Intensity',
      '10. Sustaining a Multi-Year Streak',
    ];

    for (var i = 0; i < titles.length; i++) {
      final chunkId = await db.into(db.chunks).insert(
            ChunksCompanion.insert(
              programId: programId,
              sourceId: sourceId,
              chunkIndex: i,
              globalOrder: i,
              startSec: 0,
              endSec: 12,
              title: titles[i],
              keyPointsJson: jsonEncode([
                'Short 15-minute sessions beat irregular marathons.',
                'Immediate 2-question recall locks in key ideas.',
                'Rest days protect long-term consistency.',
              ]),
            ),
          );

      await db.into(db.questions).insert(
            QuestionsCompanion.insert(
              chunkId: Value(chunkId),
              questionText:
                  'What is the main advantage of a 15-minute daily learning cap?',
              optionsJson: jsonEncode([
                'It keeps the habit sustainable every day',
                'It replaces all reading',
                'It requires cramming on weekends',
                'It eliminates the need for recall',
              ]),
              correctIndex: 0,
              explanation:
                  'A strict 15-minute cap lowers friction so you can show up consistently every day.',
              sortOrder: 0,
            ),
          );

      await db.into(db.questions).insert(
            QuestionsCompanion.insert(
              chunkId: Value(chunkId),
              questionText:
                  'Why does the quiz unlock right after finishing the audio?',
              optionsJson: jsonEncode([
                'Immediate active recall strengthens retention',
                'To block progress if you miss one',
                'To extend the audio duration',
                'To skip reading notes',
              ]),
              correctIndex: 0,
              explanation:
                  'Recalling ideas right after listening reinforces memory traces immediately.',
              sortOrder: 1,
            ),
          );

      final page = (i % 5) + 1;
      await db.into(db.chunkDocumentLinks).insert(
            ChunkDocumentLinksCompanion.insert(
              chunkId: chunkId,
              documentId: docId,
              startPage: Value(page),
              endPage: Value(page),
              matchMethod: const Value('manual'),
              updatedAt: now,
            ),
          );
    }

    await db.updateSettings(
      AppSettingsCompanion(
        activeProgramId: Value(programId),
        onboardingCompleted: const Value(true),
      ),
    );
    return programId;
  }

  Future<void> _switchToProgram(int programId) async {
    final now = clock.now();
    final today = DateKey.fromDateTime(now);
    final settings = await db.getOrCreateSettings();
    if (settings.activeProgramId != null &&
        settings.activeProgramId != programId) {
      await _pauseProgram(settings.activeProgramId!, now);
    }
    await (db.update(db.programs)..where((t) => t.id.equals(programId)))
        .write(const ProgramsCompanion(status: Value('active')));
    await db.into(db.programActivationPeriods).insert(
          ProgramActivationPeriodsCompanion.insert(
            programId: programId,
            activatedAt: now,
            activatedDate: today.toYmd(),
          ),
        );
    await db.updateSettings(
      AppSettingsCompanion(activeProgramId: Value(programId)),
    );
  }

  Future<void> _pauseProgram(int programId, DateTime now) async {
    await (db.update(db.programs)..where((t) => t.id.equals(programId)))
        .write(const ProgramsCompanion(status: Value('paused')));
    final openSpan = await (db.select(db.programActivationPeriods)
          ..where(
            (t) => t.programId.equals(programId) & t.pausedDate.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .getSingleOrNull();
    if (openSpan != null) {
      await (db.update(db.programActivationPeriods)
            ..where((t) => t.id.equals(openSpan.id)))
          .write(
        ProgramActivationPeriodsCompanion(
          pausedAt: Value(now),
          pausedDate: Value(DateKey.fromDateTime(now).toYmd()),
        ),
      );
    }
  }
}

final demoSeedServiceProvider = Provider<DemoSeedService>((ref) {
  return DemoSeedService(
    db: ref.watch(appDatabaseProvider),
    clock: ref.watch(clockNotifierProvider),
  );
});
