import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/clock.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/date_key.dart';
import '../../streak/models/streak_models.dart';
import '../../streak/streak_engine.dart';
import '../../streak/streak_policy.dart';

class TodayDashboardState {
  const TodayDashboardState({
    required this.program,
    required this.evaluation,
    required this.chunks,
    required this.sources,
    required this.latestConfig,
    required this.isAiResting,
    required this.needsManualTranscriptSourceId,
  });

  final Program? program;
  final StreakEvaluation? evaluation;
  final List<Chunk> chunks;
  final List<Source> sources;
  final ProgramConfigVersion? latestConfig;
  final bool isAiResting;
  final int? needsManualTranscriptSourceId;

  Chunk? get todayChunk {
    final idx = evaluation?.todayEntry?.chunkIndex;
    if (idx == null || idx < 0 || idx >= chunks.length) return null;
    return chunks[idx];
  }
}

final activeProgramProvider = StreamProvider<Program?>((ref) async* {
  final db = ref.watch(appDatabaseProvider);
  await for (final settings in db.watchSettings()) {
    final id = settings?.activeProgramId;
    if (id == null) {
      yield null;
    } else {
      yield await (db.select(db.programs)..where((t) => t.id.equals(id)))
          .getSingleOrNull();
    }
  }
});

final todayDashboardProvider = StreamProvider<TodayDashboardState>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final clock = ref.watch(clockNotifierProvider);

  return db.watchSettings().asyncMap((settings) async {
    final programId = settings?.activeProgramId;
    if (programId == null) {
      return const TodayDashboardState(
        program: null,
        evaluation: null,
        chunks: [],
        sources: [],
        latestConfig: null,
        isAiResting: false,
        needsManualTranscriptSourceId: null,
      );
    }

    final program = await (db.select(db.programs)
          ..where((t) => t.id.equals(programId)))
        .getSingleOrNull();
    if (program == null) {
      return const TodayDashboardState(
        program: null,
        evaluation: null,
        chunks: [],
        sources: [],
        latestConfig: null,
        isAiResting: false,
        needsManualTranscriptSourceId: null,
      );
    }

    final configs = await (db.select(db.programConfigVersions)
          ..where((t) => t.programId.equals(programId))
          ..orderBy([(t) => OrderingTerm.asc(t.effectiveFromDate)]))
        .get();
    final spans = await (db.select(db.programActivationPeriods)
          ..where((t) => t.programId.equals(programId)))
        .get();
    final records = await (db.select(db.dayRecords)
          ..where((t) => t.programId.equals(programId)))
        .get();
    final chunks = await (db.select(db.chunks)
          ..where((t) => t.programId.equals(programId))
          ..orderBy([(t) => OrderingTerm.asc(t.globalOrder)]))
        .get();
    final sources = await (db.select(db.sources)
          ..where((t) => t.programId.equals(programId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    final jobs = await (db.select(db.ingestionJobs)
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
      totalChunksCount: chunks.length,
      nowLocal: clock.now(),
      policy: const NoFreezePolicy(),
      availableFreezeTokens: program.freezeTokens,
    );

    final isAiResting = jobs.any((j) => j.status == 'rateLimited');
    final manualSource = sources
        .where((s) => s.status == 'needsManualTranscript')
        .firstOrNull;

    return TodayDashboardState(
      program: program,
      evaluation: eval,
      chunks: chunks,
      sources: sources,
      latestConfig: configs.isNotEmpty ? configs.last : null,
      isAiResting: isAiResting,
      needsManualTranscriptSourceId: manualSource?.id,
    );
  });
});
