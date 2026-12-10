import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../core/constants.dart';
import '../../../core/security/secure_key_store.dart';
import 'gemini_schemas.dart';

class AiQuestionDraft {
  const AiQuestionDraft({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  factory AiQuestionDraft.fromJson(Map<String, dynamic> json) {
    return AiQuestionDraft(
      question: (json['question'] as String? ?? '').trim(),
      options: (json['options'] as List<dynamic>? ?? const [])
          .map((e) => e.toString().trim())
          .toList(),
      correctIndex: (json['correctIndex'] as num?)?.toInt() ?? 0,
      explanation: (json['explanation'] as String? ?? '').trim(),
    );
  }
}

class AiChunkDraft {
  const AiChunkDraft({
    required this.startSec,
    required this.endSec,
    required this.title,
    required this.keyPoints,
    required this.questions,
  });

  final int startSec;
  final int endSec;
  final String title;
  final List<String> keyPoints;
  final List<AiQuestionDraft> questions;

  factory AiChunkDraft.fromJson(Map<String, dynamic> json) {
    return AiChunkDraft(
      startSec: (json['startSec'] as num?)?.toInt() ?? 0,
      endSec: (json['endSec'] as num?)?.toInt() ?? 0,
      title: (json['title'] as String? ?? '').trim(),
      keyPoints: (json['keyPoints'] as List<dynamic>? ?? const [])
          .map((e) => e.toString().trim())
          .where((s) => s.isNotEmpty)
          .toList(),
      questions: (json['questions'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(AiQuestionDraft.fromJson)
          .toList(),
    );
  }
}

class FixedSliceSpec {
  const FixedSliceSpec({
    required this.index,
    required this.startSec,
    required this.endSec,
    required this.defaultTitle,
  });

  final int index;
  final int startSec;
  final int endSec;
  final String defaultTitle;
}

class ChunkSummaryForMatch {
  const ChunkSummaryForMatch({
    required this.chunkId,
    required this.globalOrder,
    required this.title,
    required this.keyPoints,
  });

  final int chunkId;
  final int globalOrder;
  final String title;
  final List<String> keyPoints;
}

class DocumentSummaryForMatch {
  const DocumentSummaryForMatch({
    required this.documentId,
    required this.title,
    required this.firstPageExcerpt,
  });

  final int documentId;
  final String title;
  final String firstPageExcerpt;
}

class SerializedPdfMatchResult {
  const SerializedPdfMatchResult({
    required this.chunkId,
    required this.documentId,
    required this.confidence,
  });

  final int chunkId;
  final int documentId;
  final double confidence;
}

class EbookPageRangeResult {
  const EbookPageRangeResult({
    required this.chunkId,
    required this.startPage,
    required this.endPage,
  });

  final int chunkId;
  final int startPage;
  final int endPage;
}

class RateLimitException implements Exception {
  const RateLimitException(this.message, {this.retryAfter});
  final String message;
  final Duration? retryAfter;

  @override
  String toString() => 'RateLimitException: $message';
}

class VideoInaccessibleException implements Exception {
  const VideoInaccessibleException(this.message);
  final String message;

  @override
  String toString() => 'VideoInaccessibleException: $message';
}

class AiProviderException implements Exception {
  const AiProviderException(this.message);
  final String message;

  @override
  String toString() => 'AiProviderException: $message';
}

/// Interface for AI generation & matching so real Gemini REST calls can be
/// swapped for a deterministic FakeAiProvider in Demo Mode and tests.
abstract class AiProvider {
  Future<bool> testApiKey(String apiKey);

  Future<List<AiChunkDraft>> generateChunksFromYoutubeVideo({
    required String youtubeVideoId,
    required int windowStartSec,
    required int windowEndSec,
    required String quizLanguage,
    String? validationErrorFeedback,
  });

  Future<List<AiChunkDraft>> generateChunksFromTranscript({
    required String videoTitle,
    required int durationSec,
    required String timestampedTranscript,
    required String quizLanguage,
    String? validationErrorFeedback,
  });

  Future<List<AiChunkDraft>> generateQuizzesForFixedSlices({
    required String youtubeVideoId,
    required List<FixedSliceSpec> slices,
    required String quizLanguage,
    String? transcript,
  });

  Future<List<AiQuestionDraft>> generateWeeklyQuiz({
    required List<String> chunkTitlesAndKeyPoints,
    required List<String> existingDailyQuestions,
    required String quizLanguage,
    required int questionCount,
  });

  Future<List<SerializedPdfMatchResult>> matchSerializedPdfsToChunks({
    required List<ChunkSummaryForMatch> chunks,
    required List<DocumentSummaryForMatch> documents,
  });

  Future<List<EbookPageRangeResult>> matchEbookPagesToChunks({
    required List<ChunkSummaryForMatch> chunks,
    required String ebookOutlineOrHeadings,
    required int totalPages,
  });
}

class GeminiRestAiProvider implements AiProvider {
  GeminiRestAiProvider({
    required this.keyStore,
    http.Client? httpClient,
  }) : _http = httpClient ?? http.Client();

  final SecureKeyStore keyStore;
  final http.Client _http;

  Uri _endpoint() => Uri.parse(
        '${AppConstants.geminiApiBaseUrl}/models/${AppConstants.geminiModel}:generateContent',
      );

  Future<String> _requireApiKey() async {
    final key = await keyStore.readGeminiApiKey();
    if (key == null || key.trim().isEmpty) {
      throw const AiProviderException(
        'Gemini API key is not set. Add your key in Settings.',
      );
    }
    return key.trim();
  }

  @override
  Future<bool> testApiKey(String apiKey) async {
    final trimmed = apiKey.trim();
    if (trimmed.isEmpty) return false;
    final res = await _http.post(
      _endpoint(),
      headers: {
        'Content-Type': 'application/json',
        'x-goog-api-key': trimmed,
      },
      body: jsonEncode({
        'contents': [
          {
            'role': 'user',
            'parts': [
              {'text': 'Reply with OK'},
            ],
          },
        ],
        'generationConfig': {'maxOutputTokens': 8},
      }),
    );
    return res.statusCode >= 200 && res.statusCode < 300;
  }

  @override
  Future<List<AiChunkDraft>> generateChunksFromYoutubeVideo({
    required String youtubeVideoId,
    required int windowStartSec,
    required int windowEndSec,
    required String quizLanguage,
    String? validationErrorFeedback,
  }) async {
    final langRule = quizLanguage == 'auto'
        ? 'Write titles, key points, questions, options, and explanations in the same language spoken in the video.'
        : 'Write titles, key points, questions, options, and explanations in $quizLanguage.';

    final feedback = validationErrorFeedback == null
        ? ''
        : '\nPREVIOUS ATTEMPT FAILED VALIDATION: $validationErrorFeedback\nFix those issues strictly.';

    final prompt = '''
Split this YouTube video segment (from ${windowStartSec}s to ${windowEndSec}s) into contiguous, non-overlapping learning chunks covering the entire range [$windowStartSec, $windowEndSec].
Rules:
- Follow natural topic boundaries.
- Preferred chunk duration: 480 to 840 seconds (8-14 minutes).
- HARD MAX chunk duration: 900 seconds (15 minutes). Never exceed 900s.
- Minimum chunk duration: 120 seconds (except possibly the final chunk if the remainder is shorter, or if the whole video is <= 120s).
- If the segment is <= 900s, return exactly 1 chunk covering [$windowStartSec, $windowEndSec].
- Each chunk needs: a clear title, 3 to 6 concise keyPoints, and exactly 2 multiple-choice questions.
- Each question: 4 plausible options, correctIndex (0..3), and a 1-2 sentence explanation. Answerable from that chunk alone, no trick questions.
- $langRule$feedback
''';

    final videoPart = <String, dynamic>{
      'fileData': {
        'mimeType': 'video/*',
        'fileUri': 'https://www.youtube.com/watch?v=$youtubeVideoId',
      },
      'videoMetadata': {
        'startOffset': '${windowStartSec}s',
        'endOffset': '${windowEndSec}s',
      },
    };

    final json = await _callGenerateContent(
      parts: [videoPart, {'text': prompt}],
      responseSchema: GeminiSchemas.chunkPlanSchema,
      mediaResolution: 'MEDIA_RESOLUTION_LOW',
      isVideoRequest: true,
    );

    final rawChunks = (json['chunks'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(AiChunkDraft.fromJson)
        .toList();
    return rawChunks;
  }

  @override
  Future<List<AiChunkDraft>> generateChunksFromTranscript({
    required String videoTitle,
    required int durationSec,
    required String timestampedTranscript,
    required String quizLanguage,
    String? validationErrorFeedback,
  }) async {
    final langRule = quizLanguage == 'auto'
        ? 'Write titles, key points, questions, options, and explanations in the same language as the transcript.'
        : 'Write titles, key points, questions, options, and explanations in $quizLanguage.';

    final feedback = validationErrorFeedback == null
        ? ''
        : '\nPREVIOUS ATTEMPT FAILED VALIDATION: $validationErrorFeedback\nFix those issues strictly.';

    final prompt = '''
Video title: "$videoTitle" (total duration: ${durationSec}s).
Using the timestamped transcript below, split [0, $durationSec] into contiguous, non-overlapping learning chunks.
Rules:
- Follow natural topic boundaries.
- Preferred chunk duration: 480 to 840 seconds (8-14 minutes).
- HARD MAX chunk duration: 900 seconds (15 minutes).
- Minimum chunk duration: 120 seconds (except possibly the last chunk).
- If duration <= 900s, return 1 chunk [0, $durationSec].
- Each chunk needs a title, 3 to 6 keyPoints, and exactly 2 multiple-choice questions (4 options, correctIndex 0..3, 1-2 sentence explanation, answerable from that chunk alone).
- $langRule$feedback

TRANSCRIPT:
$timestampedTranscript
''';

    final json = await _callGenerateContent(
      parts: [
        {'text': prompt},
      ],
      responseSchema: GeminiSchemas.chunkPlanSchema,
    );

    return (json['chunks'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(AiChunkDraft.fromJson)
        .toList();
  }

  @override
  Future<List<AiChunkDraft>> generateQuizzesForFixedSlices({
    required String youtubeVideoId,
    required List<FixedSliceSpec> slices,
    required String quizLanguage,
    String? transcript,
  }) async {
    final sliceDesc = slices
        .map((s) => 'Slice ${s.index}: ${s.startSec}s to ${s.endSec}s')
        .join('\n');
    final langRule = quizLanguage == 'auto'
        ? 'Use the same language as the source material.'
        : 'Write in $quizLanguage.';

    final prompt = '''
Generate key points and 2 multiple-choice questions for each fixed time slice below:
$sliceDesc
For each slice, return index, title, 3-6 keyPoints, and exactly 2 questions (4 options, correctIndex 0..3, 1-2 sentence explanation).
$langRule
${transcript != null ? '\nTRANSCRIPT:\n$transcript' : ''}
''';

    final parts = <Map<String, dynamic>>[];
    if (transcript == null) {
      parts.add({
        'fileData': {
          'mimeType': 'video/*',
          'fileUri': 'https://www.youtube.com/watch?v=$youtubeVideoId',
        },
        'videoMetadata': {
          'startOffset': '${slices.first.startSec}s',
          'endOffset': '${slices.last.endSec}s',
        },
      });
    }
    parts.add({'text': prompt});

    final json = await _callGenerateContent(
      parts: parts,
      responseSchema: GeminiSchemas.fallbackSliceQuizSchema,
      mediaResolution: transcript == null ? 'MEDIA_RESOLUTION_LOW' : null,
      isVideoRequest: transcript == null,
    );

    final byIndex = <int, Map<String, dynamic>>{};
    for (final item in (json['slices'] as List<dynamic>? ?? const [])) {
      if (item is Map<String, dynamic>) {
        final idx = (item['index'] as num?)?.toInt();
        if (idx != null) byIndex[idx] = item;
      }
    }

    return slices.map((slice) {
      final data = byIndex[slice.index];
      final title = (data?['title'] as String?)?.trim();
      final keyPoints = (data?['keyPoints'] as List<dynamic>? ?? const [])
          .map((e) => e.toString().trim())
          .where((s) => s.isNotEmpty)
          .toList();
      final questions = (data?['questions'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(AiQuestionDraft.fromJson)
          .toList();
      return AiChunkDraft(
        startSec: slice.startSec,
        endSec: slice.endSec,
        title: (title != null && title.isNotEmpty) ? title : slice.defaultTitle,
        keyPoints: keyPoints.isEmpty ? [slice.defaultTitle] : keyPoints,
        questions: questions,
      );
    }).toList();
  }

  @override
  Future<List<AiQuestionDraft>> generateWeeklyQuiz({
    required List<String> chunkTitlesAndKeyPoints,
    required List<String> existingDailyQuestions,
    required String quizLanguage,
    required int questionCount,
  }) async {
    final langRule = quizLanguage == 'auto'
        ? 'Write in the same language as the chunk summaries.'
        : 'Write in $quizLanguage.';

    final prompt = '''
Generate $questionCount multiple-choice synthesis questions covering this week's lessons.
Focus on connecting ideas, comparing concepts, and applying principles across lessons.
DO NOT REPEAT or lightly rephrase any of these daily questions:
${existingDailyQuestions.map((q) => '- $q').join('\n')}

Each question must have 4 plausible options, correctIndex (0..3), and a 1-2 sentence explanation.
$langRule

WEEKLY LESSON SUMMARIES:
${chunkTitlesAndKeyPoints.join('\n\n')}
''';

    final json = await _callGenerateContent(
      parts: [
        {'text': prompt},
      ],
      responseSchema: GeminiSchemas.weeklyQuizSchema,
    );

    return (json['questions'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(AiQuestionDraft.fromJson)
        .toList();
  }

  @override
  Future<List<SerializedPdfMatchResult>> matchSerializedPdfsToChunks({
    required List<ChunkSummaryForMatch> chunks,
    required List<DocumentSummaryForMatch> documents,
  }) async {
    final prompt = '''
Match each learning chunk to the most relevant PDF document from the list below.
Return only confident matches in JSON.

CHUNKS:
${chunks.map((c) => 'chunkId=${c.chunkId} order=${c.globalOrder} title="${c.title}" keyPoints=${c.keyPoints.join('; ')}').join('\n')}

DOCUMENTS:
${documents.map((d) => 'documentId=${d.documentId} title="${d.title}" excerpt="${d.firstPageExcerpt}"').join('\n')}
''';

    final json = await _callGenerateContent(
      parts: [
        {'text': prompt},
      ],
      responseSchema: GeminiSchemas.serializedPdfMatchSchema,
    );

    return (json['matches'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(
          (m) => SerializedPdfMatchResult(
            chunkId: (m['chunkId'] as num).toInt(),
            documentId: (m['documentId'] as num).toInt(),
            confidence: (m['confidence'] as num?)?.toDouble() ?? 0.5,
          ),
        )
        .toList();
  }

  @override
  Future<List<EbookPageRangeResult>> matchEbookPagesToChunks({
    required List<ChunkSummaryForMatch> chunks,
    required String ebookOutlineOrHeadings,
    required int totalPages,
  }) async {
    final prompt = '''
Given an ebook with $totalPages pages and the table of contents / page headings below, assign the most relevant 1-indexed [startPage, endPage] range (1 <= startPage <= endPage <= $totalPages) for each learning chunk.

EBOOK OUTLINE / HEADINGS:
$ebookOutlineOrHeadings

CHUNKS:
${chunks.map((c) => 'chunkId=${c.chunkId} order=${c.globalOrder} title="${c.title}" keyPoints=${c.keyPoints.join('; ')}').join('\n')}
''';

    final json = await _callGenerateContent(
      parts: [
        {'text': prompt},
      ],
      responseSchema: GeminiSchemas.ebookPageMatchSchema,
    );

    return (json['ranges'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(
          (r) => EbookPageRangeResult(
            chunkId: (r['chunkId'] as num).toInt(),
            startPage: ((r['startPage'] as num?)?.toInt() ?? 1).clamp(1, totalPages),
            endPage: ((r['endPage'] as num?)?.toInt() ?? 1).clamp(1, totalPages),
          ),
        )
        .toList();
  }

  Future<Map<String, dynamic>> _callGenerateContent({
    required List<Map<String, dynamic>> parts,
    required Map<String, dynamic> responseSchema,
    String? mediaResolution,
    bool isVideoRequest = false,
  }) async {
    final apiKey = await _requireApiKey();
    final genConfig = <String, dynamic>{
      'temperature': 0.2,
      'responseMimeType': 'application/json',
      'responseSchema': responseSchema,
      'mediaResolution': ?mediaResolution,
    };

    final res = await _http.post(
      _endpoint(),
      headers: {
        'Content-Type': 'application/json',
        'x-goog-api-key': apiKey,
      },
      body: jsonEncode({
        'contents': [
          {'role': 'user', 'parts': parts},
        ],
        'generationConfig': genConfig,
      }),
    );

    if (res.statusCode == 429) {
      final retryHeader = res.headers['retry-after'];
      final retrySec = int.tryParse(retryHeader ?? '');
      throw RateLimitException(
        'Gemini rate limit reached (HTTP 429).',
        retryAfter: retrySec != null ? Duration(seconds: retrySec) : null,
      );
    }

    if (res.statusCode >= 400) {
      final bodyLower = res.body.toLowerCase();
      if (bodyLower.contains('resource_exhausted') ||
          bodyLower.contains('quota')) {
        throw const RateLimitException('Gemini quota exhausted.');
      }
      if (isVideoRequest &&
          (res.statusCode == 400 ||
              res.statusCode == 403 ||
              res.statusCode == 404)) {
        throw VideoInaccessibleException(
          'Gemini could not access YouTube video (${res.statusCode}).',
        );
      }
      throw AiProviderException(
        'Gemini API error (${res.statusCode}): ${res.body}',
      );
    }

    final decoded = jsonDecode(res.body) as Map<String, dynamic>;
    final candidates = decoded['candidates'] as List<dynamic>? ?? const [];
    if (candidates.isEmpty) {
      throw const AiProviderException('Gemini returned no candidates.');
    }
    final content = candidates.first['content'] as Map<String, dynamic>?;
    final outParts = content?['parts'] as List<dynamic>? ?? const [];
    if (outParts.isEmpty) {
      throw const AiProviderException('Gemini returned empty parts.');
    }
    final text = outParts.first['text'] as String? ?? '';
    return jsonDecode(text) as Map<String, dynamic>;
  }
}

final aiProviderProvider = Provider<AiProvider>((ref) {
  return GeminiRestAiProvider(keyStore: ref.watch(secureKeyStoreProvider));
});
