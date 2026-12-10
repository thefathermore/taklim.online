import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/clock.dart';
import '../../../core/constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/date_key.dart';
import '../data/ai_provider.dart';

class WeeklyQuizGenerator {
  WeeklyQuizGenerator({
    required AppDatabase db,
    required AiProvider aiProvider,
    required Clock clock,
  })  : _db = db, // ignore: prefer_initializing_formals
        _ai = aiProvider,
        _clock = clock; // ignore: prefer_initializing_formals

  final AppDatabase _db;
  final AiProvider _ai;
  final Clock _clock;

  /// Generates and caches a weekly quiz for [quizDate] covering
  /// [coveredChunkIndices] (0-based global orders) if not already cached.
  Future<WeeklyQuiz?> ensureWeeklyQuiz({
    required int programId,
    required DateKey quizDate,
    required List<int> coveredChunkIndices,
    int questionCount = AppConstants.defaultWeeklyQuizCount,
  }) async {
    if (coveredChunkIndices.isEmpty) return null;
    final ymd = quizDate.toYmd();

    final existing = await (_db.select(_db.weeklyQuizzes)
          ..where(
            (t) => t.programId.equals(programId) & t.quizDate.equals(ymd),
          )
          ..limit(1))
        .getSingleOrNull();
    if (existing != null && existing.status == 'ready') {
      return existing;
    }

    final program = await (_db.select(_db.programs)
          ..where((t) => t.id.equals(programId)))
        .getSingleOrNull();
    if (program == null) return null;

    final allChunks = await (_db.select(_db.chunks)
          ..where((t) => t.programId.equals(programId))
          ..orderBy([(t) => OrderingTerm.asc(t.globalOrder)]))
        .get();

    final coveredChunks = <Chunk>[];
    for (final idx in coveredChunkIndices) {
      if (idx >= 0 && idx < allChunks.length) {
        coveredChunks.add(allChunks[idx]);
      }
    }
    if (coveredChunks.isEmpty) return null;

    final summaries = <String>[];
    final dailyQuestions = <String>[];
    for (final c in coveredChunks) {
      final kps = (jsonDecode(c.keyPointsJson) as List<dynamic>)
          .map((e) => e.toString())
          .join('; ');
      summaries.add('Lesson "${c.title}": $kps');

      final qs = await (_db.select(_db.questions)
            ..where((t) => t.chunkId.equals(c.id)))
          .get();
      dailyQuestions.addAll(qs.map((q) => q.questionText));
    }

    final generated = await _ai.generateWeeklyQuiz(
      chunkTitlesAndKeyPoints: summaries,
      existingDailyQuestions: dailyQuestions,
      quizLanguage: program.quizLanguage,
      questionCount: questionCount.clamp(4, 6),
    );

    return _db.transaction(() async {
      final quizId = existing?.id ??
          await _db.into(_db.weeklyQuizzes).insert(
                WeeklyQuizzesCompanion.insert(
                  programId: programId,
                  quizDate: ymd,
                  coveredChunkIdsJson:
                      jsonEncode(coveredChunks.map((c) => c.id).toList()),
                  status: const Value('ready'),
                  createdAt: _clock.now(),
                ),
              );

      if (existing != null) {
        await (_db.delete(_db.questions)
              ..where((t) => t.weeklyQuizId.equals(quizId)))
            .go();
        await (_db.update(_db.weeklyQuizzes)
              ..where((t) => t.id.equals(quizId)))
            .write(const WeeklyQuizzesCompanion(status: Value('ready')));
      }

      for (var i = 0; i < generated.length; i++) {
        final q = generated[i];
        await _db.into(_db.questions).insert(
              QuestionsCompanion.insert(
                weeklyQuizId: Value(quizId),
                questionText: q.question,
                optionsJson: jsonEncode(q.options),
                correctIndex: q.correctIndex,
                explanation: q.explanation,
                sortOrder: i,
              ),
            );
      }

      return (_db.select(_db.weeklyQuizzes)..where((t) => t.id.equals(quizId)))
          .getSingle();
    });
  }
}

final weeklyQuizGeneratorProvider = Provider<WeeklyQuizGenerator>((ref) {
  return WeeklyQuizGenerator(
    db: ref.watch(appDatabaseProvider),
    aiProvider: ref.watch(aiProviderProvider),
    clock: ref.watch(clockNotifierProvider),
  );
});
