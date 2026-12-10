import '../../core/utils/date_key.dart';
import 'models/streak_models.dart';
import 'streak_policy.dart';

/// Pure, deterministic streak & schedule evaluator.
///
/// Has zero Flutter or Drift dependencies so it can be exhaustively unit-tested
/// with any injected clock, config history, activation spans, and completions.
class StreakEngine {
  const StreakEngine._();

  static StreakEvaluation evaluate({
    required List<ProgramConfigSnapshot> configVersions,
    required List<ProgramActivationSpan> activationSpans,
    required List<DayCompletionRecord> completions,
    required int totalChunksCount,
    required DateTime nowLocal,
    StreakPolicy policy = const NoFreezePolicy(),
    int availableFreezeTokens = 0,
    int futureDaysToProject = 14,
  }) {
    if (configVersions.isEmpty || activationSpans.isEmpty) {
      return const StreakEvaluation(
        entriesByDate: {},
        todayEntry: null,
        currentStreak: 0,
        longestStreak: 0,
        isProgramCompleted: false,
        nextChunkIndex: 0,
      );
    }

    final sortedConfigs = [...configVersions]
      ..sort((a, b) => a.effectiveFromDate.compareTo(b.effectiveFromDate));
    final sortedSpans = [...activationSpans]
      ..sort((a, b) => a.activatedDate.compareTo(b.activatedDate));
    final completionByDate = {for (final c in completions) c.date: c};

    final today = DateKey.fromDateTime(nowLocal);
    final horizonEnd = today.addDays(futureDaysToProject);

    final firstStartDate = _effectiveSpanStartDate(
      sortedSpans.first,
      sortedConfigs,
    );

    final entries = <DateKey, DayScheduleEntry>{};
    var nextChunkIdx = 0;
    var lessonNumber = 0;
    final weeklyChunkAccumulator = <int>[];
    var programCompleted = false;
    var nextChunkIdxAsOfToday = 0;
    var programCompletedAsOfToday = false;

    final startWalk =
        firstStartDate < today ? firstStartDate : firstStartDate;
    final totalDays = horizonEnd.differenceInDays(startWalk);

    for (var offset = 0; offset <= totalDays; offset++) {
      final date = startWalk.addDays(offset);
      final config = _configForDate(date, sortedConfigs);
      final completion = completionByDate[date];
      final windowStart = date.toLocalDateTime(config.windowStartMin);
      final windowEnd = date.toLocalDateTime(config.windowEndMin);

      final isActiveOnDate = _isDateActiveInSpans(
        date: date,
        spans: sortedSpans,
        configs: sortedConfigs,
        completion: completion,
      );

      if (!isActiveOnDate) {
        entries[date] = DayScheduleEntry(
          date: date,
          kind: DayKind.paused,
          status: date > today ? DayStatus.future : DayStatus.paused,
          config: config,
          completion: completion,
        );
        continue;
      }

      if (programCompleted) {
        entries[date] = DayScheduleEntry(
          date: date,
          kind: DayKind.completed,
          status: DayStatus.programCompleted,
          config: config,
          completion: completion,
        );
        if (date <= today) {
          nextChunkIdxAsOfToday = nextChunkIdx;
          programCompletedAsOfToday = true;
        }
        continue;
      }

      if (date.weekday == config.holidayWeekday) {
        entries[date] = DayScheduleEntry(
          date: date,
          kind: DayKind.holiday,
          status: date > today ? DayStatus.future : DayStatus.holiday,
          config: config,
          completion: completion,
        );
        continue;
      }

      if (date.weekday == config.quizWeekday) {
        if (weeklyChunkAccumulator.isNotEmpty) {
          final covered = List<int>.unmodifiable(weeklyChunkAccumulator);
          weeklyChunkAccumulator.clear();

          final status = _evaluateRequiredDayStatus(
            date: date,
            today: today,
            nowLocal: nowLocal,
            windowStart: windowStart,
            windowEnd: windowEnd,
            isWeeklyQuiz: true,
            completion: completion,
          );

          entries[date] = DayScheduleEntry(
            date: date,
            kind: DayKind.weeklyQuiz,
            status: status,
            config: config,
            weeklyQuizChunkIndices: covered,
            completion: completion,
          );

          if (nextChunkIdx >= totalChunksCount &&
              (status == DayStatus.done || status == DayStatus.missed)) {
            programCompleted = true;
          }
          continue;
        } else {
          // 0 chunks scheduled since last quiz/start -> treat as rest day.
          entries[date] = DayScheduleEntry(
            date: date,
            kind: DayKind.holiday,
            status: date > today ? DayStatus.future : DayStatus.holiday,
            config: config,
            completion: completion,
          );
          if (nextChunkIdx >= totalChunksCount && totalChunksCount > 0) {
            programCompleted = true;
          }
          continue;
        }
      }

      // Regular lesson day.
      if (nextChunkIdx < totalChunksCount) {
        final chunkIdx = nextChunkIdx++;
        lessonNumber++;
        weeklyChunkAccumulator.add(chunkIdx);

        final status = _evaluateRequiredDayStatus(
          date: date,
          today: today,
          nowLocal: nowLocal,
          windowStart: windowStart,
          windowEnd: windowEnd,
          isWeeklyQuiz: false,
          completion: completion,
        );

        entries[date] = DayScheduleEntry(
          date: date,
          kind: DayKind.lesson,
          status: status,
          config: config,
          lessonNumber: lessonNumber,
          chunkIndex: chunkIdx,
          completion: completion,
        );
      } else if (weeklyChunkAccumulator.isNotEmpty) {
        // Waiting for the upcoming weekly quiz of the final partial week.
        entries[date] = DayScheduleEntry(
          date: date,
          kind: DayKind.holiday,
          status: date > today ? DayStatus.future : DayStatus.holiday,
          config: config,
          completion: completion,
        );
      } else {
        programCompleted = true;
        entries[date] = DayScheduleEntry(
          date: date,
          kind: DayKind.completed,
          status: DayStatus.programCompleted,
          config: config,
          completion: completion,
        );
      }

      if (date <= today) {
        nextChunkIdxAsOfToday = nextChunkIdx;
        programCompletedAsOfToday = programCompleted ||
            (totalChunksCount > 0 &&
                nextChunkIdx >= totalChunksCount &&
                weeklyChunkAccumulator.isEmpty &&
                (entries[date]?.status == DayStatus.done ||
                    entries[date]?.status == DayStatus.missed ||
                    entries[date]?.kind == DayKind.completed));
      }
    }

    // Compute currentStreak & longestStreak purely from evaluated history.
    var currentStreak = 0;
    var longestStreak = 0;
    var remainingTokens = availableFreezeTokens;

    final evaluatedDates = entries.keys.where((d) => d <= today).toList()
      ..sort();

    for (final d in evaluatedDates) {
      final entry = entries[d]!;
      if (!entry.isRequired) continue;

      switch (entry.status) {
        case DayStatus.done:
          currentStreak++;
          if (currentStreak > longestStreak) {
            longestStreak = currentStreak;
          }
        case DayStatus.missed:
          final grace = policy.evaluateMiss(
            date: d,
            availableFreezeTokens: remainingTokens,
          );
          if (grace.forgiven) {
            remainingTokens -= grace.tokensConsumed;
          } else {
            currentStreak = 0;
          }
        case DayStatus.todayOpen:
        case DayStatus.todayListened:
        case DayStatus.todayLocked:
        case DayStatus.holiday:
        case DayStatus.paused:
        case DayStatus.future:
        case DayStatus.programCompleted:
          break;
      }
    }

    final todayEntry = entries[today];

    return StreakEvaluation(
      entriesByDate: Map.unmodifiable(entries),
      todayEntry: todayEntry,
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      isProgramCompleted: programCompletedAsOfToday,
      nextChunkIndex: nextChunkIdxAsOfToday,
    );
  }

