import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_streak/core/db/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('AppSettings singleton is created with defaults', () async {
    final settings = await db.getOrCreateSettings();
    expect(settings.id, 1);
    expect(settings.onboardingCompleted, isFalse);
    expect(settings.themeMode, 'system');
    expect(settings.dailyVideoSecondsUsed, 0);
  });

  test('Program, Document, ChunkDocumentLink, and LessonNote persist cleanly',
      () async {
    final programId = await db.into(db.programs).insert(
          ProgramsCompanion.insert(
            name: 'Seerah Study',
            createdAt: DateTime(2026, 12, 10, 5, 0),
          ),
        );

    final sourceId = await db.into(db.sources).insert(
          SourcesCompanion.insert(
            programId: programId,
            youtubeVideoId: 'dQw4w9WgXcQ',
            title: 'Part 1',
            thumbnailUrl: 'https://example.com/thumb.jpg',
            durationSec: 600,
            sortOrder: 0,
          ),
        );

    final chunkId = await db.into(db.chunks).insert(
          ChunksCompanion.insert(
            programId: programId,
            sourceId: sourceId,
            chunkIndex: 0,
            globalOrder: 0,
            startSec: 0,
            endSec: 600,
            title: 'Introduction',
            keyPointsJson: '["Point 1","Point 2","Point 3"]',
          ),
        );

    final docId = await db.into(db.programDocuments).insert(
          ProgramDocumentsCompanion.insert(
            programId: programId,
            docRole: 'ebook',
            origin: 'localFile',
            title: 'book.pdf',
            localPath: '/tmp/book.pdf',
            createdAt: DateTime(2026, 12, 10, 5, 1),
          ),
        );

    await db.into(db.chunkDocumentLinks).insert(
          ChunkDocumentLinksCompanion.insert(
            chunkId: chunkId,
            documentId: docId,
            startPage: const Value(12),
            endPage: const Value(18),
            updatedAt: DateTime(2026, 12, 10, 5, 2),
          ),
        );

    await db.into(db.lessonNotes).insert(
          LessonNotesCompanion.insert(
            chunkId: chunkId,
            programId: programId,
            quillDeltaJson: const Value('[{"insert":"Note\\n"}]'),
            strokesJson: const Value('[]'),
            plainTextPreview: const Value('Note'),
            updatedAt: DateTime(2026, 12, 10, 5, 3),
          ),
        );

    final link = await (db.select(db.chunkDocumentLinks)
          ..where((t) => t.chunkId.equals(chunkId)))
        .getSingle();
    expect(link.startPage, 12);
    expect(link.endPage, 18);

    final note = await (db.select(db.lessonNotes)
          ..where((t) => t.chunkId.equals(chunkId)))
        .getSingle();
    expect(note.plainTextPreview, 'Note');
  });
}
