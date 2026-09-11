import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/security/biometric_service.dart';
import '../../../core/security/passcode_service.dart';
import '../data/mock_auth_repository.dart';
import '../domain/auth_session.dart';

final authControllerProvider =
    ChangeNotifierProvider<AuthController>((ref) {
  return AuthController(ref);
});

class AuthController extends ChangeNotifier {
  AuthController(this._ref) {
    _bootstrap();
  }

  final Ref _ref;
  AuthSession? _session;
  bool _loading = true;
  bool _needsSetup = false;
  String? _error;
  Duration? _lockoutRemaining;

  bool get isLoading => _loading;
  bool get isAuthenticated => _session != null;
  bool get needsPasscodeSetup => _needsSetup;
  int get passcodeLength => PasscodeService.digits;
  AuthSession? get session => _session;
  String? get error => _error;
  Duration? get lockoutRemaining => _lockoutRemaining;
  bool get isLockedOut =>
      _lockoutRemaining != null && _lockoutRemaining! > Duration.zero;

  Future<void> _bootstrap() async {
    _loading = true;
    notifyListeners();
    try {
      final repo = _ref.read(authRepositoryProvider);
      _needsSetup = !(await repo.hasPasscode());
      _session = await repo.restoreSession();
      await _refreshLockout();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> _refreshLockout() async {
    final service = _ref.read(failedAttemptServiceProvider);
    final now = DateTime.now().toUtc();
    _lockoutRemaining = await service.remainingLockout(now);
  }

  Future<bool> setupPasscode(String passcode) async {
    _error = null;
    notifyListeners();
    try {
      await _ref.read(authRepositoryProvider).setupPasscode(passcode);
      await _ref.read(failedAttemptServiceProvider).reset();
      final settings = await _ref.read(settingsRepositoryProvider).getSettings();
      await _ref.read(settingsRepositoryProvider).updateSettings(
            settings.copyWith(
              passcodeEnabled: true,
              passcodeLength: PasscodeService.digits,
            ),
          );
      _needsSetup = false;
      return await unlockWithPasscode(passcode);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> unlockWithPasscode(String passcode) async {
    _error = null;
    notifyListeners();

    final failedAttempts = _ref.read(failedAttemptServiceProvider);
    final now = DateTime.now().toUtc();
    if (await failedAttempts.isLockedOut(now)) {
      await _refreshLockout();
      _error = 'locked_out';
      notifyListeners();
      return false;
    }

    try {
      _session =
          await _ref.read(authRepositoryProvider).unlockWithPasscode(passcode);
      await failedAttempts.reset();
      _lockoutRemaining = null;
      notifyListeners();
      return true;
    } catch (e) {
      final settings = await _ref.read(settingsRepositoryProvider).getSettings();
      final count = (await failedAttempts.failureCount()) + 1;
      await failedAttempts.recordFailure(now);
      await _refreshLockout();

      if (settings.wipeAfterTenFailedAttempts && count >= 10) {
        await _ref.read(authRepositoryProvider).clearPasscode();
        await failedAttempts.reset();
        _needsSetup = true;
        _session = null;
        _error = 'wiped';
        notifyListeners();
        return false;
      }

      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> unlockWithBiometrics() async {
    _error = null;
    notifyListeners();

    final settings = await _ref.read(settingsRepositoryProvider).getSettings();
    if (!settings.biometricUnlockEnabled) {
      _error = 'Turn on biometric unlock in Settings to use it here.';
      notifyListeners();
      return false;
    }

    final biometric = _ref.read(biometricServiceProvider);
    final result = await biometric.authenticate(reason: 'Unlock Uplert');
    if (!result.isSuccess) {
      // A dismissed prompt is not a failure worth shouting about.
      if (result.outcome != BiometricOutcome.cancelled) {
        _error = result.message;
        notifyListeners();
      }
      return false;
    }

    try {
      _session = await _ref.read(authRepositoryProvider).unlockWithBiometrics();
      await _ref.read(failedAttemptServiceProvider).reset();
      _lockoutRemaining = null;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> changePasscode(String current, String newPasscode) async {
    _error = null;
    notifyListeners();
    try {
      await _ref.read(authRepositoryProvider).changePasscode(current, newPasscode);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateDisplayName(String name) async {
    _error = null;
    notifyListeners();
    try {
      await _ref.read(authRepositoryProvider).updateDisplayName(name);
      final current = _session;
      if (current != null) {
        _session = current.copyWith(
          user: current.user.copyWith(name: name.trim()),
        );
      }
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> resetDisplayName() async {
    await updateDisplayName(MockAuthRepository.defaultDisplayName);
  }

  Future<void> disablePasscode(String current) async {
    final valid = await _ref.read(passcodeServiceProvider).verify(current);
    if (!valid) {
      _error = 'Incorrect passcode.';
      notifyListeners();
      return;
    }
    await _ref.read(authRepositoryProvider).clearPasscode();
    final settings = await _ref.read(settingsRepositoryProvider).getSettings();
    await _ref.read(settingsRepositoryProvider).updateSettings(
          settings.copyWith(
            passcodeEnabled: false,
            biometricUnlockEnabled: false,
          ),
        );
    _needsSetup = true;
    _session = null;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _ref.read(authRepositoryProvider).signOut();
    _session = null;
    notifyListeners();
  }

  Future<void> lock() async {
    await signOut();
  }
}
