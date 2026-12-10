import 'package:android_intent_plus/android_intent.dart';
import 'package:material_ui/material_ui.dart';

class BatteryGuidanceSheet extends StatelessWidget {
  const BatteryGuidanceSheet({super.key});

  Future<void> _openBatterySettings() async {
    const intent = AndroidIntent(
      action: 'android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS',
    );
    await intent.launch();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.72,
      minChildSize: 0.45,
      maxChildSize: 0.92,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: ListView(
            controller: scrollController,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Keep Reminders & Audio Reliable',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Some Android phones aggressively kill background audio and scheduled reminders. Set Tiny Streak to Unrestricted battery usage:',
              ),
              const SizedBox(height: 16),
              const _VendorTile(
                vendor: 'Samsung (One UI)',
                steps:
                    'Settings → Apps → Tiny Streak → Battery → Unrestricted. Also remove from "Sleeping apps".',
              ),
              const _VendorTile(
                vendor: 'Xiaomi / Redmi / POCO (MIUI / HyperOS)',
                steps:
                    'Settings → Apps → Tiny Streak → Battery saver → No restrictions, and enable Autostart.',
              ),
              const _VendorTile(
                vendor: 'Oppo / Realme (ColorOS)',
                steps:
                    'Settings → Battery → More battery settings → Optimize battery use → Tiny Streak → Don’t optimize.',
              ),
              const _VendorTile(
                vendor: 'Vivo / iQOO (Funtouch)',
                steps:
                    'Settings → Battery → Background power consumption management → Tiny Streak → High background power usage.',
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _openBatterySettings,
                icon: const Icon(Icons.battery_saver_rounded),
                label: const Text('Open Android Battery Settings'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _VendorTile extends StatelessWidget {
  const _VendorTile({required this.vendor, required this.steps});
  final String vendor;
  final String steps;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              vendor,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 4),
            Text(steps, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
