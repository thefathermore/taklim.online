import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/clock.dart';
import '../../../core/db/app_database.dart';
import '../../ingestion/data/ai_provider.dart';

class PdfChunkMatcher {
  PdfChunkMatcher({
    required this.db,
    required AiProvider aiProvider,
    required this.clock,
  }) : _ai = aiProvider;

  final AppDatabase db;
  final AiProvider _ai;
  final Clock clock;

  /// Matches serialized PDFs to chunks using deterministic filename/number/title
  /// rules first, falling back to Gemini text matching for ambiguous items.
  Future<void> matchSerializedDocuments(int programId) async {
    final chunks = await (db.select(db.chunks)
          ..where((t) => t.programId.equals(programId))
          ..orderBy([(t) => OrderingTerm.asc(t.globalOrder)]))
        .get();
    final docs = await (db.select(db.programDocuments)
          ..where(
            (t) =>
                t.programId.equals(programId) &
                t.docRole.equals('serialized') &
                t.downloadStatus.equals('ready'),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();

    if (chunks.isEmpty || docs.isEmpty) return;

    final matchedChunkIds = <int>{};
    final unmatchedDocs = <ProgramDocument>[];

    // Step 1: Deterministic matching by number or title token similarity.
    for (final doc in docs) {
      final docNum = _extractLeadingOrChapterNumber(doc.title);
      Chunk? bestChunk;
      var bestScore = 0.0;

      for (final chunk in chunks) {
        if (matchedChunkIds.contains(chunk.id)) continue;
        final titleSim = _tokenJaccard(doc.title, chunk.title);
        final chunkNum = chunk.globalOrder + 1;
        final numMatch = docNum != null && docNum == chunkNum ? 0.55 : 0.0;
        final score = (titleSim + numMatch).clamp(0.0, 1.0);
        if (score > bestScore) {
          bestScore = score;
          bestChunk = chunk;
        }
      }

      if (bestChunk != null && bestScore >= 0.55) {
        matchedChunkIds.add(bestChunk.id);
        await _upsertLink(
          chunkId: bestChunk.id,
          documentId: doc.id,
          matchMethod: 'deterministic',
          confidence: bestScore,
        );
      } else {
        unmatchedDocs.add(doc);
      }
    }

    // Step 2: Gemini text-only fallback for remaining ambiguous documents.
    final remainingChunks =
        chunks.where((c) => !matchedChunkIds.contains(c.id)).toList();
    if (unmatchedDocs.isEmpty || remainingChunks.isEmpty) return;

    try {
      final results = await _ai.matchSerializedPdfsToChunks(
        chunks: remainingChunks
            .map(
              (c) => ChunkSummaryForMatch(
                chunkId: c.id,
                globalOrder: c.globalOrder,
                title: c.title,
                keyPoints: (jsonDecode(c.keyPointsJson) as List<dynamic>)
                    .map((e) => e.toString())
                    .toList(),
              ),
            )
            .toList(),
        documents: unmatchedDocs
            .map(
              (d) => DocumentSummaryForMatch(
                documentId: d.id,
                title: d.title,
                firstPageExcerpt: d.firstPageExcerpt ?? '',
              ),
            )
            .toList(),
      );

      for (final r in results) {
        await _upsertLink(
          chunkId: r.chunkId,
          documentId: r.documentId,
          matchMethod: 'ai',
          confidence: r.confidence,
        );
      }
    } catch (_) {
      // Leave ambiguous documents unlinked if AI is unavailable; user can
      // manually link them anytime in the Program screen.
    }
  }

  /// Assigns `[startPage, endPage]` ranges from the program's single PDF ebook
  /// to each chunk via Gemini text-only matching against the extracted outline.
  Future<void> matchSingleEbook(int programId) async {
    final ebook = await (db.select(db.programDocuments)
          ..where(
            (t) =>
                t.programId.equals(programId) &
                t.docRole.equals('ebook') &
                t.downloadStatus.equals('ready'),
          )
          ..limit(1))
        .getSingleOrNull();
    if (ebook == null || ebook.pageCount <= 0) return;

    final chunks = await (db.select(db.chunks)
          ..where((t) => t.programId.equals(programId))
          ..orderBy([(t) => OrderingTerm.asc(t.globalOrder)]))
        .get();
    if (chunks.isEmpty) return;

    final outlineItems = ebook.outlineJson != null
        ? (jsonDecode(ebook.outlineJson!) as List<dynamic>)
            .whereType<Map<String, dynamic>>()
            .map((m) => '- ${m['title']} (p.${m['page']})')
            .join('\n')
        : '';

    final promptOutline = outlineItems.isNotEmpty
        ? outlineItems
        : (ebook.firstPageExcerpt ?? 'No table of contents available.');

    final ranges = await _ai.matchEbookPagesToChunks(
      chunks: chunks
          .map(
            (c) => ChunkSummaryForMatch(
              chunkId: c.id,
              globalOrder: c.globalOrder,
              title: c.title,
              keyPoints: (jsonDecode(c.keyPointsJson) as List<dynamic>)
                  .map((e) => e.toString())
                  .toList(),
            ),
          )
          .toList(),
      ebookOutlineOrHeadings: promptOutline,
      totalPages: ebook.pageCount,
    );

    for (final r in ranges) {
      final start = r.startPage.clamp(1, ebook.pageCount);
      final end = r.endPage.clamp(start, ebook.pageCount);
      await _upsertLink(
        chunkId: r.chunkId,
        documentId: ebook.id,
        startPage: start,
        endPage: end,
        matchMethod: 'ai',
      );
    }
  }

  Future<void> setManualLink({
    required int chunkId,
    required int documentId,
    int? startPage,
    int? endPage,
  }) async {
    await _upsertLink(
      chunkId: chunkId,
      documentId: documentId,
      startPage: startPage,
      endPage: endPage,
      matchMethod: 'manual',
      confidence: 1.0,
    );
  }

  Future<void> _upsertLink({
    required int chunkId,
    required int documentId,
    int? startPage,
    int? endPage,
    required String matchMethod,
    double? confidence,
  }) async {
    final existing = await (db.select(db.chunkDocumentLinks)
          ..where(
            (t) => t.chunkId.equals(chunkId) & t.documentId.equals(documentId),
          )
          ..limit(1))
        .getSingleOrNull();

    if (existing == null) {
      await db.into(db.chunkDocumentLinks).insert(
            ChunkDocumentLinksCompanion.insert(
              chunkId: chunkId,
              documentId: documentId,
              startPage: Value(startPage),
              endPage: Value(endPage),
              matchMethod: Value(matchMethod),
              confidence: Value(confidence),
              updatedAt: clock.now(),
            ),
          );
    } else {
      await (db.update(db.chunkDocumentLinks)
            ..where((t) => t.id.equals(existing.id)))
          .write(
        ChunkDocumentLinksCompanion(
          startPage: Value(startPage),
          endPage: Value(endPage),
          matchMethod: Value(matchMethod),
          confidence: Value(confidence),
          updatedAt: Value(clock.now()),
        ),
      );
    }
  }

  static int? _extractLeadingOrChapterNumber(String title) {
    final normalized = title.replaceAll(RegExp(r'[_-]+'), ' ');
    final match = RegExp(
      r'(?:^|\b(?:part|ep|episode|bab|ch|chapter|lesson)?\s*#?)(\d{1,3})\b',
      caseSensitive: false,
    ).firstMatch(normalized);
    if (match == null) return null;
    return int.tryParse(match.group(1)!);
  }

  static double _tokenJaccard(String a, String b) {
    final tokensA = _tokenize(a);
    final tokensB = _tokenize(b);
    if (tokensA.isEmpty || tokensB.isEmpty) return 0;
    final intersection = tokensA.intersection(tokensB).length;
    final union = tokensA.union(tokensB).length;
    return intersection / union;
  }

  static Set<String> _tokenize(String input) {
    return input
        .toLowerCase()
        .replaceAll('.pdf', '')
        .split(RegExp(r'[^a-z0-9]+'))
        .where((t) => t.length >= 2)
        .toSet();
  }
}

final pdfChunkMatcherProvider = Provider<PdfChunkMatcher>((ref) {
  return PdfChunkMatcher(
    db: ref.watch(appDatabaseProvider),
    aiProvider: ref.watch(aiProviderProvider),
    clock: ref.watch(clockNotifierProvider),
  );
});
