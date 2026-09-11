import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_platform_interface/types/auth_messages.dart';
import 'package:uplert/core/security/biometric_service.dart';

class _FakeAuth extends LocalAuthentication {
  _FakeAuth({
    this.supported = true,
    this.canCheck = true,
    this.enrolled = const [BiometricType.fingerprint],
    this.result = true,
    this.throws,
  });

  final bool supported;
  final bool canCheck;
  final List<BiometricType> enrolled;
  final bool result;
  final PlatformException? throws;

  @override
  Future<bool> isDeviceSupported() async => supported;

  @override
  Future<bool> get canCheckBiometrics async => canCheck;

  @override
  Future<List<BiometricType>> getAvailableBiometrics() async => enrolled;

  @override
  Future<bool> authenticate({
    required String localizedReason,
    Iterable<AuthMessages> authMessages = const <AuthMessages>[],
    AuthenticationOptions options = const AuthenticationOptions(),
  }) async {
    final error = throws;
    if (error != null) throw error;
    return result;
  }
}

void main() {
  test('reports available when supported and enrolled', () async {
    expect(await BiometricService(auth: _FakeAuth()).isAvailable(), isTrue);
  });

  test('reports unavailable when nothing is enrolled', () async {
    final service = BiometricService(auth: _FakeAuth(enrolled: const []));
    expect(await service.isAvailable(), isFalse);
  });

  test('reports unavailable when the device is unsupported', () async {
    final service = BiometricService(auth: _FakeAuth(supported: false));
    expect(await service.isAvailable(), isFalse);
  });

  test('reports unavailable when biometrics cannot be checked', () async {
    final service = BiometricService(auth: _FakeAuth(canCheck: false));
    expect(await service.isAvailable(), isFalse);
  });

  test('a successful prompt succeeds', () async {
    final result =
        await BiometricService(auth: _FakeAuth()).authenticate(reason: 'x');
    expect(result.isSuccess, isTrue);
  });

  test('a dismissed prompt is cancelled, with nothing to report', () async {
    final result = await BiometricService(auth: _FakeAuth(result: false))
        .authenticate(reason: 'x');
    expect(result.outcome, BiometricOutcome.cancelled);
    expect(result.message, isNull);
  });

  test('a platform failure explains itself instead of failing silently', () async {
    // This is what a plain FlutterActivity produced: the prompt could not be
    // shown at all, and the old service swallowed it.
    final service = BiometricService(
      auth: _FakeAuth(
        throws: PlatformException(
          code: 'no_fragment_activity',
          message: 'needs a FragmentActivity',
        ),
      ),
    );

    final result = await service.authenticate(reason: 'x');

    expect(result.isSuccess, isFalse);
    expect(result.outcome, BiometricOutcome.failed);
    expect(result.message, isNotNull);
  });

  test('not-enrolled and locked-out are told apart', () async {
    final notEnrolled = await BiometricService(
      auth: _FakeAuth(throws: PlatformException(code: 'NotEnrolled')),
    ).authenticate(reason: 'x');
    expect(notEnrolled.outcome, BiometricOutcome.notEnrolled);
    expect(notEnrolled.message, contains('set up'));

    final lockedOut = await BiometricService(
      auth: _FakeAuth(throws: PlatformException(code: 'LockedOut')),
    ).authenticate(reason: 'x');
    expect(lockedOut.outcome, BiometricOutcome.lockedOut);
  });
}
