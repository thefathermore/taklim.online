import '../../../core/utils/date_key.dart';

class StreakGraceResult {
  const StreakGraceResult({
    required this.forgiven,
    this.tokensConsumed = 0,
  });

  final bool forgiven;
  final int tokensConsumed;
}

/// Extensible policy for streak freeze/grace behavior.
abstract class StreakPolicy {
  const StreakPolicy();

  StreakGraceResult evaluateMiss({
    required DateKey date,
    required int availableFreezeTokens,
  });
}

/// Default v1 policy: no freezes or grace tokens are used.
class NoFreezePolicy extends StreakPolicy {
  const NoFreezePolicy();

  @override
  StreakGraceResult evaluateMiss({
    required DateKey date,
    required int availableFreezeTokens,
  }) {
    return const StreakGraceResult(forgiven: false, tokensConsumed: 0);
  }
}
