import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_streak/core/clock/clock.dart';
import 'package:tiny_streak/core/db/app_database.dart';
import 'package:tiny_streak/features/ingestion/application/ingestion_queue_service.dart';
import 'package:tiny_streak/features/ingestion/data/ai_provider.dart';
import 'package:tiny_streak/features/programs/data/youtube_metadata_source.dart';

class _FakeAi implements AiProvider {
  int videoCalls = 0;
  int transcriptCalls = 0;
  int fixedSliceCalls = 0;
  List<AiChunkDraft> Function(int start, int end, int callIndex)? onVideo;
  String? captionsThrow;
  bool throwVideoInaccessible = false;
  RateLimitException? throwRateLimit;

  @override
  Future<List<AiChunkDraft>> generateChunksFromYoutubeVideo({
    required String youtubeVideoId,
    required int windowStartSec,
    required int windowEndSec,
    required String quizLanguage,
    String? validationErrorFeedback,
  }) async {
    videoCalls++;
    if (throwRateLimit != null) throw throwRateLimit!;
    if (throwVideoInaccessible) {
      throw const VideoInaccessibleException('Unlisted');
    }
    if (onVideo != null) {
      return onVideo!(windowStartSec, windowEndSec, videoCalls);
    }
    return [
      AiChunkDraft(
        startSec: windowStartSec,
        endSec: windowEndSec,
        title: 'Lesson $videoCalls',
        keyPoints: const ['K1', 'K2', 'K3'],
        questions: const [
          AiQuestionDraft(
            question: 'Q1?',
            options: ['A', 'B', 'C', 'D'],
            correctIndex: 0,
            explanation: 'Exp 1.',
          ),
          AiQuestionDraft(
            question: 'Q2?',
            options: ['A', 'B', 'C', 'D'],
            correctIndex: 1,
            explanation: 'Exp 2.',
          ),
        ],
      ),
    ];
  }

  @override
  Future<List<AiChunkDraft>> generateChunksFromTranscript({
    required String videoTitle,
    required int durationSec,
    required String timestampedTranscript,
    required String quizLanguage,
    String? validationErrorFeedback,
  }) async {
    transcriptCalls++;
    return [
      AiChunkDraft(
        startSec: 0,
        endSec: durationSec,
        title: 'From Transcript',
        keyPoints: const ['T1', 'T2', 'T3'],
        questions: const [
          AiQuestionDraft(
            question: 'TQ1?',
            options: ['A', 'B', 'C', 'D'],
            correctIndex: 0,
            explanation: 'Exp.',
          ),
          AiQuestionDraft(
            question: 'TQ2?',
            options: ['A', 'B', 'C', 'D'],
            correctIndex: 2,
            explanation: 'Exp.',
          ),
        ],
      ),
    ];
  }

  @override
  Future<List<AiChunkDraft>> generateQuizzesForFixedSlices({
    required String youtubeVideoId,
    required List<FixedSliceSpec> slices,
    required String quizLanguage,
    String? transcript,
  }) async {
    fixedSliceCalls++;
    return slices
        .map(
          (s) => AiChunkDraft(
            startSec: s.startSec,
            endSec: s.endSec,
            title: s.defaultTitle,
            keyPoints: const ['F1', 'F2', 'F3'],
            questions: const [
              AiQuestionDraft(
                question: 'FQ1?',
                options: ['A', 'B', 'C', 'D'],
                correctIndex: 0,
                explanation: 'Exp.',
              ),
              AiQuestionDraft(
                question: 'FQ2?',
                options: ['A', 'B', 'C', 'D'],
                correctIndex: 1,
                explanation: 'Exp.',
              ),
            ],
          ),
        )
        .toList();
  }

