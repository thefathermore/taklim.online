import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart' hide Column;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/clock/clock.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/date_key.dart';
import '../../demo/demo_seed_service.dart';
import '../../ingestion/application/weekly_quiz_generator.dart';
import '../../notifications/application/notification_coordinator.dart';

class ShuffledQuizQuestion {
  ShuffledQuizQuestion({
    required this.questionText,
    required this.shuffledOptions,
    required this.correctShuffledIndex,
    required this.explanation,
  });

  final String questionText;
  final List<String> shuffledOptions;
  final int correctShuffledIndex;
  final String explanation;
}

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({
    super.key,
    required this.programId,
    required this.dateYmd,
    required this.isWeekly,
    this.chunkId,
    this.coveredChunkIndices = const [],
  });

  final int programId;
  final String dateYmd;
  final bool isWeekly;
  final int? chunkId;
  final List<int> coveredChunkIndices;

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  List<ShuffledQuizQuestion> _questions = const [];
  bool _loading = true;
  String? _error;
  int? _weeklyQuizId;

  int _currentIndex = 0;
  int? _selectedIndex;
  int _correctCount = 0;
  final List<int> _chosenAnswers = [];
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    try {
      final db = ref.read(appDatabaseProvider);
      List<Question> rawQuestions = [];

      if (widget.isWeekly) {
        final program = await (db.select(db.programs)
              ..where((t) => t.id.equals(widget.programId)))
            .getSingleOrNull();
        final gen = (program?.isDemo ?? false)
            ? WeeklyQuizGenerator(
                db: db,
                aiProvider: DemoFakeAiProvider(),
                clock: ref.read(clockNotifierProvider),
              )
            : ref.read(weeklyQuizGeneratorProvider);
        final wq = await gen.ensureWeeklyQuiz(
          programId: widget.programId,
          quizDate: DateKey.fromYmd(widget.dateYmd),
          coveredChunkIndices: widget.coveredChunkIndices,
        );
        if (wq != null) {
          _weeklyQuizId = wq.id;
          rawQuestions = await (db.select(db.questions)
                ..where((t) => t.weeklyQuizId.equals(wq.id))
                ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
              .get();
        }
      } else if (widget.chunkId != null) {
        rawQuestions = await (db.select(db.questions)
              ..where((t) => t.chunkId.equals(widget.chunkId!))
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();
      }

      final rng = Random(widget.dateYmd.hashCode ^ (widget.chunkId ?? 0));
      final shuffled = rawQuestions.map((q) {
        final opts = (jsonDecode(q.optionsJson) as List<dynamic>)
            .map((e) => e.toString())
            .toList();
        final indexed = List.generate(opts.length, (i) => i);
        indexed.shuffle(rng);
        final newOpts = [for (final i in indexed) opts[i]];
        final newCorrect = indexed.indexOf(q.correctIndex);
        return ShuffledQuizQuestion(
          questionText: q.questionText,
          shuffledOptions: newOpts,
          correctShuffledIndex: newCorrect < 0 ? 0 : newCorrect,
          explanation: q.explanation,
        );
      }).toList();

      if (mounted) {
        setState(() {
          _questions = shuffled;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Could not load quiz: $e';
          _loading = false;
        });
      }
    }
  }

  void _selectOption(int index) {
    if (_selectedIndex != null) return; // Immutable once answered.
    HapticFeedback.lightImpact();
    final q = _questions[_currentIndex];
    final isCorrect = index == q.correctShuffledIndex;
    setState(() {
      _selectedIndex = index;
      _chosenAnswers.add(index);
      if (isCorrect) _correctCount++;
    });
  }

  Future<void> _nextOrFinish() async {
    if (_currentIndex + 1 < _questions.length) {
      setState(() {
        _currentIndex++;
        _selectedIndex = null;
      });
      return;
    }

    final db = ref.read(appDatabaseProvider);
    final now = ref.read(clockNotifierProvider).now();
    final existing = await (db.select(db.dayRecords)
          ..where(
            (t) =>
                t.programId.equals(widget.programId) &
                t.dateYmd.equals(widget.dateYmd),
          )
          ..limit(1))
        .getSingleOrNull();

    if (existing == null) {
      await db.into(db.dayRecords).insert(
            DayRecordsCompanion.insert(
              programId: widget.programId,
              dateYmd: widget.dateYmd,
              assignedChunkId: Value(widget.chunkId),
              weeklyQuizId: Value(_weeklyQuizId),
              quizAnsweredAt: Value(now),
              answersJson: Value(jsonEncode(_chosenAnswers)),
              score: Value(_correctCount),
              totalQuestions: Value(_questions.length),
            ),
          );
    } else {
      await (db.update(db.dayRecords)..where((t) => t.id.equals(existing.id)))
          .write(
        DayRecordsCompanion(
          weeklyQuizId: Value(_weeklyQuizId ?? existing.weeklyQuizId),
          quizAnsweredAt: Value(now),
          answersJson: Value(jsonEncode(_chosenAnswers)),
          score: Value(_correctCount),
          totalQuestions: Value(_questions.length),
        ),
      );
    }

    HapticFeedback.mediumImpact();
    try {
      final notif = ref.read(notificationCoordinatorProvider);
      await notif.cancelTodayReminder(DateKey.fromYmd(widget.dateYmd));
      await notif.rescheduleRolling14Days();
    } catch (_) {}

    if (mounted) {
      setState(() => _finished = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isWeekly ? 'Weekly Quiz' : 'Daily Quiz'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(_error!),
                  ),
                )
              : _questions.isEmpty
                  ? const Center(child: Text('No questions available.'))
                  : _finished
                      ? _buildSummary(context)
                      : _buildQuestionView(context),
    );
  }

  Widget _buildQuestionView(BuildContext context) {
    final q = _questions[_currentIndex];
    final cs = Theme.of(context).colorScheme;
    final answered = _selectedIndex != null;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Question ${_currentIndex + 1} of ${_questions.length}',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: cs.primary,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            q.questionText,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.separated(
              itemCount: q.shuffledOptions.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, idx) {
                final isSelected = _selectedIndex == idx;
                final isCorrect = idx == q.correctShuffledIndex;
                Color? tileColor;
                if (answered) {
                  if (isCorrect) {
                    tileColor = const Color(0xFF34D399).withValues(alpha: 0.2);
                  } else if (isSelected) {
                    tileColor = cs.error.withValues(alpha: 0.2);
                  }
                }
                return Card(
                  color: tileColor,
                  child: ListTile(
                    minTileHeight: 56,
                    title: Text(q.shuffledOptions[idx]),
                    trailing: answered
                        ? (isCorrect
                            ? const Icon(Icons.check_circle,
                                color: Color(0xFF34D399))
                            : (isSelected
                                ? Icon(Icons.cancel, color: cs.error)
                                : null))
                        : null,
                    onTap: answered ? null : () => _selectOption(idx),
                  ),
                );
              },
            ),
          ),
          if (answered) ...[
            Card(
              color: cs.surfaceContainerLow,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(q.explanation),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _nextOrFinish,
              child: Text(
                _currentIndex + 1 < _questions.length ? 'Next' : 'Finish Quiz',
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSummary(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(Icons.local_fire_department_rounded, size: 72, color: cs.primary),
          const SizedBox(height: 16),
          Text(
            'Streak Protected!',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'You scored $_correctCount / ${_questions.length}. Every day you show up compounds.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: () => context.go('/today'),
            child: const Text('Back to Today'),
          ),
        ],
      ),
    );
  }
}
