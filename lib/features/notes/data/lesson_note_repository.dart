import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/clock.dart';
import '../../../core/db/app_database.dart';

class FreehandStroke {
  const FreehandStroke({
    required this.points,
    required this.colorValue,
    required this.size,
    required this.isHighlighter,
  });

  /// Each point is `[x, y]` in normalized/logical canvas coordinates.
  final List<List<double>> points;
  final int colorValue;
  final double size;
  final bool isHighlighter;

  Map<String, dynamic> toJson() => {
        'points': points,
        'color': colorValue,
        'size': size,
        'highlighter': isHighlighter,
      };

  factory FreehandStroke.fromJson(Map<String, dynamic> json) {
    return FreehandStroke(
      points: (json['points'] as List<dynamic>? ?? const [])
          .map(
            (p) => (p as List<dynamic>)
                .map((n) => (n as num).toDouble())
                .toList(),
          )
          .toList(),
      colorValue: (json['color'] as num?)?.toInt() ?? 0xFFF59E0B,
      size: (json['size'] as num?)?.toDouble() ?? 4.0,
      isHighlighter: json['highlighter'] as bool? ?? false,
    );
  }
}

class FreehandDrawingData {
  const FreehandDrawingData({
    this.strokes = const [],
    this.linedPaper = true,
  });

  final List<FreehandStroke> strokes;
  final bool linedPaper;

  String toJsonString() => jsonEncode({
        'linedPaper': linedPaper,
        'strokes': strokes.map((s) => s.toJson()).toList(),
      });

  factory FreehandDrawingData.fromJsonString(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return const FreehandDrawingData();
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return FreehandDrawingData(
          strokes: decoded
              .whereType<Map<String, dynamic>>()
              .map(FreehandStroke.fromJson)
              .toList(),
        );
      }
      if (decoded is Map<String, dynamic>) {
        return FreehandDrawingData(
          linedPaper: decoded['linedPaper'] as bool? ?? true,
          strokes: (decoded['strokes'] as List<dynamic>? ?? const [])
              .whereType<Map<String, dynamic>>()
              .map(FreehandStroke.fromJson)
              .toList(),
        );
      }
    } catch (_) {}
    return const FreehandDrawingData();
  }
}

class LessonNoteRepository {
  LessonNoteRepository({
    required this.db,
    required this.clock,
  });

  final AppDatabase db;
  final Clock clock;

  Future<LessonNote?> getNoteForChunk(int chunkId) {
    return (db.select(db.lessonNotes)..where((t) => t.chunkId.equals(chunkId)))
        .getSingleOrNull();
  }

  Stream<LessonNote?> watchNoteForChunk(int chunkId) {
    return (db.select(db.lessonNotes)..where((t) => t.chunkId.equals(chunkId)))
        .watchSingleOrNull();
  }

  Future<void> saveQuillDelta({
    required int chunkId,
    required int programId,
    required String deltaJson,
    required String plainTextPreview,
  }) async {
    final existing = await getNoteForChunk(chunkId);
    final now = clock.now();
    if (existing == null) {
      await db.into(db.lessonNotes).insert(
            LessonNotesCompanion.insert(
              chunkId: chunkId,
              programId: programId,
              quillDeltaJson: Value(deltaJson),
              plainTextPreview: Value(plainTextPreview),
              updatedAt: now,
            ),
          );
    } else {
      await (db.update(db.lessonNotes)..where((t) => t.id.equals(existing.id)))
          .write(
        LessonNotesCompanion(
          quillDeltaJson: Value(deltaJson),
          plainTextPreview: Value(plainTextPreview),
          updatedAt: Value(now),
        ),
      );
    }
  }

  Future<void> saveFreehand({
    required int chunkId,
    required int programId,
    required FreehandDrawingData data,
  }) async {
    final existing = await getNoteForChunk(chunkId);
    final now = clock.now();
    final jsonStr = data.toJsonString();
    if (existing == null) {
      await db.into(db.lessonNotes).insert(
            LessonNotesCompanion.insert(
              chunkId: chunkId,
              programId: programId,
              strokesJson: Value(jsonStr),
              updatedAt: now,
            ),
          );
    } else {
      await (db.update(db.lessonNotes)..where((t) => t.id.equals(existing.id)))
          .write(
        LessonNotesCompanion(
          strokesJson: Value(jsonStr),
          updatedAt: Value(now),
        ),
      );
    }
  }
}

final lessonNoteRepositoryProvider = Provider<LessonNoteRepository>((ref) {
  return LessonNoteRepository(
    db: ref.watch(appDatabaseProvider),
    clock: ref.watch(clockNotifierProvider),
  );
});
