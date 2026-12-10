import 'package:drift/native.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tiny_streak/core/db/app_database.dart';
import 'package:tiny_streak/features/notes/presentation/notes_workspace.dart';

void main() {
  testWidgets('NotesWorkspace switches between Text (WYSIWYG) and Freehand',
      (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    final progId = await db.into(db.programs).insert(
          ProgramsCompanion.insert(
            name: 'P',
            createdAt: DateTime(2026, 12, 10, 5, 0),
          ),
        );
    final srcId = await db.into(db.sources).insert(
          SourcesCompanion.insert(
            programId: progId,
            youtubeVideoId: 'vid',
            title: 'S',
            thumbnailUrl: '',
            durationSec: 600,
            sortOrder: 0,
          ),
        );
    final chunkId = await db.into(db.chunks).insert(
          ChunksCompanion.insert(
            programId: progId,
            sourceId: srcId,
            chunkIndex: 0,
            globalOrder: 0,
            startSec: 0,
            endSec: 600,
            title: 'L1',
            keyPointsJson: '["K"]',
          ),
        );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            FlutterQuillLocalizations.delegate,
          ],
          home: Scaffold(
            body: NotesWorkspace(chunkId: chunkId, programId: progId),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Text'), findsOneWidget);
    expect(find.text('Freehand'), findsOneWidget);

    await tester.tap(find.text('Freehand'));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Pen'), findsOneWidget);
    expect(find.byTooltip('Highlighter'), findsOneWidget);
    expect(find.byTooltip('Undo'), findsOneWidget);

    await db.close();
  });
}
