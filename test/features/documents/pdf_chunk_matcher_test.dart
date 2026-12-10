import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_streak/core/clock/clock.dart';
import 'package:tiny_streak/core/db/app_database.dart';
import 'package:tiny_streak/features/documents/application/pdf_chunk_matcher.dart';
import 'package:tiny_streak/features/ingestion/data/ai_provider.dart';

class _PdfMatchFakeAi implements AiProvider {
  int serializedCalls = 0;
  int ebookCalls = 0;

  @override
  Future<List<SerializedPdfMatchResult>> matchSerializedPdfsToChunks({
    required List<ChunkSummaryForMatch> chunks,
    required List<DocumentSummaryForMatch> documents,
  }) async {
    serializedCalls++;
    return [
      SerializedPdfMatchResult(
        chunkId: chunks.first.chunkId,
        documentId: documents.first.documentId,
        confidence: 0.88,
      ),
    ];
  }

  @override
  Future<List<EbookPageRangeResult>> matchEbookPagesToChunks({
    required List<ChunkSummaryForMatch> chunks,
    required String ebookOutlineOrHeadings,
    required int totalPages,
  }) async {
    ebookCalls++;
    return chunks
        .asMap()
        .entries
        .map(
          (e) => EbookPageRangeResult(
            chunkId: e.value.chunkId,
            startPage: e.key * 10 + 1,
            endPage: (e.key + 1) * 10,
          ),
        )
        .toList();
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
  Future<List<AiQuestionDraft>> generateWeeklyQuiz({
    required List<String> chunkTitlesAndKeyPoints,
    required List<String> existingDailyQuestions,
    required String quizLanguage,
    required int questionCount,
  }) async =>
      const [];

  @override
  Future<bool> testApiKey(String apiKey) async => true;
}

void main() {
  test('matches numbered serialized PDFs deterministically and falls back to AI',
      () async {
    final db = AppDatabase(NativeDatabase.memory());
    final ai = _PdfMatchFakeAi();
    final clock = OverridableClock(initialNow: DateTime(2026, 12, 10, 5, 0));
    final matcher = PdfChunkMatcher(db: db, aiProvider: ai, clock: clock);

    final programId = await db.into(db.programs).insert(
          ProgramsCompanion.insert(name: 'P', createdAt: clock.now()),
        );
    final sourceId = await db.into(db.sources).insert(
          SourcesCompanion.insert(
            programId: programId,
            youtubeVideoId: 'vid12345678',
            title: 'Course',
            thumbnailUrl: 'u',
            durationSec: 1200,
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
            title: 'Introduction to Tawhid',
            keyPointsJson: jsonEncode(['KP1']),
          ),
        );
    final c2 = await db.into(db.chunks).insert(
          ChunksCompanion.insert(
            programId: programId,
            sourceId: sourceId,
            chunkIndex: 1,
            globalOrder: 1,
            startSec: 600,
            endSec: 1200,
            title: 'Pillars of Faith',
            keyPointsJson: jsonEncode(['KP2']),
          ),
        );

    final doc1 = await db.into(db.programDocuments).insert(
          ProgramDocumentsCompanion.insert(
            programId: programId,
            docRole: 'serialized',
            origin: 'googleDriveFile',
            title: '01_Tawhid_Notes.pdf',
            localPath: '/tmp/01.pdf',
            downloadStatus: const Value('ready'),
            createdAt: clock.now(),
          ),
        );
    final doc2 = await db.into(db.programDocuments).insert(
          ProgramDocumentsCompanion.insert(
            programId: programId,
            docRole: 'serialized',
            origin: 'googleDriveFile',
            title: 'scan_b_appendix.pdf', // ambiguous -> AI fallback
            localPath: '/tmp/b.pdf',
            downloadStatus: const Value('ready'),
            createdAt: clock.now(),
          ),
        );

    await matcher.matchSerializedDocuments(programId);

    final links = await db.select(db.chunkDocumentLinks).get();
    expect(links.length, 2);
    final link1 = links.firstWhere((l) => l.chunkId == c1);
    final link2 = links.firstWhere((l) => l.chunkId == c2);
    expect(link1.documentId, doc1);
    expect(link1.matchMethod, 'deterministic');
    expect(link2.documentId, doc2);
    expect(link2.matchMethod, 'ai');
    expect(ai.serializedCalls, 1);

    await db.close();
  });

  test('matches single PDF ebook page ranges via AI', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final ai = _PdfMatchFakeAi();
    final clock = OverridableClock(initialNow: DateTime(2026, 12, 10, 5, 0));
    final matcher = PdfChunkMatcher(db: db, aiProvider: ai, clock: clock);

    final programId = await db.into(db.programs).insert(
          ProgramsCompanion.insert(name: 'P', createdAt: clock.now()),
        );
    final sourceId = await db.into(db.sources).insert(
          SourcesCompanion.insert(
            programId: programId,
            youtubeVideoId: 'vid12345678',
            title: 'Course',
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
            title: 'Chapter 1',
            keyPointsJson: jsonEncode(['KP1']),
          ),
        );
    final ebookId = await db.into(db.programDocuments).insert(
          ProgramDocumentsCompanion.insert(
            programId: programId,
            docRole: 'ebook',
            origin: 'localFile',
            title: 'Ebook.pdf',
            localPath: '/tmp/ebook.pdf',
            pageCount: const Value(50),
            outlineJson: Value(jsonEncode([
              {'title': 'Chapter 1', 'page': 1, 'depth': 0},
            ])),
            downloadStatus: const Value('ready'),
            createdAt: clock.now(),
          ),
        );

    await matcher.matchSingleEbook(programId);

    final link = await (db.select(db.chunkDocumentLinks)
          ..where((t) => t.chunkId.equals(c1)))
        .getSingle();
    expect(link.documentId, ebookId);
    expect(link.startPage, 1);
    expect(link.endPage, 10);
    expect(ai.ebookCalls, 1);

    await db.close();
  });
}
