import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:timezone/data/latest_all.dart' as tz;

import 'app.dart';
import 'core/clock/clock.dart';
import 'core/db/app_database.dart';
import 'features/ingestion/application/housekeeping_worker.dart';
import 'features/notifications/application/notification_coordinator.dart';
import 'features/notifications/data/notification_scheduler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  pdfrxFlutterInitialize();
  tz.initializeTimeZones();

  final db = AppDatabase();
  await db.getOrCreateSettings();

  final scheduler = LocalNotificationScheduler();
  try {
    await scheduler.initialize();
    final notif = NotificationCoordinator(
      db: db,
      scheduler: scheduler,
      clock: const SystemClock(),
    );
    await notif.rescheduleRolling14Days();
    await registerHousekeepingWorker();
  } catch (_) {}

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        notificationSchedulerProvider.overrideWithValue(scheduler),
      ],
      child: const TinyStreakApp(),
    ),
  );
}
