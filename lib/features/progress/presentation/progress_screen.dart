import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/clock/clock.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/date_key.dart';
import '../../streak/models/streak_models.dart';
import '../../today/application/today_providers.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashAsync = ref.watch(todayDashboardProvider);
    final db = ref.watch(appDatabaseProvider);
    final now = ref.watch(clockNotifierProvider).now();

    return Scaffold(
      appBar: AppBar(title: const Text('Progress & Library')),
      body: dashAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (data) {
          final eval = data.evaluation;
          if (data.program == null || eval == null) {
            return const Center(
              child: Text('Create or start a program to track your progress.'),
            );
          }

          final entries = eval.entriesByDate;
          final pastEntries = entries.values
              .where((e) =>
                  e.kind == DayKind.lesson &&
                  e.chunkIndex != null &&
                  e.chunkIndex! < data.chunks.length &&
                  (e.status == DayStatus.done || e.status == DayStatus.missed))
              .toList()
            ..sort((a, b) => b.date.compareTo(a.date));

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: 'Current Streak',
                      value: '${eval.currentStreak}',
                      icon: Icons.local_fire_department_rounded,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      label: 'Longest Streak',
                      value: '${eval.longestStreak}',
                      icon: Icons.emoji_events_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _MonthCalendarCard(now: now, entries: entries),
              const SizedBox(height: 20),
              Text(
                'Lesson Library',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              if (pastEntries.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'Completed and missed lessons will appear here for anytime listening, PDF reading, and note-taking.',
                    ),
                  ),
                )
              else
                for (final entry in pastEntries)
                  _LibraryLessonTile(
                    db: db,
                    programId: data.program!.id,
                    entry: entry,
                    chunk: data.chunks[entry.chunkIndex!],
                  ),
            ],
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: cs.primary, size: 32),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                Text(label, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthCalendarCard extends StatelessWidget {
  const _MonthCalendarCard({required this.now, required this.entries});

  final DateTime now;
  final Map<DateKey, DayScheduleEntry> entries;

  @override
  Widget build(BuildContext context) {
    final firstOfMonth = DateTime(now.year, now.month, 1);
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    final leadingEmpty = firstOfMonth.weekday - 1;
    final cs = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${now.year}-${now.month.toString().padLeft(2, '0')}',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
              ),
              itemCount: leadingEmpty + daysInMonth,
              itemBuilder: (context, idx) {
                if (idx < leadingEmpty) return const SizedBox.shrink();
                final day = idx - leadingEmpty + 1;
                final key = DateKey(now.year, now.month, day);
                final entry = entries[key];
                final color = switch (entry?.status) {
                  DayStatus.done => const Color(0xFF34D399),
                  DayStatus.missed => cs.error.withValues(alpha: 0.7),
                  DayStatus.todayOpen ||
                  DayStatus.todayListened ||
                  DayStatus.todayLocked =>
                    cs.primary,
                  DayStatus.holiday => cs.surfaceContainerHigh,
                  _ => cs.surfaceContainerLow,
                };
                return Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$day',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _LibraryLessonTile extends StatelessWidget {
  const _LibraryLessonTile({
    required this.db,
    required this.programId,
    required this.entry,
    required this.chunk,
  });

  final AppDatabase db;
  final int programId;
  final DayScheduleEntry entry;
  final Chunk chunk;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<(int pdfCount, bool hasNote)>(
      future: () async {
        final pdfs = await (db.select(db.chunkDocumentLinks)
              ..where((t) => t.chunkId.equals(chunk.id)))
            .get();
        final note = await (db.select(db.lessonNotes)
              ..where((t) => t.chunkId.equals(chunk.id)))
            .getSingleOrNull();
        return (pdfs.length, note != null);
      }(),
      builder: (context, snap) {
        final pdfCount = snap.data?.$1 ?? 0;
        final hasNote = snap.data?.$2 ?? false;
        final isDone = entry.status == DayStatus.done;

        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: Icon(
              isDone ? Icons.check_circle_rounded : Icons.history_rounded,
              color: isDone ? const Color(0xFF34D399) : null,
            ),
            title: Text(chunk.title),
            subtitle: Text(
              '${entry.date.toYmd()} · ${isDone ? "Done" : "Missed (no credit)"}',
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (pdfCount > 0) const Icon(Icons.picture_as_pdf, size: 18),
                if (hasNote) ...[
                  const SizedBox(width: 6),
                  const Icon(Icons.edit_note, size: 20),
                ],
                const Icon(Icons.chevron_right),
              ],
            ),
            onTap: () => context.push(
              '/player/${chunk.id}',
              extra: {
                'programId': programId,
                'dateYmd': entry.date.toYmd(),
                'isLibrary': true,
              },
            ),
          ),
        );
      },
    );
  }
}
