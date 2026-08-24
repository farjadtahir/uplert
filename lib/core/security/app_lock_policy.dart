import '../domain/enums.dart';

/// Computes whether the app should lock after returning from background.
abstract final class AppLockPolicy {
  static Duration? lockAfter(AutoLockTiming timing) {
    return switch (timing) {
      AutoLockTiming.immediately => Duration.zero,
      AutoLockTiming.oneMinute => const Duration(minutes: 1),
      AutoLockTiming.fiveMinutes => const Duration(minutes: 5),
      AutoLockTiming.fifteenMinutes => const Duration(minutes: 15),
      AutoLockTiming.never => null,
    };
  }

  static bool shouldLock({
    required AutoLockTiming timing,
    required DateTime pausedAt,
    required DateTime resumedAt,
  }) {
    final threshold = lockAfter(timing);
    if (threshold == null) return false;
    return resumedAt.difference(pausedAt) >= threshold;
  }
}
