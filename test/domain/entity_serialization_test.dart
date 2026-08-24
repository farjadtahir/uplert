import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/security/passcode_service.dart';
import 'package:uplert/features/auth/data/mock_auth_repository.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/monitors/domain/monitor.dart';
import 'package:uplert/features/incidents/domain/incident.dart';
import 'package:uplert/features/alerts/domain/alert_history_item.dart';
import 'package:uplert/features/alerts/domain/notification_profile.dart';
import 'package:uplert/features/settings/domain/user_settings.dart';
import 'package:uplert/core/domain/enums.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('entity serialization', () {
    test('Monitor JSON serialisation', () {
      final seed = MockSeed(monitorCount: 1);
      final monitor = seed.monitors.single;
      final roundTrip = Monitor.fromJson(monitor.toJson());
      expect(roundTrip.id, monitor.id);
      expect(roundTrip.url, monitor.url);
    });

    test('Incident JSON serialisation', () {
      final seed = MockSeed(monitorCount: 5);
      final incident = seed.incidents.first;
      final roundTrip = Incident.fromJson(incident.toJson());
      expect(roundTrip.id, incident.id);
    });

    test('AlertHistoryItem and NotificationProfile JSON', () {
      final seed = MockSeed(monitorCount: 5);
      final alert = seed.alerts.first;
      expect(AlertHistoryItem.fromJson(alert.toJson()).type, alert.type);
      final profile = seed.profiles.first;
      expect(
        NotificationProfile.fromJson(profile.toJson()).name,
        profile.name,
      );
    });

    test('UserSettings JSON defaults', () {
      const settings = UserSettings();
      final roundTrip = UserSettings.fromJson(settings.toJson());
      expect(roundTrip.themePreference, ThemePreference.system);
    });
  });

  group('passcode auth', () {
    late PasscodeService passcodeService;
    late MockAuthRepository repo;

    setUp(() async {
      passcodeService = PasscodeService(store: InMemorySecureKeyStore());
      await passcodeService.clearPasscode();
      repo = MockAuthRepository(MockSeed(monitorCount: 1), passcodeService);
    });

    test('setup and unlock with passcode', () async {
      expect(await repo.hasPasscode(), isFalse);
      await repo.setupPasscode('123456');
      expect(await repo.hasPasscode(), isTrue);
      final session = await repo.unlockWithPasscode('123456');
      expect(session.user.id, isNotEmpty);
    });

    test('unlock rejects wrong passcode', () async {
      await repo.setupPasscode('123456');
      expect(
        () => repo.unlockWithPasscode('654321'),
        throwsA(isA<AuthFailure>()),
      );
    });
  });
}
