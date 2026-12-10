import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_streak/features/ingestion/application/chunk_validator.dart';
import 'package:tiny_streak/features/ingestion/data/ai_provider.dart';

AiChunkDraft _chunk(int start, int end, {int qCount = 2, String title = 'T'}) {
  return AiChunkDraft(
    startSec: start,
    endSec: end,
    title: title,
    keyPoints: const ['P1', 'P2', 'P3'],
    questions: List.generate(
      qCount,
      (i) => AiQuestionDraft(
        question: 'Q$i?',
        options: const ['A', 'B', 'C', 'D'],
        correctIndex: 0,
        explanation: 'Because A.',
      ),
    ),
  );
}

void main() {
  test('validates contiguous non-overlapping chunks within 900s', () {
    final res = ChunkValidator.validate(
      chunks: [_chunk(0, 600), _chunk(600, 1200)],
      windowStartSec: 0,
      windowEndSec: 1200,
    );
    expect(res.isValid, isTrue);
    expect(res.normalizedChunks.length, 2);
  });

  test('rejects chunk exceeding 900s hard limit', () {
    final res = ChunkValidator.validate(
      chunks: [_chunk(0, 950)],
      windowStartSec: 0,
      windowEndSec: 950,
    );
    expect(res.isValid, isFalse);
    expect(res.errorMessage, contains('900s'));
  });

  test('rejects non-final chunk under 120s', () {
    final res = ChunkValidator.validate(
      chunks: [_chunk(0, 90), _chunk(90, 600)],
      windowStartSec: 0,
      windowEndSec: 600,
    );
    expect(res.isValid, isFalse);
    expect(res.errorMessage, contains('120s'));
  });

  test('rejects overlapping chunks', () {
    final res = ChunkValidator.validate(
      chunks: [_chunk(0, 600), _chunk(500, 1000)],
      windowStartSec: 0,
      windowEndSec: 1000,
    );
    expect(res.isValid, isFalse);
    expect(res.errorMessage, contains('overlaps'));
  });

  test('rejects chunk with wrong question count', () {
    final res = ChunkValidator.validate(
      chunks: [_chunk(0, 600, qCount: 1)],
      windowStartSec: 0,
      windowEndSec: 600,
    );
    expect(res.isValid, isFalse);
    expect(res.errorMessage, contains('exactly 2 questions'));
  });

  test('buildFixed12MinSlices splits 30 min into 720s, 720s, 360s', () {
    final slices = ChunkValidator.buildFixed12MinSlices(
      windowStartSec: 0,
      windowEndSec: 1800,
    );
    expect(slices.length, 3);
    expect(slices[0].startSec, 0);
    expect(slices[0].endSec, 720);
    expect(slices[1].startSec, 720);
    expect(slices[1].endSec, 1440);
    expect(slices[2].startSec, 1440);
    expect(slices[2].endSec, 1800);
  });
}