  static ProgramConfigSnapshot _configForDate(
    DateKey date,
    List<ProgramConfigSnapshot> sortedConfigs,
  ) {
    var chosen = sortedConfigs.first;
    for (final cfg in sortedConfigs) {
      if (cfg.effectiveFromDate <= date) {
        chosen = cfg;
      } else {
        break;
      }
    }
    return chosen;
  }

  static DateKey _effectiveSpanStartDate(
    ProgramActivationSpan span,
    List<ProgramConfigSnapshot> sortedConfigs,
  ) {
    final cfg = _configForDate(span.activatedDate, sortedConfigs);
    final windowEnd = span.activatedDate.toLocalDateTime(cfg.windowEndMin);
    if (!span.activatedAt.isBefore(windowEnd)) {
      return span.activatedDate.addDays(1);
    }
    return span.activatedDate;
  }

  static bool _isDateActiveInSpans({
    required DateKey date,
    required List<ProgramActivationSpan> spans,
    required List<ProgramConfigSnapshot> configs,
    required DayCompletionRecord? completion,
  }) {
    for (final span in spans) {
      final startDate = _effectiveSpanStartDate(span, configs);
      if (date < startDate) continue;

      final pausedDate = span.pausedDate;
      final pausedAt = span.pausedAt;
      if (pausedDate == null || pausedAt == null) {
        return true;
      }

      if (date < pausedDate) return true;
      if (date == pausedDate) {
        final cfg = _configForDate(date, configs);
        final windowStart = date.toLocalDateTime(cfg.windowStartMin);
        final windowEnd = date.toLocalDateTime(cfg.windowEndMin);

        final wasDone = _isCompletedInWindow(
          completion: completion,
          windowStart: windowStart,
          windowEnd: windowEnd,
          isWeeklyQuiz: date.weekday == cfg.quizWeekday,
        );
        if (wasDone) return true;

        // If paused before windowEnd without finishing, freeze without burning.
        // If paused at/after windowEnd without finishing, that day was already missed.
        return !pausedAt.isBefore(windowEnd);
      }
    }
    return false;
  }

