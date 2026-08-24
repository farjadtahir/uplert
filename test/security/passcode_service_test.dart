import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/security/passcode_service.dart';

void main() {
  group('PasscodeService', () {
    late PasscodeService service;

    setUp(() async {
      service = PasscodeService(store: InMemorySecureKeyStore());
      await service.clearPasscode();
    });

    test('set and verify passcode succeeds', () async {
      expect(await service.hasPasscode(), isFalse);
      await service.setPasscode('123456');
      expect(await service.hasPasscode(), isTrue);
      expect(await service.verify('123456'), isTrue);
      expect(await service.verify('000000'), isFalse);
    });

    test('rejects invalid passcode lengths', () async {
      expect(() => service.setPasscode('12'), throwsA(isA<PasscodeFailure>()));
      expect(() => service.setPasscode('1234'), throwsA(isA<PasscodeFailure>()));
      expect(() => service.setPasscode('12345'), throwsA(isA<PasscodeFailure>()));
    });
  });
}
