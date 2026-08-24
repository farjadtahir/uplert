import 'auth_session.dart';

abstract class AuthRepository {
  Future<AuthSession?> restoreSession();

  Future<bool> hasPasscode();

  Future<int> passcodeLength();

  Future<void> setupPasscode(String passcode);

  Future<void> changePasscode(String current, String newPasscode);

  Future<void> clearPasscode();

  Future<AuthSession> unlockWithPasscode(String passcode);

  Future<AuthSession> unlockWithBiometrics();

  Future<void> updateDisplayName(String name);

  Future<void> signOut({bool everywhere = false});

  Stream<AuthSession?> watchSession();
}