  static bool _isCompletedInWindow({
    required DayCompletionRecord? completion,
    required DateTime windowStart,
    required DateTime windowEnd,
    required bool isWeeklyQuiz,
  }) {
    if (completion == null) return false;
    final quizAt = completion.quizAnsweredAt;
    if (quizAt == null) return false;
    final quizInWindow =
        !quizAt.isBefore(windowStart) && !quizAt.isAfter(windowEnd);
    if (!quizInWindow) return false;

    if (isWeeklyQuiz) return true;

    final listenedAt = completion.listenedAt;
    if (listenedAt == null) return false;
    return !listenedAt.isBefore(windowStart) &&
        !listenedAt.isAfter(windowEnd);
  }

  static DayStatus _evaluateRequiredDayStatus({
    required DateKey date,
    required DateKey today,
    required DateTime nowLocal,
    required DateTime windowStart,
    required DateTime windowEnd,
    required bool isWeeklyQuiz,
    required DayCompletionRecord? completion,
  }) {
    final done = _isCompletedInWindow(
      completion: completion,
      windowStart: windowStart,
      windowEnd: windowEnd,
      isWeeklyQuiz: isWeeklyQuiz,
    );

    if (date > today) return DayStatus.future;
    if (date < today) return done ? DayStatus.done : DayStatus.missed;

    // date == today
    if (done) return DayStatus.done;
    if (nowLocal.isBefore(windowStart)) return DayStatus.todayLocked;
    if (nowLocal.isAfter(windowEnd)) return DayStatus.missed;

    if (!isWeeklyQuiz && completion?.listenedAt != null) {
      final listenedAt = completion!.listenedAt!;
      if (!listenedAt.isBefore(windowStart) && !listenedAt.isAfter(windowEnd)) {
        return DayStatus.todayListened;
      }
    }
    return DayStatus.todayOpen;
  }
}
