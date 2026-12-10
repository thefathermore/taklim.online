import 'package:drift/drift.dart' hide Column;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/security/secure_key_store.dart';
import '../../demo/demo_seed_service.dart';
import '../../ingestion/data/ai_provider.dart';
import '../../onboarding/presentation/battery_guidance_sheet.dart';
import '../../programs/application/program_service.dart';
import '../../today/application/today_providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _keyController = TextEditingController();
  bool _testingKey = false;
  String? _keyStatus;

  @override
  void initState() {
    super.initState();
    _loadKey();
  }

  Future<void> _loadKey() async {
    final key = await ref.read(secureKeyStoreProvider).readGeminiApiKey();
    if (key != null && mounted) {
      _keyController.text = key;
    }
  }

  @override
  void dispose() {
    _keyController.dispose();
    super.dispose();
  }

  String _fmtMin(int mins) {
    final h = (mins ~/ 60).toString().padLeft(2, '0');
    final m = (mins % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider);
    final dash = ref.watch(todayDashboardProvider).asData?.value;
    final cfg = dash?.latestConfig;
    final program = dash?.program;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (program != null && cfg != null) ...[
            Text('Daily Schedule (applies from tomorrow)',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Daily Window'),
                    subtitle: Text(
                      '${_fmtMin(cfg.windowStartMin)} – ${_fmtMin(cfg.windowEndMin)}',
                    ),
                    trailing: const Icon(Icons.edit_outlined),
                    onTap: () => _editScheduleDialog(context, program.id, cfg),
                  ),
                  ListTile(
                    title: const Text('Reminder Lead Time'),
                    subtitle: Text('${cfg.reminderLeadMin} minutes before end'),
                    onTap: () => _editScheduleDialog(context, program.id, cfg),
                  ),
                  ListTile(
                    title: const Text('Weekly Quiz / Rest Day'),
                    subtitle: Text(
                      'Quiz: ${_weekdayName(cfg.quizWeekday)} · Rest: ${_weekdayName(cfg.holidayWeekday)}',
                    ),
                    onTap: () => _editScheduleDialog(context, program.id, cfg),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
          Text('Gemini API Key', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _keyController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Gemini API Key',
                      hintText: 'AIza...',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.tonal(
                          onPressed: _testingKey
                              ? null
                              : () async {
                                  final k = _keyController.text.trim();
                                  await ref
                                      .read(secureKeyStoreProvider)
                                      .writeGeminiApiKey(k);
                                  setState(() {
                                    _testingKey = true;
                                    _keyStatus = 'Testing...';
                                  });
                                  try {
                                    final ok = await ref
                                        .read(aiProviderProvider)
                                        .testApiKey(k);
                                    if (mounted) {
                                      setState(() {
                                        _keyStatus = ok
                                            ? 'Key verified & saved!'
                                            : 'Key rejected by Gemini.';
                                      });
                                    }
                                  } catch (e) {
                                    if (mounted) {
                                      setState(() => _keyStatus = 'Error: $e');
                                    }
                                  } finally {
                                    if (mounted) {
                                      setState(() => _testingKey = false);
                                    }
                                  }
                                },
                          child: const Text('Save & Test Key'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () => launchUrl(
                          Uri.parse(AppConstants.geminiApiKeyHelpUrl),
                          mode: LaunchMode.externalApplication,
                        ),
                        child: const Text('Get Free Key'),
                      ),
                    ],
                  ),
                  if (_keyStatus != null) ...[
                    const SizedBox(height: 8),
                    Text(_keyStatus!,
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Appearance & Reliability',
              style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          StreamBuilder<AppSetting?>(
            stream: db.watchSettings(),
            builder: (context, snap) {
              final mode = snap.data?.themeMode ?? 'system';
              return Card(
                child: Column(
                  children: [
                    ListTile(
                      title: const Text('Theme'),
                      trailing: DropdownButton<String>(
                        value: mode,
                        underline: const SizedBox.shrink(),
                        items: const [
                          DropdownMenuItem(
                              value: 'system', child: Text('System')),
                          DropdownMenuItem(value: 'dark', child: Text('Dark')),
                          DropdownMenuItem(
                              value: 'light', child: Text('Light')),
                        ],
                        onChanged: (v) {
                          if (v != null) {
                            db.updateSettings(
                              AppSettingsCompanion(themeMode: Value(v)),
                            );
                          }
                        },
                      ),
                    ),
                    ListTile(
                      leading: const Icon(Icons.battery_saver_rounded),
                      title: const Text('Battery Optimization Guide'),
                      subtitle:
                          const Text('Xiaomi, Oppo, Vivo, Samsung tips'),
                      onTap: () {
                        showModalBottomSheet<void>(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) => const BatteryGuidanceSheet(),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          Text('Demo & Debug', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.science_outlined),
                  title: const Text('Start Offline Demo Program'),
                  subtitle: const Text(
                    'Try the full ritual (audio, PDF, notes, quiz) without a Gemini key',
                  ),
                  onTap: () async {
                    await ref.read(demoSeedServiceProvider).startDemoProgram();
                    if (context.mounted) context.go('/today');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.schedule_rounded),
                  title: const Text('Debug Time Travel'),
                  subtitle: const Text('Override clock to simulate days & weeks'),
                  onTap: () => context.push('/settings/time-travel'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _weekdayName(int wd) => const {
        1: 'Monday',
        2: 'Tuesday',
        3: 'Wednesday',
        4: 'Thursday',
        5: 'Friday',
        6: 'Saturday',
        7: 'Sunday',
      }[wd]!;

  Future<void> _editScheduleDialog(
    BuildContext context,
    int programId,
    ProgramConfigVersion cfg,
  ) async {
    var start = TimeOfDay(
      hour: cfg.windowStartMin ~/ 60,
      minute: cfg.windowStartMin % 60,
    );
    var end = TimeOfDay(
      hour: cfg.windowEndMin ~/ 60,
      minute: cfg.windowEndMin % 60,
    );
    var lead = cfg.reminderLeadMin;
    var holiday = cfg.holidayWeekday;
    var quiz = cfg.quizWeekday;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlg) => AlertDialog(
          title: const Text('Edit Schedule (From Tomorrow)'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: const Text('Start'),
                  trailing: Text(start.format(ctx)),
                  onTap: () async {
                    final p =
                        await showTimePicker(context: ctx, initialTime: start);
                    if (p != null) setDlg(() => start = p);
                  },
                ),
                ListTile(
                  title: const Text('End'),
                  trailing: Text(end.format(ctx)),
                  onTap: () async {
                    final p =
                        await showTimePicker(context: ctx, initialTime: end);
                    if (p != null) setDlg(() => end = p);
                  },
                ),
                DropdownButtonFormField<int>(
                  initialValue: lead,
                  decoration: const InputDecoration(labelText: 'Reminder lead'),
                  items: const [
                    DropdownMenuItem(value: 15, child: Text('15 min')),
                    DropdownMenuItem(value: 30, child: Text('30 min')),
                    DropdownMenuItem(value: 45, child: Text('45 min')),
                    DropdownMenuItem(value: 60, child: Text('60 min')),
                  ],
                  onChanged: (v) {
                    if (v != null) setDlg(() => lead = v);
                  },
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<int>(
                  initialValue: quiz,
                  decoration: const InputDecoration(labelText: 'Quiz day'),
                  items: [
                    for (var d = 1; d <= 7; d++)
                      DropdownMenuItem(value: d, child: Text(_weekdayName(d))),
                  ],
                  onChanged: (v) {
                    if (v != null) setDlg(() => quiz = v);
                  },
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<int>(
                  initialValue: holiday,
                  decoration: const InputDecoration(labelText: 'Holiday day'),
                  items: [
                    for (var d = 1; d <= 7; d++)
                      DropdownMenuItem(value: d, child: Text(_weekdayName(d))),
                  ],
                  onChanged: (v) {
                    if (v != null) setDlg(() => holiday = v);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final sMin = start.hour * 60 + start.minute;
                final eMin = end.hour * 60 + end.minute;
                if (eMin - sMin < AppConstants.minWindowDurationMin ||
                    holiday == quiz) {
                  return;
                }
                await ref.read(programServiceProvider).updateScheduleTomorrow(
                      programId: programId,
                      windowStartMin: sMin,
                      windowEndMin: eMin,
                      reminderLeadMin: lead,
                      holidayWeekday: holiday,
                      quizWeekday: quiz,
                    );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
