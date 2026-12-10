import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_streak/core/utils/date_key.dart';
import 'package:tiny_streak/features/streak/models/streak_models.dart';
import 'package:tiny_streak/features/streak/streak_engine.dart';
import 'package:tiny_streak/features/streak/streak_policy.dart';

class _StreakCase {
  const _StreakCase({
    required this.name,
    required this.configs,
    required this.spans,
    required this.completions,
    required this.totalChunks,
    required this.nowLocal,
    required this.expectedCurrentStreak,
    required this.expectedLongestStreak,
    this.expectedTodayStatus,
    this.expectedTodayKind,
    this.expectedTodayChunkIndex,
    this.expectedWeeklyQuizChunks,
    this.expectedCompleted = false,
    this.checkDates = const {},
  });

  final String name;
  final List<ProgramConfigSnapshot> configs;
  final List<ProgramActivationSpan> spans;
  final List<DayCompletionRecord> completions;
  final int totalChunks;
  final DateTime nowLocal;
  final int expectedCurrentStreak;
  final int expectedLongestStreak;
  final DayStatus? expectedTodayStatus;
  final DayKind? expectedTodayKind;
  final int? expectedTodayChunkIndex;
  final List<int>? expectedWeeklyQuizChunks;
  final bool expectedCompleted;
  final Map<DateKey, DayStatus> checkDates;
}

ProgramConfigSnapshot _defaultCfg(DateKey effectiveFrom) =>
    ProgramConfigSnapshot(
      windowStartMin: 270, // 04:30
      windowEndMin: 420, // 07:00
      reminderLeadMin: 30,
      holidayWeekday: DateTime.sunday,
      quizWeekday: DateTime.saturday,
      effectiveFromDate: effectiveFrom,
    );

DayCompletionRecord _doneOn(DateKey d, {int startMin = 300, int endMin = 315}) {
  return DayCompletionRecord(
    date: d,
    listenedAt: d.toLocalDateTime(startMin),
    quizAnsweredAt: d.toLocalDateTime(endMin),
    score: 2,
    totalQuestions: 2,
  );
}

