import 'package:drift/drift.dart' hide Column;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/constants.dart';
import '../../../core/db/app_database.dart';
import 'battery_guidance_sheet.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _step = 0;

  TimeOfDay _windowStart = const TimeOfDay(hour: 4, minute: 30);
  TimeOfDay _windowEnd = const TimeOfDay(hour: 7, minute: 0);
  int _quizWeekday = AppConstants.defaultQuizWeekday;
  int _holidayWeekday = AppConstants.defaultHolidayWeekday;

  static const _weekdays = [
    (1, 'Mon'),
    (2, 'Tue'),
    (3, 'Wed'),
    (4, 'Thu'),
    (5, 'Fri'),
    (6, 'Sat'),
    (7, 'Sun'),
  ];

  int _toMinutes(TimeOfDay t) => t.hour * 60 + t.minute;

  bool get _windowValid =>
      _toMinutes(_windowEnd) - _toMinutes(_windowStart) >=
          AppConstants.minWindowDurationMin &&
      _quizWeekday != _holidayWeekday;

  Future<void> _requestPermissions() async {
    await Permission.notification.request();
    await Permission.scheduleExactAlarm.request();
  }

  Future<void> _finishOnboarding() async {
    final db = ref.read(appDatabaseProvider);
    await db.updateSettings(
      const AppSettingsCompanion(onboardingCompleted: Value(true)),
    );
    if (!mounted) return;
    context.go('/programs', extra: {
      'openCreate': true,
      'windowStartMin': _toMinutes(_windowStart),
      'windowEndMin': _toMinutes(_windowEnd),
      'holidayWeekday': _holidayWeekday,
      'quizWeekday': _quizWeekday,
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('${AppConstants.appName} (${_step + 1}/3)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: switch (_step) {
          0 => _buildStepIntro(cs),
          1 => _buildStepSchedule(cs),
          _ => _buildStepPermissions(cs),
        },
      ),
    );
  }

  Widget _buildStepIntro(ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Icon(Icons.local_fire_department_rounded, size: 80, color: cs.primary),
        const SizedBox(height: 24),
        Text(
          '15 minutes a day.\nTwo questions.\nA lifetime streak.',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 16),
        Text(
          'Turn any YouTube playlist into calm daily lessons with an optional PDF companion and notes.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: cs.onSurfaceVariant,
              ),
        ),
        const Spacer(),
        FilledButton(
          onPressed: () => setState(() => _step = 1),
          child: const Text('Choose Your Daily Window'),
        ),
      ],
    );
  }

  Widget _buildStepSchedule(ColorScheme cs) {
    return ListView(
      children: [
        Text(
          'Your Daily Ritual',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          'Lessons unlock at window start and lock at window end.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: cs.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 20),
        ListTile(
          title: const Text('Window Start'),
          trailing: Text(_windowStart.format(context)),
          onTap: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: _windowStart,
            );
            if (picked != null) setState(() => _windowStart = picked);
          },
        ),
        ListTile(
          title: const Text('Window End'),
          trailing: Text(_windowEnd.format(context)),
          onTap: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: _windowEnd,
            );
            if (picked != null) setState(() => _windowEnd = picked);
          },
        ),
        const SizedBox(height: 16),
        Text('Weekly Quiz Day', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final (day, label) in _weekdays)
              ChoiceChip(
                label: Text(label),
                selected: _quizWeekday == day,
                onSelected: (_) => setState(() => _quizWeekday = day),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text('Weekly Rest / Holiday Day',
            style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final (day, label) in _weekdays)
              ChoiceChip(
                label: Text(label),
                selected: _holidayWeekday == day,
                onSelected: (_) => setState(() => _holidayWeekday = day),
              ),
          ],
        ),
        if (!_windowValid) ...[
          const SizedBox(height: 12),
          Text(
            'Window must be at least 30 min (start < end), and quiz & holiday days must differ.',
            style: TextStyle(color: cs.error),
          ),
        ],
        const SizedBox(height: 28),
        FilledButton(
          onPressed: _windowValid ? () => setState(() => _step = 2) : null,
          child: const Text('Continue'),
        ),
      ],
    );
  }

  Widget _buildStepPermissions(ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Protect Your Streak',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Allow notifications and exact alarms so we can gently remind you before your daily window closes.',
        ),
        const SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: _requestPermissions,
          icon: const Icon(Icons.notifications_active_outlined),
          label: const Text('Grant Notification & Alarm Permissions'),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () {
            showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => const BatteryGuidanceSheet(),
            );
          },
          icon: const Icon(Icons.battery_saver_rounded),
          label: const Text('Battery Optimization Guide (Xiaomi/Samsung/Oppo)'),
        ),
        const Spacer(),
        FilledButton(
          onPressed: _finishOnboarding,
          child: const Text('Create First Program'),
        ),
      ],
    );
  }
}
