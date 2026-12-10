import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdfrx/pdfrx.dart';

class PdfMetadataSummary {
  const PdfMetadataSummary({
    required this.pageCount,
    required this.outlineJson,
    required this.outlinePromptText,
    required this.firstPageExcerpt,
  });

  final int pageCount;
  final String outlineJson;
  final String outlinePromptText;
  final String firstPageExcerpt;
}

class PdfTextExtractor {
  Future<PdfMetadataSummary> extractSummary(String localPath) async {
    final doc = await PdfDocument.openFile(localPath);
    try {
      final pageCount = doc.pages.length;
      final outline = await doc.loadOutline();

      final outlineItems = <Map<String, dynamic>>[];
      final outlineLines = <String>[];

      void walkOutline(List<PdfOutlineNode> nodes, int depth) {
        for (final node in nodes) {
          final pageNum = node.dest?.pageNumber;
          outlineItems.add({
            'title': node.title,
            'page': pageNum,
            'depth': depth,
          });
          if (pageNum != null) {
            outlineLines.add('${'  ' * depth}- ${node.title} (p.$pageNum)');
          }
          if (node.children.isNotEmpty) {
            walkOutline(node.children, depth + 1);
          }
        }
      }

      walkOutline(outline, 0);

      // Extract first-page excerpt.
      var firstPageExcerpt = '';
      if (pageCount > 0) {
        final firstPageText = await doc.pages[0].loadText();
        final full = firstPageText?.fullText ?? '';
        firstPageExcerpt =
            full.replaceAll(RegExp(r'\s+'), ' ').trim().safeTruncate(700);
      }

      // If no embedded PDF outline exists, sample page headings across the book.
      if (outlineLines.isEmpty && pageCount > 0) {
        final step = (pageCount / 25).ceil().clamp(1, 20);
        for (var i = 0; i < pageCount; i += step) {
          final text = await doc.pages[i].loadText();
          final snippet = (text?.fullText ?? '')
              .split('\n')
              .map((l) => l.trim())
              .where((l) => l.isNotEmpty)
              .take(2)
              .join(' — ');
          if (snippet.isNotEmpty) {
            outlineLines.add('- Page ${i + 1}: ${snippet.safeTruncate(120)}');
          }
        }
      }

      return PdfMetadataSummary(
        pageCount: pageCount,
        outlineJson: jsonEncode(outlineItems),
        outlinePromptText: outlineLines.join('\n'),
        firstPageExcerpt: firstPageExcerpt,
      );
    } finally {
      await doc.dispose();
    }
  }
}

extension on String {
  String safeTruncate(int maxLen) {
    if (length <= maxLen) return this;
    return '${substring(0, maxLen)}...';
  }
}

final pdfTextExtractorProvider = Provider<PdfTextExtractor>(
  (ref) => PdfTextExtractor(),
);
