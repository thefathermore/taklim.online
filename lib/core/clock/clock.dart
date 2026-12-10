import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Injectable clock interface so StreakEngine, notifications, and UI can be
/// deterministically tested and overridden via Debug Time Travel.
abstract class Clock {
  DateTime now();
}

class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now();
}

class OverridableClock implements Clock {
  OverridableClock({DateTime? initialNow}) : _overrideNow = initialNow;

  DateTime? _overrideNow;

  DateTime? get overrideNow => _overrideNow;
  bool get isOverridden => _overrideNow != null;

  void setOverride(DateTime? value) {
    _overrideNow = value;
  }

  void advanceBy(Duration delta) {
    _overrideNow = now().add(delta);
  }

  @override
  DateTime now() => _overrideNow ?? DateTime.now();
}

/// Global clock notifier so Debug Time Travel updates trigger reactive rebuilds.
class ClockNotifier extends Notifier<OverridableClock> {
  @override
  OverridableClock build() => OverridableClock();

  DateTime now() => state.now();

  void setOverride(DateTime? dt) {
    state = OverridableClock(initialNow: dt);
  }

  void advanceBy(Duration delta) {
    state = OverridableClock(initialNow: state.now().add(delta));
  }

  void reset() {
    state = OverridableClock();
  }
}

final clockNotifierProvider = NotifierProvider<ClockNotifier, OverridableClock>(
  ClockNotifier.new,
);
