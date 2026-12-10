import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/clock/clock.dart';

class DebugTimeTravelScreen extends ConsumerWidget {
  const DebugTimeTravelScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clock = ref.watch(clockNotifierProvider);
    final notifier = ref.read(clockNotifierProvider.notifier);
    final now = clock.now();

    return Scaffold(
      appBar: AppBar(title: const Text('Debug Time Travel')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    clock.isOverridden ? 'Clock Overridden' : 'Real System Time',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    now.toLocal().toString().substring(0, 19),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              FilledButton.tonal(
                onPressed: () {
                  notifier.setOverride(
                    DateTime(now.year, now.month, now.day, 5, 0),
                  );
                },
                child: const Text('05:00 (Window Open)'),
              ),
              FilledButton.tonal(
                onPressed: () {
                  notifier.setOverride(
                    DateTime(now.year, now.month, now.day, 6, 55),
                  );
                },
                child: const Text('06:55 (Near Close)'),
              ),
              FilledButton.tonal(
                onPressed: () {
                  notifier.setOverride(
                    DateTime(now.year, now.month, now.day, 8, 0),
                  );
                },
                child: const Text('08:00 (After Close)'),
              ),
              FilledButton.tonal(
                onPressed: () => notifier.advanceBy(const Duration(days: 1)),
                child: const Text('+1 Day'),
              ),
              FilledButton.tonal(
                onPressed: () => notifier.advanceBy(const Duration(days: 7)),
                child: const Text('+1 Week'),
              ),
              OutlinedButton(
                onPressed: notifier.reset,
                child: const Text('Reset to Real Time'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
