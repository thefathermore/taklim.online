import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/timezone.dart' as tz;

class ScheduledNotificationItem {
  const ScheduledNotificationItem({
    required this.id,
    required this.scheduledAt,
    required this.title,
    required this.body,
  });

  final int id;
  final DateTime scheduledAt;
  final String title;
  final String body;
}

/// Interface for local & exact-alarm notifications so tests can verify
/// scheduled/cancelled notifications deterministically.
abstract class NotificationScheduler {
  Future<void> initialize();
  Future<void> scheduleExact(ScheduledNotificationItem item);
  Future<void> showNow({
    required int id,
    required String title,
    required String body,
  });
  Future<void> cancel(int id);
  Future<void> cancelAll();
}

class LocalNotificationScheduler implements NotificationScheduler {
  LocalNotificationScheduler([FlutterLocalNotificationsPlugin? plugin])
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  static const _channelId = 'tiny_streak_reminders';
  static const _channelName = 'Daily Study Reminders';

  @override
  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    try {
      final tzName = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(tzName.identifier));
    } catch (_) {}

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    await _plugin.initialize(settings: initSettings);
  }

  NotificationDetails _details() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        _channelName,
        importance: Importance.high,
        priority: Priority.high,
      ),
    );
  }

  @override
  Future<void> scheduleExact(ScheduledNotificationItem item) async {
    await initialize();
    final scheduledTz = tz.TZDateTime.from(item.scheduledAt, tz.local);
    if (!scheduledTz.isAfter(tz.TZDateTime.now(tz.local))) return;

    try {
      await _plugin.zonedSchedule(
        id: item.id,
        title: item.title,
        body: item.body,
        scheduledDate: scheduledTz,
        notificationDetails: _details(),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );
    } catch (_) {
      // Graceful fallback if exact-alarm permission is revoked.
      await _plugin.zonedSchedule(
        id: item.id,
        title: item.title,
        body: item.body,
        scheduledDate: scheduledTz,
        notificationDetails: _details(),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }

  @override
  Future<void> showNow({
    required int id,
    required String title,
    required String body,
  }) async {
    await initialize();
    await _plugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: _details(),
    );
  }

  @override
  Future<void> cancel(int id) async {
    await initialize();
    await _plugin.cancel(id: id);
  }

  @override
  Future<void> cancelAll() async {
    await initialize();
    await _plugin.cancelAll();
  }
}

class FakeNotificationScheduler implements NotificationScheduler {
  final List<ScheduledNotificationItem> scheduled = [];
  final List<({int id, String title, String body})> shownNow = [];
  final Set<int> cancelledIds = {};

  @override
  Future<void> initialize() async {}

  @override
  Future<void> scheduleExact(ScheduledNotificationItem item) async {
    scheduled.removeWhere((s) => s.id == item.id);
    scheduled.add(item);
  }

  @override
  Future<void> showNow({
    required int id,
    required String title,
    required String body,
  }) async {
    shownNow.add((id: id, title: title, body: body));
  }

  @override
  Future<void> cancel(int id) async {
    cancelledIds.add(id);
    scheduled.removeWhere((s) => s.id == id);
  }

  @override
  Future<void> cancelAll() async {
    scheduled.clear();
  }
}

final notificationSchedulerProvider = Provider<NotificationScheduler>(
  (ref) => LocalNotificationScheduler(),
);
