import '../../../core/utils/date_key.dart';

enum DayKind {
  holiday,
  lesson,
  weeklyQuiz,
  paused,
  completed,
}

enum DayStatus {
  done,
  missed,
  todayOpen,
  todayListened,
  todayLocked,
  holiday,
  paused,
  future,
  programCompleted,
}

class ProgramConfigSnapshot {
  const ProgramConfigSnapshot({
    required this.windowStartMin,
    required this.windowEndMin,
    required this.reminderLeadMin,
    required this.holidayWeekday,
    required this.quizWeekday,
    required this.effectiveFromDate,
  });

  final int windowStartMin;
  final int windowEndMin;
  final int reminderLeadMin;
  final int holidayWeekday;
  final int quizWeekday;
  final DateKey effectiveFromDate;
}

class ProgramActivationSpan {
  const ProgramActivationSpan({
    required this.activatedAt,
    required this.activatedDate,
    this.pausedAt,
    this.pausedDate,
  });

  final DateTime activatedAt;
  final DateKey activatedDate;
  final DateTime? pausedAt;
  final DateKey? pausedDate;
}

class DayCompletionRecord {
  const DayCompletionRecord({
    required this.date,
    this.listenedAt,
    this.quizAnsweredAt,
    this.score,
    this.totalQuestions,
  });

  final DateKey date;
  final DateTime? listenedAt;
  final DateTime? quizAnsweredAt;
  final int? score;
  final int? totalQuestions;
}

class DayScheduleEntry {
  const DayScheduleEntry({
    required this.date,
    required this.kind,
    required this.status,
    required this.config,
    this.lessonNumber,
    this.chunkIndex,
    this.weeklyQuizChunkIndices = const [],
    this.completion,
  });

  final DateKey date;
  final DayKind kind;
  final DayStatus status;
  final ProgramConfigSnapshot config;

  /// 1-based lesson number for lesson days.
  final int? lessonNumber;

  /// 0-based index into the program's ordered chunk list.
  final int? chunkIndex;

  /// 0-based chunk indices covered if this is a weeklyQuiz day.
  final List<int> weeklyQuizChunkIndices;

  final DayCompletionRecord? completion;

  bool get isRequired =>
      kind == DayKind.lesson || kind == DayKind.weeklyQuiz;
}

class StreakEvaluation {
  const StreakEvaluation({
    required this.entriesByDate,
    required this.todayEntry,
    required this.currentStreak,
    required this.longestStreak,
    required this.isProgramCompleted,
    required this.nextChunkIndex,
  });

  final Map<DateKey, DayScheduleEntry> entriesByDate;
  final DayScheduleEntry? todayEntry;
  final int currentStreak;
  final int longestStreak;
  final bool isProgramCompleted;
  final int nextChunkIndex;
}
