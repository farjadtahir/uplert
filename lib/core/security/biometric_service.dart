import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/error_codes.dart' as auth_error;
import 'package:local_auth/local_auth.dart';

/// Why a biometric attempt ended the way it did.
enum BiometricOutcome {
  success,

  /// The person dismissed the prompt. Not an error worth reporting.
  cancelled,

  /// No biometric hardware, or the platform cannot offer it.
  unavailable,

  /// Hardware exists but nothing is enrolled on the device.
  notEnrolled,

  /// Too many failed attempts.
  lockedOut,

  /// Anything else, including a misconfigured host activity.
  failed,
}

class BiometricResult {
  const BiometricResult(this.outcome, [this.message]);

  final BiometricOutcome outcome;

  /// Human-readable reason, or null when there is nothing worth showing.
  final String? message;

  bool get isSuccess => outcome == BiometricOutcome.success;
}

class BiometricService {
  BiometricService({LocalAuthentication? auth})
      : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  /// Whether this device can prompt for biometrics at all.
  Future<bool> isAvailable() async {
    if (kIsWeb) return false;
    try {
      // canCheckBiometrics alone is false on devices that can still fall back
      // to a device credential, so isDeviceSupported has to count too.
      final supported = await _auth.isDeviceSupported();
      if (!supported) return false;
      final canCheck = await _auth.canCheckBiometrics;
      if (!canCheck) return false;
      final enrolled = await _auth.getAvailableBiometrics();
      return enrolled.isNotEmpty;
    } catch (error) {
      debugPrint('Uplert: biometric availability check failed ($error)');
      return false;
    }
  }

  Future<BiometricResult> authenticate({required String reason}) async {
    if (kIsWeb) {
      return const BiometricResult(BiometricOutcome.unavailable);
    }
    try {
      final ok = await _auth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false,
        ),
      );
      return ok
          ? const BiometricResult(BiometricOutcome.success)
          : const BiometricResult(BiometricOutcome.cancelled);
    } on PlatformException catch (error) {
      return BiometricResult(_outcomeFor(error.code), _messageFor(error));
    } catch (error) {
      debugPrint('Uplert: biometric prompt failed ($error)');
      return BiometricResult(
        BiometricOutcome.failed,
        'Biometric unlock is unavailable on this device.',
      );
    }
  }

  BiometricOutcome _outcomeFor(String code) {
    return switch (code) {
      auth_error.notAvailable => BiometricOutcome.unavailable,
      auth_error.notEnrolled => BiometricOutcome.notEnrolled,
      auth_error.passcodeNotSet => BiometricOutcome.notEnrolled,
      auth_error.lockedOut => BiometricOutcome.lockedOut,
      auth_error.permanentlyLockedOut => BiometricOutcome.lockedOut,
      _ => BiometricOutcome.failed,
    };
  }

  String _messageFor(PlatformException error) {
    return switch (error.code) {
      auth_error.notAvailable =>
        'This device does not offer biometric unlock.',
      auth_error.notEnrolled =>
        'No fingerprint or face is set up on this device yet.',
      auth_error.passcodeNotSet =>
        'Set a device screen lock before using biometric unlock.',
      auth_error.lockedOut =>
        'Too many attempts. Use your passcode, then try again later.',
      auth_error.permanentlyLockedOut =>
        'Biometrics are locked. Unlock the device with its own passcode first.',
      _ => error.message?.trim().isNotEmpty == true
          ? error.message!
          : 'Biometric unlock could not start.',
    };
  }
}
