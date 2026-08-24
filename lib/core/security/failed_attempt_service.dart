import 'passcode_service.dart';

/// Tracks failed passcode attempts with exponential lockout.
class FailedAttemptService {
  FailedAttemptService({SecureKeyStore? store})
      : _store = store ?? FlutterSecureKeyStore();

  static const _countKey = 'passcode_fail_count';
  static const _lockoutKey = 'passcode_lockout_until';

  final SecureKeyStore _store;

  Future<int> failureCount() async {
    final raw = await _store.read(_countKey);
    return int.tryParse(raw ?? '') ?? 0;
  }

  Future<DateTime?> lockoutUntil() async {
    final raw = await _store.read(_lockoutKey);
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw);
  }

  Future<bool> isLockedOut(DateTime now) async {
    final until = await lockoutUntil();
    if (until == null) return false;
    if (now.isBefore(until)) return true;
    await reset();
    return false;
  }

  Future<Duration?> remainingLockout(DateTime now) async {
    final until = await lockoutUntil();
    if (until == null || !now.isBefore(until)) return null;
    return until.difference(now);
  }

  /// Returns lockout duration applied after this failure, if any.
  Future<Duration?> recordFailure(DateTime now) async {
    final count = (await failureCount()) + 1;
    await _store.write(_countKey, count.toString());

    if (count < 5) return null;

    final exponent = count - 5;
    final seconds = 30 * (1 << exponent.clamp(0, 4));
    final until = now.add(Duration(seconds: seconds));
    await _store.write(_lockoutKey, until.toIso8601String());
    return Duration(seconds: seconds);
  }

  Future<void> reset() async {
    await _store.delete(_countKey);
    await _store.delete(_lockoutKey);
  }
}

int lockoutSecondsForFailureCount(int count) {
  if (count < 5) return 0;
  final exponent = count - 5;
  return 30 * (1 << exponent.clamp(0, 4));
}
