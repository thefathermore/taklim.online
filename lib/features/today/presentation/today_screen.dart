import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/clock/clock.dart';
import '../../../core/constants.dart';
import '../../../core/utils/date_key.dart';
import '../../programs/presentation/manual_transcript_sheet.dart';
import '../../streak/models/streak_models.dart';
import '../application/today_providers.dart';
import 'streak_flame_widget.dart';

class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen> {
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    _countdownTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  String _formatMinutes(int minSinceMidnight) {
    final h = (minSinceMidnight ~/ 60).toString().padLeft(2, '0');
    final m = (minSinceMidnight % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }

  String _formatCountdown(DateTime now, DateTime windowEnd) {
    final diff = windowEnd.difference(now);
    if (diff.isNegative) return 'Window closed';
    final hours = diff.inHours;
    final mins = diff.inMinutes % 60;
    if (hours > 0) return '${hours}h ${mins}m left in window';
    return '${mins}m left in window';
  }

  @override
  Widget build(BuildContext context) {
    final dashboardAsync = ref.watch(todayDashboardProvider);
    final clock = ref.watch(clockNotifierProvider);
    final now = clock.now();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          if (clock.isOverridden)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: ActionChip(
                avatar: const Icon(Icons.schedule, size: 16),
                label: const Text('Time Travel'),
                onPressed: () => context.push('/settings/time-travel'),
              ),
            ),
        ],
      ),
      body: dashboardAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Could not load today: $err'),
          ),
        ),
        data: (data) => _buildBody(context, data, now),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    TodayDashboardState data,
    DateTime now,
  ) {
    final program = data.program;
    if (program == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const StreakFlameWidget(streak: 0, isLit: false),
              const SizedBox(height: 24),
              Text(
                'Start your first learning program',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Paste any YouTube playlist or video links for a calm ≤15 minute daily habit.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => context.go('/programs'),
                icon: const Icon(Icons.add_rounded),
                label: const Text('Create Program'),
              ),
            ],
          ),
        ),
      );
    }

    final eval = data.evaluation;
    final todayEntry = eval?.todayEntry;
    final streak = eval?.currentStreak ?? 0;
    final isLit = streak > 0 || todayEntry?.status == DayStatus.done;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(child: StreakFlameWidget(streak: streak, isLit: isLit)),
          const SizedBox(height: 12),
          Center(
            child: Text(
              program.name,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
          if (program.isDemo) ...[
            const SizedBox(height: 6),
            const Center(
              child: Chip(
                label: Text('Demo Mode (Offline Sample)'),
                visualDensity: VisualDensity.compact,
              ),
            ),
          ],
          const SizedBox(height: 20),
          _buildTodayCard(context, data, now),
          if (data.isAiResting) ...[
            const SizedBox(height: 16),
            Card(
              color: Theme.of(context).colorScheme.surfaceContainerLow,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.bedtime_outlined),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "AI is resting, we'll continue tomorrow. Your prepared lessons are ready to play.",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTodayCard(
    BuildContext context,
    TodayDashboardState data,
    DateTime now,
  ) {
    final eval = data.evaluation;
    final entry = eval?.todayEntry;
    final cs = Theme.of(context).colorScheme;

    // 1. Program Completed
    if (eval != null && eval.isProgramCompleted) {
      return _StateCard(
        icon: Icons.emoji_events_rounded,
        iconColor: cs.primary,
        title: 'Program Completed!',
        subtitle:
            'You finished every lesson in this program while keeping a ${eval.currentStreak}-day streak.',
        primaryLabel: 'Add Videos or Switch Program',
        onPrimary: () => context.go('/programs'),
      );
    }

    // 2. Needs manual transcript
    if (data.chunks.isEmpty && data.needsManualTranscriptSourceId != null) {
      return _StateCard(
        icon: Icons.subtitles_outlined,
        iconColor: cs.primary,
        title: 'Transcript needed',
        subtitle:
            'This video is private or has no captions. Paste its transcript or skip to continue.',
        primaryLabel: 'Paste Transcript',
        onPrimary: () => showManualTranscriptSheet(
          context,
          sourceId: data.needsManualTranscriptSourceId!,
        ),
      );
    }

    // 3. Preparing first lesson
    if (data.chunks.isEmpty ||
        (entry == null && data.sources.any((s) => s.status == 'pending'))) {
      return const _StateCard(
        icon: Icons.hourglass_top_rounded,
        title: 'Preparing your first lesson...',
        subtitle:
            'Splitting into ≤15 minute chapters and crafting your 2-question quiz.',
      );
    }

    // 4. Starts tomorrow (created after today's windowEnd)
    if (entry == null) {
      final cfg = data.latestConfig;
      final opens =
          cfg != null ? _formatMinutes(cfg.windowStartMin) : '04:30';
      return _StateCard(
        icon: Icons.wb_twilight_rounded,
        title: 'Begins tomorrow at $opens',
        subtitle:
            "Today's window has already closed. Your first lesson unlocks tomorrow morning.",
      );
    }

    final windowStart =
        entry.date.toLocalDateTime(entry.config.windowStartMin);
    final windowEnd = entry.date.toLocalDateTime(entry.config.windowEndMin);
    final todayYmd = DateKey.fromDateTime(now).toYmd();

    // 5. Holiday
    if (entry.kind == DayKind.holiday) {
      return const _StateCard(
        icon: Icons.spa_rounded,
        title: 'Rest day',
        subtitle:
            'No lesson or quiz today. Your streak is safe — enjoy the quiet.',
      );
    }

    // 6. Paused
    if (entry.kind == DayKind.paused) {
      return _StateCard(
        icon: Icons.pause_circle_outline_rounded,
        title: 'Program paused',
        subtitle: 'Your streak is safely frozen until you resume.',
        primaryLabel: 'Manage Programs',
        onPrimary: () => context.go('/programs'),
      );
    }

    // 7. Done
    if (entry.status == DayStatus.done) {
      return _StateCard(
        icon: Icons.check_circle_rounded,
        iconColor: const Color(0xFF34D399),
        title: 'Done for today',
        subtitle:
            'Warm work. Rest well — your next session opens tomorrow at ${_formatMinutes(entry.config.windowStartMin)}.',
      );
    }

    // 8. Missed
    if (entry.status == DayStatus.missed) {
      return _StateCard(
        icon: Icons.nights_stay_outlined,
        title: 'Window closed for today',
        subtitle:
            'No worries — the streak resets gently, and today’s lesson is saved in your Library anytime.',
        primaryLabel: 'Open Library',
        onPrimary: () => context.go('/progress'),
      );
    }

    // 9. Locked (before windowStart)
    if (entry.status == DayStatus.todayLocked) {
      return _StateCard(
        icon: Icons.lock_clock_outlined,
        title: 'Opens at ${_formatMinutes(entry.config.windowStartMin)}',
        subtitle:
            'Your daily window is ${_formatMinutes(entry.config.windowStartMin)} – ${_formatMinutes(entry.config.windowEndMin)}.',
      );
    }

    // 10. Weekly Quiz
    if (entry.kind == DayKind.weeklyQuiz) {
      return _StateCard(
        icon: Icons.quiz_rounded,
        iconColor: cs.primary,
        title: 'Weekly Synthesis Quiz',
        subtitle:
            'Connect ideas across this week’s ${entry.weeklyQuizChunkIndices.length} lessons.',
        countdown: _formatCountdown(now, windowEnd),
        primaryLabel: 'Start Weekly Quiz',
        onPrimary: () => context.push(
          '/quiz',
          extra: {
            'programId': data.program!.id,
            'dateYmd': todayYmd,
            'isWeekly': true,
            'coveredChunkIndices': entry.weeklyQuizChunkIndices,
          },
        ),
      );
    }

    // 11. Lesson Listened -> Quiz ready
    final chunk = data.todayChunk;
    if (chunk == null) {
      return const _StateCard(
        icon: Icons.hourglass_top_rounded,
        title: 'Preparing today’s lesson...',
        subtitle: 'Just a moment while we prepare the next chapter.',
      );
    }

    if (entry.status == DayStatus.todayListened) {
      return _StateCard(
        icon: Icons.fact_check_rounded,
        iconColor: cs.primary,
        title: 'Listened — quiz ready',
        subtitle: chunk.title,
        countdown: _formatCountdown(now, windowEnd),
        primaryLabel: 'Answer 2 Questions',
        onPrimary: () => context.push(
          '/quiz',
          extra: {
            'programId': data.program!.id,
            'dateYmd': todayYmd,
            'isWeekly': false,
            'chunkId': chunk.id,
          },
        ),
      );
    }

    // 12. Ready (window open)
    final mins = ((chunk.endSec - chunk.startSec) / 60).ceil().clamp(1, 15);
    assert(now.isAfter(windowStart) || now.isAtSameMomentAs(windowStart));
    return _StateCard(
      icon: Icons.play_circle_filled_rounded,
      iconColor: cs.primary,
      title: chunk.title,
      subtitle: 'Lesson #${entry.lessonNumber ?? 1} · $mins min · 2-question quiz after',
      countdown: _formatCountdown(now, windowEnd),
      primaryLabel: 'Start Listening',
      onPrimary: () => context.push(
        '/player/${chunk.id}',
        extra: {
          'programId': data.program!.id,
          'dateYmd': todayYmd,
          'isLibrary': false,
        },
      ),
    );
  }
}

class _StateCard extends StatelessWidget {
  const _StateCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor,
    this.countdown,
    this.primaryLabel,
    this.onPrimary,
  });

  final IconData icon;
  final Color? iconColor;
  final String title;
  final String subtitle;
  final String? countdown;
  final String? primaryLabel;
  final VoidCallback? onPrimary;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, size: 32, color: iconColor ?? cs.onSurface),
                const SizedBox(width: 12),
                if (countdown != null)
                  Chip(
                    label: Text(countdown!),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
            ),
            if (primaryLabel != null && onPrimary != null) ...[
              const SizedBox(height: 20),
              FilledButton(
                onPressed: onPrimary,
                child: Text(primaryLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