  @override
  Future<List<AiQuestionDraft>> generateWeeklyQuiz({
    required List<String> chunkTitlesAndKeyPoints,
    required List<String> existingDailyQuestions,
    required String quizLanguage,
    required int questionCount,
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

class _FakeMetadata implements YouTubeMetadataSource {
  String? captionsToReturn;

  @override
  Future<String?> fetchCaptionsTranscript(
    String videoId, {
    String? preferredLang,
  }) async =>
      captionsToReturn;

  @override
  Future<ResolvedVideoList> resolvePlaylistUrl(String playlistUrl) async =>
      const ResolvedVideoList(items: [], skipped: []);

  @override
  Future<ResolvedVideoList> resolveVideoUrls(List<String> videoUrls) async =>
      const ResolvedVideoList(items: [], skipped: []);
}

Future<(int programId, int sourceId)> _seedProgram(
  AppDatabase db, {
  int durationSec = 600,
}) async {
  final now = DateTime(2026, 12, 10, 5, 0);
  final programId = await db.into(db.programs).insert(
        ProgramsCompanion.insert(name: 'Test', createdAt: now),
      );
  await db.into(db.programConfigVersions).insert(
        ProgramConfigVersionsCompanion.insert(
          programId: programId,
          windowStartMin: 270,
          windowEndMin: 420,
          reminderLeadMin: 30,
          holidayWeekday: 7,
          quizWeekday: 6,
          effectiveFromDate: '2026-12-10',
        ),
      );
  await db.into(db.programActivationPeriods).insert(
        ProgramActivationPeriodsCompanion.insert(
          programId: programId,
          activatedAt: now,
          activatedDate: '2026-12-10',
        ),
      );
  final sourceId = await db.into(db.sources).insert(
        SourcesCompanion.insert(
          programId: programId,
          youtubeVideoId: 'vid12345678',
          title: 'Sample Video',
          thumbnailUrl: 'https://example.com/t.jpg',
          durationSec: durationSec,
          sortOrder: 0,
        ),
      );
  return (programId, sourceId);
}

void main() {
  late AppDatabase db;
  late _FakeAi ai;
  late _FakeMetadata meta;
  late OverridableClock clock;
  late IngestionQueueService service;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.getOrCreateSettings();
    ai = _FakeAi();
    meta = _FakeMetadata();
    clock = OverridableClock(initialNow: DateTime(2026, 12, 10, 5, 0));
    service = IngestionQueueService(
      db: db,
      aiProvider: ai,
      metadataSource: meta,
      clock: clock,
    );
  });

  tearDown(() async => db.close());

  test('processes <=15m video into 1 chunk with 2 questions', () async {
    final (programId, _) = await _seedProgram(db, durationSec: 700);
    await service.processLookahead(programId);

    final chunks = await db.select(db.chunks).get();
    final questions = await db.select(db.questions).get();
    expect(chunks.length, 1);
    expect(questions.length, 2);
  });

  test('windows >90m video into 45m segments', () async {
    final (programId, _) = await _seedProgram(db, durationSec: 6000);
    // Return 2 valid 450s-ish chunks per window
    ai.onVideo = (start, end, _) {
      if (end - start <= 900) {
        return [
          AiChunkDraft(
            startSec: start,
            endSec: end,
            title: 'End Part',
            keyPoints: const ['A', 'B', 'C'],
            questions: const [
              AiQuestionDraft(
                question: 'Q1?',
                options: ['1', '2', '3', '4'],
                correctIndex: 0,
                explanation: 'E1',
              ),
              AiQuestionDraft(
                question: 'Q2?',
                options: ['1', '2', '3', '4'],
                correctIndex: 1,
                explanation: 'E2',
              ),
            ],
          ),
        ];
      }
      final mid = start + 900;
      final mid2 = start + 1800;
      return [
        for (final pair in [(start, mid), (mid, mid2), (mid2, end)])
          AiChunkDraft(
            startSec: pair.$1,
            endSec: pair.$2,
            title: 'Part ${pair.$1}',
            keyPoints: const ['A', 'B', 'C'],
            questions: const [
              AiQuestionDraft(
                question: 'Q1?',
                options: ['1', '2', '3', '4'],
                correctIndex: 0,
                explanation: 'E1',
              ),
              AiQuestionDraft(
                question: 'Q2?',
                options: ['1', '2', '3', '4'],
                correctIndex: 1,
                explanation: 'E2',
              ),
            ],
          ),
      ];
    };

    await service.processLookahead(programId);
    expect(ai.videoCalls, 3); // 0..2700, 2700..5400, 5400..6000
    final chunks = await db.select(db.chunks).get();
    expect(chunks.length, 7);
  });

  test('retries once on validation error then falls back to 12m slices',
      () async {
    final (programId, _) = await _seedProgram(db, durationSec: 1500);
    ai.onVideo = (start, end, _) => [
          // Invalid: exceeds 900s
          AiChunkDraft(
            startSec: start,
            endSec: end,
            title: 'Too Long',
            keyPoints: const ['A', 'B', 'C'],
            questions: const [
              AiQuestionDraft(
                question: 'Q1?',
                options: ['1', '2', '3', '4'],
                correctIndex: 0,
                explanation: 'E1',
              ),
              AiQuestionDraft(
                question: 'Q2?',
                options: ['1', '2', '3', '4'],
                correctIndex: 1,
                explanation: 'E2',
              ),
            ],
          ),
        ];

    await service.processLookahead(programId);
    expect(ai.videoCalls, 2);
    expect(ai.fixedSliceCalls, 1);
    final chunks = await db.select(db.chunks).get();
    expect(chunks.length, 2); // 0..720, 720..1500
  });

  test('falls back to captions (Tier 2) when video is inaccessible', () async {
    final (programId, _) = await _seedProgram(db, durationSec: 600);
    ai.throwVideoInaccessible = true;
    meta.captionsToReturn = '[00:00] Hello world';

    await service.processLookahead(programId);
    expect(ai.transcriptCalls, 1);
    final chunks = await db.select(db.chunks).get();
    expect(chunks.length, 1);
    expect(chunks.first.title, 'From Transcript');
  });

  test('marks needsManualTranscript (Tier 3) and resumes after manual paste',
      () async {
    final (programId, sourceId) = await _seedProgram(db, durationSec: 600);
    ai.throwVideoInaccessible = true;
    meta.captionsToReturn = null;

    final status = await service.processLookahead(programId);
    expect(status.needsManualTranscriptSourceId, sourceId);

    await service.submitManualTranscript(
      sourceId: sourceId,
      transcript: '[00:00] Pasted transcript content',
    );
    final chunks = await db.select(db.chunks).get();
    expect(chunks.length, 1);
  });

  test('handles 429 rate limit with Retry-After and calm resting state',
      () async {
    final (programId, _) = await _seedProgram(db, durationSec: 600);
    ai.throwRateLimit = const RateLimitException(
      '429',
      retryAfter: Duration(minutes: 30),
    );

    final status = await service.processLookahead(programId);
    expect(status.isAiResting, isTrue);
    expect(status.restingMessage, contains('AI is resting'));
  });
}