void main() {
  // 2026-12-07 is a Monday.
  const mon = DateKey(2026, 12, 7);
  const tue = DateKey(2026, 12, 8);
  const wed = DateKey(2026, 12, 9);
  const thu = DateKey(2026, 12, 10);
  const fri = DateKey(2026, 12, 11);
  const sat = DateKey(2026, 12, 12);
  const sun = DateKey(2026, 12, 13);
  const mon2 = DateKey(2026, 12, 14);
  const tue2 = DateKey(2026, 12, 15);

  final cases = <_StreakCase>[
    _StreakCase(
      name: '1. Lesson completed inside window -> DONE, streak 1',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [_doneOn(mon)],
      totalChunks: 10,
      nowLocal: mon.toLocalDateTime(330),
      expectedCurrentStreak: 1,
      expectedLongestStreak: 1,
      expectedTodayStatus: DayStatus.done,
      expectedTodayKind: DayKind.lesson,
      expectedTodayChunkIndex: 0,
    ),
    _StreakCase(
      name: '2. Lesson completed at exact windowStart -> DONE',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [_doneOn(mon, startMin: 270, endMin: 270)],
      totalChunks: 10,
      nowLocal: mon.toLocalDateTime(270),
      expectedCurrentStreak: 1,
      expectedLongestStreak: 1,
      expectedTodayStatus: DayStatus.done,
    ),
    _StreakCase(
      name: '3. Lesson completed 1 second before windowEnd -> DONE',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [
        DayCompletionRecord(
          date: mon,
          listenedAt: DateTime(2026, 12, 7, 6, 59, 50),
          quizAnsweredAt: DateTime(2026, 12, 7, 6, 59, 59),
        ),
      ],
      totalChunks: 10,
      nowLocal: DateTime(2026, 12, 7, 7, 5, 0),
      expectedCurrentStreak: 1,
      expectedLongestStreak: 1,
      expectedTodayStatus: DayStatus.done,
    ),
    _StreakCase(
      name: '4. Lesson completed 1 second after windowEnd -> MISSED',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [
        DayCompletionRecord(
          date: mon,
          listenedAt: DateTime(2026, 12, 7, 6, 55, 0),
          quizAnsweredAt: DateTime(2026, 12, 7, 7, 0, 1),
        ),
      ],
      totalChunks: 10,
      nowLocal: DateTime(2026, 12, 7, 7, 0, 2),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 0,
      expectedTodayStatus: DayStatus.missed,
    ),
    _StreakCase(
      name: '5. Listened in window, quiz missing after windowEnd -> MISSED',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [
        DayCompletionRecord(
          date: mon,
          listenedAt: mon.toLocalDateTime(300),
          quizAnsweredAt: null,
        ),
      ],
      totalChunks: 10,
      nowLocal: mon.toLocalDateTime(450),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 0,
      expectedTodayStatus: DayStatus.missed,
    ),
    _StreakCase(
      name: '6. Listened in window, quiz pending while open -> todayListened',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [
        DayCompletionRecord(
          date: mon,
          listenedAt: mon.toLocalDateTime(300),
          quizAnsweredAt: null,
        ),
      ],
      totalChunks: 10,
      nowLocal: mon.toLocalDateTime(350),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 0,
      expectedTodayStatus: DayStatus.todayListened,
    ),
    _StreakCase(
      name: '7. Today before windowStart -> todayLocked',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(200),
          activatedDate: mon,
        ),
      ],
      completions: const [],
      totalChunks: 10,
      nowLocal: mon.toLocalDateTime(250),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 0,
      expectedTodayStatus: DayStatus.todayLocked,
    ),
    _StreakCase(
      name: '8. Today inside window, not started -> todayOpen',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(200),
          activatedDate: mon,
        ),
      ],
      completions: const [],
      totalChunks: 10,
      nowLocal: mon.toLocalDateTime(300),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 0,
      expectedTodayStatus: DayStatus.todayOpen,
    ),
    _StreakCase(
      name: '9. Holiday preserves streak without incrementing',
      configs: [
        ProgramConfigSnapshot(
          windowStartMin: 270,
          windowEndMin: 420,
          reminderLeadMin: 30,
          holidayWeekday: DateTime.tuesday,
          quizWeekday: DateTime.saturday,
          effectiveFromDate: mon,
        ),
      ],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [_doneOn(mon), _doneOn(wed)],
      totalChunks: 10,
      nowLocal: wed.toLocalDateTime(350),
      expectedCurrentStreak: 2,
      expectedLongestStreak: 2,
      expectedTodayStatus: DayStatus.done,
      checkDates: {tue: DayStatus.holiday},
    ),
    _StreakCase(
      name: '10. Full week (5 lessons + Sat quiz + Sun holiday) -> streak 6',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [
        _doneOn(mon),
        _doneOn(tue),
        _doneOn(wed),
        _doneOn(thu),
        _doneOn(fri),
        DayCompletionRecord(date: sat, quizAnsweredAt: sat.toLocalDateTime(320)),
      ],
      totalChunks: 20,
      nowLocal: sun.toLocalDateTime(300),
      expectedCurrentStreak: 6,
      expectedLongestStreak: 6,
      expectedTodayStatus: DayStatus.holiday,
      expectedTodayKind: DayKind.holiday,
    ),
    _StreakCase(
      name: '11. Weekly quiz missed resets currentStreak, keeps longestStreak',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [
        _doneOn(mon),
        _doneOn(tue),
        _doneOn(wed),
        _doneOn(thu),
        _doneOn(fri),
        // sat missed
      ],
      totalChunks: 20,
      nowLocal: mon2.toLocalDateTime(300),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 5,
      expectedTodayStatus: DayStatus.todayOpen,
      checkDates: {sat: DayStatus.missed, sun: DayStatus.holiday},
    ),
    _StreakCase(
      name: '12. Partial first week (Thu+Fri) -> Sat quiz covers 2 chunks',
      configs: [_defaultCfg(thu)],
      spans: [
        ProgramActivationSpan(
          activatedAt: thu.toLocalDateTime(240),
          activatedDate: thu,
        ),
      ],
      completions: [_doneOn(thu), _doneOn(fri)],
      totalChunks: 10,
      nowLocal: sat.toLocalDateTime(300),
      expectedCurrentStreak: 2,
      expectedLongestStreak: 2,
      expectedTodayKind: DayKind.weeklyQuiz,
      expectedTodayStatus: DayStatus.todayOpen,
      expectedWeeklyQuizChunks: [0, 1],
    ),
    _StreakCase(
      name: '13. Starts ON weekly quiz day (0 chunks) -> rest/holiday day',
      configs: [_defaultCfg(sat)],
      spans: [
        ProgramActivationSpan(
          activatedAt: sat.toLocalDateTime(240),
          activatedDate: sat,
        ),
      ],
      completions: const [],
      totalChunks: 10,
      nowLocal: sat.toLocalDateTime(300),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 0,
      expectedTodayKind: DayKind.holiday,
      expectedTodayStatus: DayStatus.holiday,
    ),
    _StreakCase(
      name: '14. Week with missed lessons still runs Sat quiz for all 5 chunks',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [
        _doneOn(mon),
        // tue, wed, thu missed
        _doneOn(fri),
        DayCompletionRecord(date: sat, quizAnsweredAt: sat.toLocalDateTime(320)),
      ],
      totalChunks: 20,
      nowLocal: sat.toLocalDateTime(330),
      expectedCurrentStreak: 2,
      expectedLongestStreak: 2,
      expectedTodayKind: DayKind.weeklyQuiz,
      expectedTodayStatus: DayStatus.done,
      expectedWeeklyQuizChunks: [0, 1, 2, 3, 4],
    ),
    _StreakCase(
      name: '15. Missed day does NOT re-serve missed chunk; next day advances',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: const [], // mon missed
      totalChunks: 10,
      nowLocal: tue.toLocalDateTime(300),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 0,
      expectedTodayStatus: DayStatus.todayOpen,
      expectedTodayChunkIndex: 1,
      checkDates: {mon: DayStatus.missed},
    ),
    _StreakCase(
      name: '16. Mid-week window change applies from tomorrow, keeps history',
      configs: [
        _defaultCfg(mon),
        ProgramConfigSnapshot(
          windowStartMin: 480, // 08:00
          windowEndMin: 600, // 10:00
          reminderLeadMin: 30,
          holidayWeekday: DateTime.sunday,
          quizWeekday: DateTime.saturday,
          effectiveFromDate: tue,
        ),
      ],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [
        _doneOn(mon, startMin: 300, endMin: 315), // valid in old 04:30-07:00
      ],
      totalChunks: 10,
      nowLocal: tue.toLocalDateTime(300), // 05:00 is locked under new 08:00 start
      expectedCurrentStreak: 1,
      expectedLongestStreak: 1,
      expectedTodayStatus: DayStatus.todayLocked,
      checkDates: {mon: DayStatus.done},
    ),
    _StreakCase(
      name: '17. Mid-week holiday/quiz swap applies from tomorrow only',
      configs: [
        _defaultCfg(mon),
        ProgramConfigSnapshot(
          windowStartMin: 270,
          windowEndMin: 420,
          reminderLeadMin: 30,
          holidayWeekday: DateTime.wednesday,
          quizWeekday: DateTime.saturday,
          effectiveFromDate: wed,
        ),
      ],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [_doneOn(mon), _doneOn(tue)],
      totalChunks: 10,
      nowLocal: wed.toLocalDateTime(300),
      expectedCurrentStreak: 2,
      expectedLongestStreak: 2,
      expectedTodayKind: DayKind.holiday,
      expectedTodayStatus: DayStatus.holiday,
    ),
    _StreakCase(
      name: '18. Pause BEFORE windowEnd (not done) -> paused, no burn, no chunk',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
          pausedAt: tue.toLocalDateTime(300),
          pausedDate: tue,
        ),
      ],
      completions: [_doneOn(mon)],
      totalChunks: 10,
      nowLocal: wed.toLocalDateTime(300),
      expectedCurrentStreak: 1,
      expectedLongestStreak: 1,
      checkDates: {mon: DayStatus.done, tue: DayStatus.paused, wed: DayStatus.paused},
    ),
    _StreakCase(
      name: '19. Pause AFTER today DONE -> today stays DONE',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
          pausedAt: tue.toLocalDateTime(330),
          pausedDate: tue,
        ),
      ],
      completions: [_doneOn(mon), _doneOn(tue)],
      totalChunks: 10,
      nowLocal: wed.toLocalDateTime(300),
      expectedCurrentStreak: 2,
      expectedLongestStreak: 2,
      checkDates: {tue: DayStatus.done, wed: DayStatus.paused},
    ),
    _StreakCase(
      name: '20. Pause AFTER windowEnd (not done) -> today MISSED, streak 0',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
          pausedAt: tue.toLocalDateTime(450),
          pausedDate: tue,
        ),
      ],
      completions: [_doneOn(mon)],
      totalChunks: 10,
      nowLocal: wed.toLocalDateTime(300),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 1,
      checkDates: {tue: DayStatus.missed, wed: DayStatus.paused},
    ),
    _StreakCase(
      name: '21. Paused 14 days then resumed with window open -> streak continues',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
          pausedAt: tue.toLocalDateTime(300),
          pausedDate: tue,
        ),
        ProgramActivationSpan(
          activatedAt: tue.addDays(14).toLocalDateTime(240),
          activatedDate: tue.addDays(14),
        ),
      ],
      completions: [_doneOn(mon)],
      totalChunks: 10,
      nowLocal: tue.addDays(14).toLocalDateTime(300),
      expectedCurrentStreak: 1,
      expectedLongestStreak: 1,
      expectedTodayStatus: DayStatus.todayOpen,
      expectedTodayChunkIndex: 1,
    ),
    _StreakCase(
      name: '22. Paused then resumed AFTER windowEnd -> starts tomorrow',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
          pausedAt: tue.toLocalDateTime(300),
          pausedDate: tue,
        ),
        ProgramActivationSpan(
          activatedAt: wed.toLocalDateTime(500),
          activatedDate: wed,
        ),
      ],
      completions: [_doneOn(mon)],
      totalChunks: 10,
      nowLocal: wed.toLocalDateTime(510),
      expectedCurrentStreak: 1,
      expectedLongestStreak: 1,
      expectedTodayStatus: DayStatus.paused,
    ),
    _StreakCase(
      name: '23. Multi-day absence (10 days) -> missed days reset streak',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [_doneOn(mon), _doneOn(tue)],
      totalChunks: 20,
      nowLocal: mon.addDays(10).toLocalDateTime(300),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 2,
      expectedTodayStatus: DayStatus.todayOpen,
    ),
    _StreakCase(
      name: '24. Timezone/wall-clock shift -> evaluated in local wall-clock',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [
        _doneOn(mon, startMin: 280, endMin: 295),
        _doneOn(tue, startMin: 280, endMin: 295),
      ],
      totalChunks: 10,
      nowLocal: wed.toLocalDateTime(275),
      expectedCurrentStreak: 2,
      expectedLongestStreak: 2,
      expectedTodayStatus: DayStatus.todayOpen,
    ),
    _StreakCase(
      name: '25. First day created BEFORE windowStart -> starts today (locked)',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(180),
          activatedDate: mon,
        ),
      ],
      completions: const [],
      totalChunks: 10,
      nowLocal: mon.toLocalDateTime(200),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 0,
      expectedTodayStatus: DayStatus.todayLocked,
      expectedTodayChunkIndex: 0,
    ),
    _StreakCase(
      name: '26. First day created DURING window -> starts today (open)',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(300),
          activatedDate: mon,
        ),
      ],
      completions: const [],
      totalChunks: 10,
      nowLocal: mon.toLocalDateTime(310),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 0,
      expectedTodayStatus: DayStatus.todayOpen,
      expectedTodayChunkIndex: 0,
    ),
    _StreakCase(
      name: '27. First day created AFTER windowEnd -> starts tomorrow',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(430),
          activatedDate: mon,
        ),
      ],
      completions: const [],
      totalChunks: 10,
      nowLocal: mon.toLocalDateTime(440),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 0,
      expectedTodayStatus: null, // schedule starts tomorrow
    ),
    _StreakCase(
      name: '28. End of program (all chunks + final weekly quiz) -> completed',
      configs: [_defaultCfg(thu)],
      spans: [
        ProgramActivationSpan(
          activatedAt: thu.toLocalDateTime(240),
          activatedDate: thu,
        ),
      ],
      completions: [
        _doneOn(thu),
        _doneOn(fri),
        DayCompletionRecord(date: sat, quizAnsweredAt: sat.toLocalDateTime(320)),
      ],
      totalChunks: 2,
      nowLocal: mon2.toLocalDateTime(300),
      expectedCurrentStreak: 3,
      expectedLongestStreak: 3,
      expectedCompleted: true,
      expectedTodayKind: DayKind.completed,
      expectedTodayStatus: DayStatus.programCompleted,
    ),
    _StreakCase(
      name: '29. Multiple streaks -> longestStreak tracks max historical run',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [
        _doneOn(mon),
        _doneOn(tue),
        _doneOn(wed),
        // thu missed
        _doneOn(fri),
        DayCompletionRecord(date: sat, quizAnsweredAt: sat.toLocalDateTime(320)),
      ],
      totalChunks: 20,
      nowLocal: mon2.toLocalDateTime(300),
      expectedCurrentStreak: 2,
      expectedLongestStreak: 3,
      expectedTodayStatus: DayStatus.todayOpen,
    ),
    _StreakCase(
      name: '30. NoFreezePolicy ignores available freezeTokens',
      configs: [_defaultCfg(mon)],
      spans: [
        ProgramActivationSpan(
          activatedAt: mon.toLocalDateTime(240),
          activatedDate: mon,
        ),
      ],
      completions: [_doneOn(mon)],
      totalChunks: 10,
      nowLocal: wed.toLocalDateTime(300),
      expectedCurrentStreak: 0,
      expectedLongestStreak: 1,
      expectedTodayStatus: DayStatus.todayOpen,
      checkDates: {tue: DayStatus.missed, tue2: DayStatus.future},
    ),
  ];

  for (final tc in cases) {
    test(tc.name, () {
      final result = StreakEngine.evaluate(
        configVersions: tc.configs,
        activationSpans: tc.spans,
        completions: tc.completions,
        totalChunksCount: tc.totalChunks,
        nowLocal: tc.nowLocal,
        policy: const NoFreezePolicy(),
        availableFreezeTokens: 3,
      );

      expect(result.currentStreak, tc.expectedCurrentStreak);
      expect(result.longestStreak, tc.expectedLongestStreak);
      expect(result.isProgramCompleted, tc.expectedCompleted);

      if (tc.expectedTodayStatus != null) {
        expect(result.todayEntry?.status, tc.expectedTodayStatus);
      } else if (tc.name.startsWith('27.')) {
        expect(result.todayEntry, isNull);
      }

      if (tc.expectedTodayKind != null) {
        expect(result.todayEntry?.kind, tc.expectedTodayKind);
      }
      if (tc.expectedTodayChunkIndex != null) {
        expect(result.todayEntry?.chunkIndex, tc.expectedTodayChunkIndex);
      }
      if (tc.expectedWeeklyQuizChunks != null) {
        expect(
          result.todayEntry?.weeklyQuizChunkIndices,
          tc.expectedWeeklyQuizChunks,
        );
      }
      for (final entry in tc.checkDates.entries) {
        expect(
          result.entriesByDate[entry.key]?.status,
          entry.value,
          reason: 'Date ${entry.key}',
        );
      }
    });
  }
}
