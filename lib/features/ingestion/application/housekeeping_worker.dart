import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';

import '../../../core/clock/clock.dart';
import '../../../core/db/app_database.dart';
import '../../../core/security/secure_key_store.dart';
import '../../notifications/application/notification_coordinator.dart';
import '../../notifications/data/notification_scheduler.dart';
import '../../programs/data/youtube_metadata_source.dart';
import '../data/ai_provider.dart';
import 'ingestion_queue_service.dart';

const String kHousekeepingTaskName = 'tiny_streak_housekeeping';

@pragma('vm:entry-point')
void housekeepingCallbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();
    final db = AppDatabase();
    try {
      final settings = await db.getOrCreateSettings();
      final activeId = settings.activeProgramId;
      if (activeId != null) {
        final queue = IngestionQueueService(
          db: db,
          aiProvider: GeminiRestAiProvider(keyStore: FlutterSecureKeyStore()),
          metadataSource: YoutubeExplodeMetadataSource(),
          clock: const SystemClock(),
        );
        await queue.processLookahead(activeId);
        final notif = NotificationCoordinator(
          db: db,
          scheduler: LocalNotificationScheduler(),
          clock: const SystemClock(),
        );
        await notif.rescheduleRolling14Days();
      }
      return true;
    } catch (_) {
      return false;
    } finally {
      await db.close();
    }
  });
}

Future<void> registerHousekeepingWorker() async {
  await Workmanager().initialize(housekeepingCallbackDispatcher);
  await Workmanager().registerPeriodicTask(
    kHousekeepingTaskName,
    kHousekeepingTaskName,
    frequency: const Duration(hours: 6),
    constraints: Constraints(networkType: NetworkType.connected),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
  );
}
