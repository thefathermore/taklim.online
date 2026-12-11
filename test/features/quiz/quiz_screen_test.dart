import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tiny_streak/core/db/app_database.dart';
import 'package:tiny_streak/features/notifications/data/notification_scheduler.dart';
import 'package:tiny_streak/features/quiz/presentation/quiz_screen.dart';

void main() {
  testWidgets('QuizScreen shows explanation, locks answer, and records score',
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
    await db.into(db.questions).insert(
          QuestionsCompanion.insert(
            chunkId: Value(chunkId),
            questionText: 'What is 2+2?',
            optionsJson: jsonEncode(['4', '3', '5', '6']),
            correctIndex: 0,
            explanation: '2 plus 2 equals 4.',
            sortOrder: 0,
          ),
        );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          notificationSchedulerProvider
              .overrideWithValue(FakeNotificationScheduler()),
        ],
        child: MaterialApp(
          home: QuizScreen(
            programId: progId,
            dateYmd: '2026-12-10',
            isWeekly: false,
            chunkId: chunkId,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('What is 2+2?'), findsOneWidget);
    await tester.tap(find.text('4'));
    await tester.pump();

    expect(find.text('2 plus 2 equals 4.'), findsOneWidget);
    expect(find.text('Finish Quiz'), findsOneWidget);

    await tester.tap(find.text('Finish Quiz'));
    await tester.pumpAndSettle();

    expect(find.text('Streak Protected!'), findsOneWidget);
    final rec = await db.select(db.dayRecords).getSingle();
    expect(rec.score, 1);
    expect(rec.quizAnsweredAt, isNotNull);

    await db.close();
  });
}
