import 'auth_session.dart';

abstract class AuthRepository {
  Future<AuthSession?> restoreSession();

  Future<bool> hasPasscode();

  Future<int> passcodeLength();

  Future<void> setupPasscode(String passcode);

  Future<AuthSession> unlockWithPasscode(String passcode);

  Future<void> signOut({bool everywhere = false});

  Stream<AuthSession?> watchSession();
}
