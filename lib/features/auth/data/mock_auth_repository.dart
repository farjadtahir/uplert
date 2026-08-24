import 'dart:async';

import '../../../core/security/passcode_service.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_session.dart';
import '../../monitors/data/mock_seed.dart';

class MockAuthRepository implements AuthRepository {
  MockAuthRepository(this._seed, this._passcodeService);

  final MockSeed _seed;
  final PasscodeService _passcodeService;
  AuthSession? _session;
  final _controller = StreamController<AuthSession?>.broadcast();

  @override
  Future<AuthSession?> restoreSession() async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
    return _session;
  }

  @override
  Future<bool> hasPasscode() => _passcodeService.hasPasscode();

  @override
  Future<int> passcodeLength() => _passcodeService.passcodeLength();

  @override
  Future<void> setupPasscode(String passcode) async {
    await _passcodeService.setPasscode(passcode);
  }

  @override
  Future<void> changePasscode(String current, String newPasscode) async {
    await _passcodeService.changePasscode(current, newPasscode);
  }

  @override
  Future<void> clearPasscode() async {
    await _passcodeService.clearPasscode();
    await signOut();
  }

  @override
  Future<AuthSession> unlockWithPasscode(String passcode) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    final valid = await _passcodeService.verify(passcode);
    if (!valid) {
      throw AuthFailure('Incorrect passcode.');
    }
    _session = _seed.session;
    _controller.add(_session);
    return _session!;
  }

  @override
  Future<AuthSession> unlockWithBiometrics() async {
    await Future<void>.delayed(const Duration(milliseconds: 80));
    if (!await hasPasscode()) {
      throw AuthFailure('Passcode is not configured.');
    }
    _session = _seed.session;
    _controller.add(_session);
    return _session!;
  }

  @override
  Future<void> signOut({bool everywhere = false}) async {
    _session = null;
    _controller.add(null);
    if (everywhere) {
      _seed.sessions.clear();
    }
  }

  @override
  Stream<AuthSession?> watchSession() async* {
    yield _session;
    yield* _controller.stream;
  }
}

class AuthFailure implements Exception {
  AuthFailure(this.message);
  final String message;

  @override
  String toString() => message;
}
