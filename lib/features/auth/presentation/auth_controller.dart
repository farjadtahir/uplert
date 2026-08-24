import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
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
  int _passcodeLength = 6;
  String? _error;

  bool get isLoading => _loading;
  bool get isAuthenticated => _session != null;
  bool get needsPasscodeSetup => _needsSetup;
  int get passcodeLength => _passcodeLength;
  AuthSession? get session => _session;
  String? get error => _error;

  Future<void> _bootstrap() async {
    _loading = true;
    notifyListeners();
    try {
      final repo = _ref.read(authRepositoryProvider);
      _needsSetup = !(await repo.hasPasscode());
      _passcodeLength = await repo.passcodeLength();
      _session = await repo.restoreSession();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<bool> setupPasscode(String passcode) async {
    _error = null;
    notifyListeners();
    try {
      await _ref.read(authRepositoryProvider).setupPasscode(passcode);
      _needsSetup = false;
      _passcodeLength = passcode.length;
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
    try {
      _session =
          await _ref.read(authRepositoryProvider).unlockWithPasscode(passcode);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    await _ref.read(authRepositoryProvider).signOut();
    _session = null;
    notifyListeners();
  }
}
