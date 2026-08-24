import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/core/security/app_lock_policy.dart';
import 'package:uplert/core/security/failed_attempt_service.dart';
import 'package:uplert/core/security/passcode_service.dart';

void main() {
  group('AppLockPolicy', () {
    test('locks after configured threshold', () {
      final paused = DateTime.utc(2026, 1, 1, 12, 0);
      final resumed = DateTime.utc(2026, 1, 1, 12, 2);
      expect(
        AppLockPolicy.shouldLock(
          timing: AutoLockTiming.oneMinute,
          pausedAt: paused,
          resumedAt: resumed,
        ),
        isTrue,
      );
    });

    test('never does not lock', () {
      final paused = DateTime.utc(2026, 1, 1, 12, 0);
      final resumed = DateTime.utc(2026, 1, 2, 12, 0);
      expect(
        AppLockPolicy.shouldLock(
          timing: AutoLockTiming.never,
          pausedAt: paused,
          resumedAt: resumed,
        ),
        isFalse,
      );
    });
  });

  group('FailedAttemptService', () {
    test('applies lockout after five failures', () async {
      final store = InMemorySecureKeyStore();
      final service = FailedAttemptService(store: store);
      final now = DateTime.utc(2026, 1, 1, 12, 0);

      for (var i = 0; i < 4; i++) {
        expect(await service.recordFailure(now), isNull);
      }

      final lockout = await service.recordFailure(now);
      expect(lockout, isNotNull);
      expect(await service.isLockedOut(now), isTrue);
    });

    test('resets after successful verify flow', () async {
      final store = InMemorySecureKeyStore();
      final service = FailedAttemptService(store: store);
      final now = DateTime.utc(2026, 1, 1, 12, 0);
      await service.recordFailure(now);
      await service.reset();
      expect(await service.failureCount(), 0);
    });
  });

  group('lockoutSecondsForFailureCount', () {
    test('doubles backoff from fifth failure', () {
      expect(lockoutSecondsForFailureCount(5), 30);
      expect(lockoutSecondsForFailureCount(6), 60);
    });
  });
}
