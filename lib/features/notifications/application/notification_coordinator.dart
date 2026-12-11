import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/clock.dart';
import '../../../core/constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/date_key.dart';
import '../../streak/models/streak_models.dart';
import '../../streak/streak_engine.dart';
import '../data/notification_scheduler.dart';

class NotificationCoordinator {
  NotificationCoordinator({
    required this.db,
    required this.scheduler,
    required this.clock,
  });

  final AppDatabase db;
  final NotificationScheduler scheduler;
  final Clock clock;

  static int startNotificationId(DateKey date) =>
      (date.year % 100) * 100000 + date.month * 1000 + date.day * 10 + 1;

  static int reminderNotificationId(DateKey date) =>
      (date.year % 100) * 100000 + date.month * 1000 + date.day * 10 + 2;

  static const int lessonFinishedNotificationId = 999001;

  Future<void> rescheduleRolling14Days() async {
    await scheduler.cancelAll();

    final settings = await db.getOrCreateSettings();
    final programId = settings.activeProgramId;
    if (programId == null) return;

    final program = await (db.select(db.programs)
          ..where((t) => t.id.equals(programId)))
        .getSingleOrNull();
    if (program == null || program.status != 'active') return;

    final configs = await (db.select(db.programConfigVersions)
          ..where((t) => t.programId.equals(programId))
          ..orderBy([(t) => OrderingTerm.asc(t.effectiveFromDate)]))
        .get();
    final spans = await (db.select(db.programActivationPeriods)
          ..where((t) => t.programId.equals(programId)))
        .get();
    final records = await (db.select(db.dayRecords)
          ..where((t) => t.programId.equals(programId)))
        .get();
    final chunks = await (db.select(db.chunks)
          ..where((t) => t.programId.equals(programId))
          ..orderBy([(t) => OrderingTerm.asc(t.globalOrder)]))
        .get();

    final now = clock.now();
    final today = DateKey.fromDateTime(now);
    final eval = StreakEngine.evaluate(
      configVersions: configs
          .map(
            (c) => ProgramConfigSnapshot(
              windowStartMin: c.windowStartMin,
              windowEndMin: c.windowEndMin,
              reminderLeadMin: c.reminderLeadMin,
              holidayWeekday: c.holidayWeekday,
              quizWeekday: c.quizWeekday,
              effectiveFromDate: DateKey.fromYmd(c.effectiveFromDate),
            ),
          )
          .toList(),
      activationSpans: spans
          .map(
            (s) => ProgramActivationSpan(
              activatedAt: s.activatedAt,
              activatedDate: DateKey.fromYmd(s.activatedDate),
              pausedAt: s.pausedAt,
              pausedDate:
                  s.pausedDate != null ? DateKey.fromYmd(s.pausedDate!) : null,
            ),
          )
          .toList(),
      completions: records
          .map(
            (r) => DayCompletionRecord(
              date: DateKey.fromYmd(r.dateYmd),
              listenedAt: r.listenedAt,
              quizAnsweredAt: r.quizAnsweredAt,
              score: r.score,
              totalQuestions: r.totalQuestions,
            ),
          )
          .toList(),
      totalChunksCount: chunks.length,
      nowLocal: now,
      futureDaysToProject: AppConstants.lookaheadLessonDays,
    );

    for (var offset = 0; offset < AppConstants.lookaheadLessonDays; offset++) {
      final date = today.addDays(offset);
      final entry = eval.entriesByDate[date];
      if (entry == null || !entry.isRequired) continue;
      if (entry.status == DayStatus.done || entry.status == DayStatus.missed) {
        continue;
      }

      final windowStart = date.toLocalDateTime(entry.config.windowStartMin);
      final windowEnd = date.toLocalDateTime(entry.config.windowEndMin);
      final leadTime =
          windowEnd.subtract(Duration(minutes: entry.config.reminderLeadMin));

      if (windowStart.isAfter(now)) {
        String titleText;
        if (entry.kind == DayKind.weeklyQuiz) {
          titleText = "Today's weekly quiz is open";
        } else {
          final chunk = (entry.chunkIndex != null &&
                  entry.chunkIndex! < chunks.length)
              ? chunks[entry.chunkIndex!]
              : null;
          final mins = chunk != null
              ? ((chunk.endSec - chunk.startSec) / 60).ceil().clamp(1, 15)
              : 15;
          final lessonTitle = chunk?.title ?? 'Daily Lesson';
          titleText = "Today's lesson: $lessonTitle ($mins min)";
        }

        await scheduler.scheduleExact(
          ScheduledNotificationItem(
            id: startNotificationId(date),
            scheduledAt: windowStart,
            title: AppConstants.appName,
            body: titleText,
          ),
        );
      }

      if (leadTime.isAfter(now)) {
        final leadMins = entry.config.reminderLeadMin;
        final streak = eval.currentStreak;
        await scheduler.scheduleExact(
          ScheduledNotificationItem(
            id: reminderNotificationId(date),
            scheduledAt: leadTime,
            title: AppConstants.appName,
            body: '$leadMins min left to keep your $streak-day streak',
          ),
        );
      }
    }
  }

  Future<void> cancelTodayReminder(DateKey today) async {
    await scheduler.cancel(reminderNotificationId(today));
  }

  Future<void> notifyLessonFinished() async {
    await scheduler.showNow(
      id: lessonFinishedNotificationId,
      title: AppConstants.appName,
      body: 'Lesson finished, answer your 2 questions',
    );
  }
}

final notificationCoordinatorProvider =
    Provider<NotificationCoordinator>((ref) {
  return NotificationCoordinator(
    db: ref.watch(appDatabaseProvider),
    scheduler: ref.watch(notificationSchedulerProvider),
    clock: ref.watch(clockNotifierProvider),
  );
});
