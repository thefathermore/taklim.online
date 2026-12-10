import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tiny_streak/core/clock/clock.dart';
import 'package:tiny_streak/core/db/app_database.dart';
import 'package:tiny_streak/core/utils/date_key.dart';
import 'package:tiny_streak/features/streak/models/streak_models.dart';
import 'package:tiny_streak/features/today/application/today_providers.dart';
import 'package:tiny_streak/features/today/presentation/today_screen.dart';

Program _prog() => Program(
      id: 1,
      name: 'Test Program',
      quizLanguage: 'English',
      preferredMode: 'listen',
      freezeTokens: 0,
      status: 'active',
      isDemo: false,
      createdAt: DateTime(2026, 12, 10, 4, 0),
    );

Chunk _chunk() => const Chunk(
      id: 1,
      programId: 1,
      sourceId: 1,
      chunkIndex: 0,
      globalOrder: 0,
      startSec: 0,
      endSec: 600,
      title: 'Lesson One',
      keyPointsJson: '["K1"]',
      status: 'ready',
    );

ProgramConfigSnapshot _cfg() => const ProgramConfigSnapshot(
      windowStartMin: 270,
      windowEndMin: 420,
      reminderLeadMin: 30,
      holidayWeekday: DateTime.sunday,
      quizWeekday: DateTime.saturday,
      effectiveFromDate: DateKey(2026, 12, 10),
    );

Future<void> _pumpState(
  WidgetTester tester,
  TodayDashboardState state,
  DateTime now,
) async {
  final clock = OverridableClock(initialNow: now);
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        todayDashboardProvider.overrideWith((ref) => Stream.value(state)),
        clockNotifierProvider.overrideWith(() => _FixedClockNotifier(clock)),
      ],
      child: const MaterialApp(home: TodayScreen()),
    ),
  );
  await tester.pump();
  await tester.pump();
}

class _FixedClockNotifier extends ClockNotifier {
  _FixedClockNotifier(this._clock);
  final OverridableClock _clock;
  @override
  OverridableClock build() => _clock;
}

void main() {
  const today = DateKey(2026, 12, 10);

  testWidgets('shows Preparing when no chunks exist yet', (tester) async {
    await _pumpState(
      tester,
      TodayDashboardState(
        program: _prog(),
        evaluation: const StreakEvaluation(
          entriesByDate: {},
          todayEntry: null,
          currentStreak: 0,
          longestStreak: 0,
          isProgramCompleted: false,
          nextChunkIndex: 0,
        ),
        chunks: const [],
        sources: const [
          Source(
            id: 1,
            programId: 1,
            youtubeVideoId: 'abc',
            title: 'S',
            thumbnailUrl: '',
            durationSec: 600,
            sortOrder: 0,
            failedModesJson: '[]',
            status: 'pending',
          ),
        ],
        latestConfig: null,
        isAiResting: false,
        needsManualTranscriptSourceId: null,
      ),
      DateTime(2026, 12, 10, 5, 0),
    );
    expect(find.text('Preparing your first lesson...'), findsOneWidget);
  });

  testWidgets('shows Opens at HH:MM when todayLocked', (tester) async {
    final entry = DayScheduleEntry(
      date: today,
      kind: DayKind.lesson,
      status: DayStatus.todayLocked,
      config: _cfg(),
      lessonNumber: 1,
      chunkIndex: 0,
    );
    await _pumpState(
      tester,
      TodayDashboardState(
        program: _prog(),
        evaluation: StreakEvaluation(
          entriesByDate: {today: entry},
          todayEntry: entry,
          currentStreak: 3,
          longestStreak: 3,
          isProgramCompleted: false,
          nextChunkIndex: 1,
        ),
        chunks: [_chunk()],
        sources: const [],
        latestConfig: null,
        isAiResting: false,
        needsManualTranscriptSourceId: null,
      ),
      DateTime(2026, 12, 10, 3, 30),
    );
    expect(find.text('Opens at 04:30'), findsOneWidget);
  });

  testWidgets('shows Ready and Start Listening when todayOpen', (tester) async {
    final entry = DayScheduleEntry(
      date: today,
      kind: DayKind.lesson,
      status: DayStatus.todayOpen,
      config: _cfg(),
      lessonNumber: 1,
      chunkIndex: 0,
    );
    await _pumpState(
      tester,
      TodayDashboardState(
        program: _prog(),
        evaluation: StreakEvaluation(
          entriesByDate: {today: entry},
          todayEntry: entry,
          currentStreak: 2,
          longestStreak: 2,
          isProgramCompleted: false,
          nextChunkIndex: 1,
        ),
        chunks: [_chunk()],
        sources: const [],
        latestConfig: null,
        isAiResting: false,
        needsManualTranscriptSourceId: null,
      ),
      DateTime(2026, 12, 10, 5, 0),
    );
    expect(find.text('Lesson One'), findsOneWidget);
    expect(find.text('Start Listening'), findsOneWidget);
  });

  testWidgets('shows Listened - quiz ready when todayListened',
      (tester) async {
    final entry = DayScheduleEntry(
      date: today,
      kind: DayKind.lesson,
      status: DayStatus.todayListened,
      config: _cfg(),
      lessonNumber: 1,
      chunkIndex: 0,
    );
    await _pumpState(
      tester,
      TodayDashboardState(
        program: _prog(),
        evaluation: StreakEvaluation(
          entriesByDate: {today: entry},
          todayEntry: entry,
          currentStreak: 2,
          longestStreak: 2,
          isProgramCompleted: false,
          nextChunkIndex: 1,
        ),
        chunks: [_chunk()],
        sources: const [],
        latestConfig: null,
        isAiResting: false,
        needsManualTranscriptSourceId: null,
      ),
      DateTime(2026, 12, 10, 5, 20),
    );
    expect(find.text('Listened — quiz ready'), findsOneWidget);
    expect(find.text('Answer 2 Questions'), findsOneWidget);
  });

  testWidgets('shows Done, Missed, Holiday, Weekly Quiz, and Completed states',
      (tester) async {
    for (final tc in [
      (DayKind.lesson, DayStatus.done, false, 'Done for today'),
      (DayKind.lesson, DayStatus.missed, false, 'Window closed for today'),
      (DayKind.holiday, DayStatus.holiday, false, 'Rest day'),
      (DayKind.weeklyQuiz, DayStatus.todayOpen, false, 'Weekly Synthesis Quiz'),
      (DayKind.completed, DayStatus.programCompleted, true, 'Program Completed!'),
    ]) {
      final entry = DayScheduleEntry(
        date: today,
        kind: tc.$1,
        status: tc.$2,
        config: _cfg(),
        weeklyQuizChunkIndices: tc.$1 == DayKind.weeklyQuiz ? [0, 1] : const [],
      );
      await _pumpState(
        tester,
        TodayDashboardState(
          program: _prog(),
          evaluation: StreakEvaluation(
            entriesByDate: {today: entry},
            todayEntry: entry,
            currentStreak: 4,
            longestStreak: 4,
            isProgramCompleted: tc.$3,
            nextChunkIndex: 1,
          ),
          chunks: [_chunk()],
          sources: const [],
          latestConfig: null,
          isAiResting: false,
          needsManualTranscriptSourceId: null,
        ),
        DateTime(2026, 12, 10, 5, 30),
      );
      expect(find.text(tc.$4), findsOneWidget);
    }
  });
}
