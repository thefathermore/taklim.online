import '../../../core/constants.dart';
import '../data/ai_provider.dart';

class ChunkValidationResult {
  const ChunkValidationResult({
    required this.isValid,
    this.normalizedChunks = const [],
    this.errorMessage,
  });

  final bool isValid;
  final List<AiChunkDraft> normalizedChunks;
  final String? errorMessage;
}

class ChunkValidator {
  const ChunkValidator._();

  static ChunkValidationResult validate({
    required List<AiChunkDraft> chunks,
    required int windowStartSec,
    required int windowEndSec,
  }) {
    if (chunks.isEmpty) {
      return const ChunkValidationResult(
        isValid: false,
        errorMessage: 'No chunks returned.',
      );
    }

    final sorted = [...chunks]..sort((a, b) => a.startSec.compareTo(b.startSec));
    final normalized = <AiChunkDraft>[];

    for (var i = 0; i < sorted.length; i++) {
      var start = sorted[i].startSec;
      var end = sorted[i].endSec;
      final isFirst = i == 0;
      final isLast = i == sorted.length - 1;

      if (isFirst) {
        if ((start - windowStartSec).abs() > 5) {
          return ChunkValidationResult(
            isValid: false,
            errorMessage:
                'First chunk must start at $windowStartSec (got $start).',
          );
        }
        start = windowStartSec;
      } else {
        final prevEnd = normalized[i - 1].endSec;
        if (start < prevEnd - 2) {
          return ChunkValidationResult(
            isValid: false,
            errorMessage:
                'Chunk $i overlaps previous chunk ($start < $prevEnd).',
          );
        }
        if ((start - prevEnd).abs() > 5) {
          return ChunkValidationResult(
            isValid: false,
            errorMessage:
                'Gap between chunk ${i - 1} ($prevEnd) and chunk $i ($start).',
          );
        }
        start = prevEnd;
      }

      if (isLast) {
        if ((end - windowEndSec).abs() > 5) {
          return ChunkValidationResult(
            isValid: false,
            errorMessage:
                'Last chunk must end at $windowEndSec (got $end).',
          );
        }
        end = windowEndSec;
      }

      final duration = end - start;
      if (duration <= 0) {
        return ChunkValidationResult(
          isValid: false,
          errorMessage: 'Chunk $i has non-positive duration ($duration s).',
        );
      }
      if (duration > AppConstants.maxChunkSec) {
        return ChunkValidationResult(
          isValid: false,
          errorMessage:
              'Chunk $i exceeds 900s hard limit ($duration s).',
        );
      }
      final windowDuration = windowEndSec - windowStartSec;
      if (!isLast &&
          windowDuration > AppConstants.minChunkSec &&
          duration < AppConstants.minChunkSec) {
        return ChunkValidationResult(
          isValid: false,
          errorMessage:
              'Non-final chunk $i is under 120s ($duration s).',
        );
      }

      final c = sorted[i];
      if (c.title.trim().isEmpty) {
        return ChunkValidationResult(
          isValid: false,
          errorMessage: 'Chunk $i is missing a title.',
        );
      }
      if (c.keyPoints.isEmpty) {
        return ChunkValidationResult(
          isValid: false,
          errorMessage: 'Chunk $i must include keyPoints.',
        );
      }
      if (c.questions.length != 2) {
        return ChunkValidationResult(
          isValid: false,
          errorMessage:
              'Chunk $i must have exactly 2 questions (got ${c.questions.length}).',
        );
      }
      for (var qIdx = 0; qIdx < c.questions.length; qIdx++) {
        final q = c.questions[qIdx];
        if (q.question.isEmpty ||
            q.options.length != 4 ||
            q.options.any((o) => o.isEmpty) ||
            q.correctIndex < 0 ||
            q.correctIndex > 3 ||
            q.explanation.isEmpty) {
          return ChunkValidationResult(
            isValid: false,
            errorMessage: 'Chunk $i question $qIdx has invalid schema/fields.',
          );
        }
      }

      normalized.add(
        AiChunkDraft(
          startSec: start,
          endSec: end,
          title: c.title,
          keyPoints: c.keyPoints.take(6).toList(),
          questions: c.questions,
        ),
      );
    }

    return ChunkValidationResult(
      isValid: true,
      normalizedChunks: normalized,
    );
  }

  static List<FixedSliceSpec> buildFixed12MinSlices({
    required int windowStartSec,
    required int windowEndSec,
  }) {
    final slices = <FixedSliceSpec>[];
    var cursor = windowStartSec;
    var index = 0;
    while (cursor < windowEndSec) {
      var nextEnd = cursor + AppConstants.fallbackSliceSec;
      if (nextEnd >= windowEndSec) {
        nextEnd = windowEndSec;
      } else if (windowEndSec - nextEnd < AppConstants.minChunkSec) {
        // Merge tiny trailing remainder if combined <= 900s.
        if (windowEndSec - cursor <= AppConstants.maxChunkSec) {
          nextEnd = windowEndSec;
        }
      }
      slices.add(
        FixedSliceSpec(
          index: index,
          startSec: cursor,
          endSec: nextEnd,
          defaultTitle: 'Part ${index + 1}',
        ),
      );
      index++;
      cursor = nextEnd;
    }
    return slices;
  }
}
