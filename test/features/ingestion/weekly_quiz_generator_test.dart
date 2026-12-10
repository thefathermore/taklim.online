import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_streak/core/clock/clock.dart';
import 'package:tiny_streak/core/db/app_database.dart';
import 'package:tiny_streak/core/utils/date_key.dart';
import 'package:tiny_streak/features/ingestion/application/weekly_quiz_generator.dart';
import 'package:tiny_streak/features/ingestion/data/ai_provider.dart';

class _WeeklyFakeAi implements AiProvider {
  List<String> receivedDailyQuestions = [];
  int calls = 0;

  @override
  Future<List<AiQuestionDraft>> generateWeeklyQuiz({
    required List<String> chunkTitlesAndKeyPoints,
    required List<String> existingDailyQuestions,
    required String quizLanguage,
    required int questionCount,
  }) async {
    calls++;
    receivedDailyQuestions = existingDailyQuestions;
    return List.generate(
      questionCount,
      (i) => AiQuestionDraft(
        question: 'Weekly synthesis Q$i',
        options: const ['Opt 1', 'Opt 2', 'Opt 3', 'Opt 4'],
        correctIndex: i % 4,
        explanation: 'Connects concepts across lessons.',
      ),
    );
  }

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
  Future<List<AiChunkDraft>> generateChunksFromYoutubeVideo({
    required String youtubeVideoId,
    required int windowStartSec,
    required int windowEndSec,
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
  Future<List<EbookPageRangeResult>> matchEbookPagesToChunks({
    required List<ChunkSummaryForMatch> chunks,
    required String ebookOutlineOrHeadings,
    required int totalPages,
  }) async =>
      const [];

  @override
  Future<List<SerializedPdfMatchResult>> matchSerializedPdfsToChunks({
    required List<ChunkSummaryForMatch> chunks,
    required List<DocumentSummaryForMatch> documents,
  }) async =>
      const [];

  @override
  Future<bool> testApiKey(String apiKey) async => true;
}

void main() {
  test('WeeklyQuizGenerator passes daily questions as anti-repeat and caches',
      () async {
    final db = AppDatabase(NativeDatabase.memory());
    await db.getOrCreateSettings();
    final ai = _WeeklyFakeAi();
    final clock = OverridableClock(initialNow: DateTime(2026, 12, 10, 5, 0));
    final gen = WeeklyQuizGenerator(db: db, aiProvider: ai, clock: clock);

    final programId = await db.into(db.programs).insert(
          ProgramsCompanion.insert(name: 'P', createdAt: clock.now()),
        );
    final sourceId = await db.into(db.sources).insert(
          SourcesCompanion.insert(
            programId: programId,
            youtubeVideoId: 'vid12345678',
            title: 'S',
            thumbnailUrl: 'u',
            durationSec: 600,
            sortOrder: 0,
          ),
        );
    final c1 = await db.into(db.chunks).insert(
          ChunksCompanion.insert(
            programId: programId,
            sourceId: sourceId,
            chunkIndex: 0,
            globalOrder: 0,
            startSec: 0,
            endSec: 600,
            title: 'Chunk 1',
            keyPointsJson: jsonEncode(['KP1', 'KP2', 'KP3']),
          ),
        );
    await db.into(db.questions).insert(
          QuestionsCompanion.insert(
            chunkId: Value(c1),
            questionText: 'Daily question 1?',
            optionsJson: jsonEncode(['A', 'B', 'C', 'D']),
            correctIndex: 0,
            explanation: 'E',
            sortOrder: 0,
          ),
        );

    final quiz = await gen.ensureWeeklyQuiz(
      programId: programId,
      quizDate: const DateKey(2026, 12, 12),
      coveredChunkIndices: [0],
      questionCount: 5,
    );

    expect(quiz, isNotNull);
    expect(ai.calls, 1);
    expect(ai.receivedDailyQuestions, ['Daily question 1?']);

    // Second call uses cached quiz without calling AI again.
    await gen.ensureWeeklyQuiz(
      programId: programId,
      quizDate: const DateKey(2026, 12, 12),
      coveredChunkIndices: [0],
    );
    expect(ai.calls, 1);

    await db.close();
  });
}
