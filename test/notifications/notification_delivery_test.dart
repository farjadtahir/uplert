import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/config/env.dart';
import 'package:uplert/core/notifications/notification_delivery.dart';
import 'package:uplert/core/notifications/push_transport_factory.dart';
import 'package:uplert/core/notifications/local_push_transport.dart';
import 'package:uplert/core/notifications/fcm_push_transport.dart';
import 'package:uplert/features/alerts/data/mock_alert_repository.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/core/notifications/notification_coordinator.dart';
import 'package:uplert/features/settings/data/mock_settings_repository.dart';
import 'package:uplert/core/notifications/local_notification_service.dart';

void main() {
  group('NotificationDelivery', () {
    test('defaults to local mode when FCM is not configured', () {
      expect(Env.fcmConfigured, isFalse);
      expect(NotificationDelivery.mode, NotificationDeliveryMode.local);
      expect(NotificationDelivery.usesLocalPresentation, isTrue);
      expect(NotificationDelivery.usesFcmTransport, isFalse);
    });
  });

  group('createPushTransport', () {
    test('returns LocalPushTransport when FCM is not configured', () {
      final seed = MockSeed(monitorCount: 8);
      final coordinator = NotificationCoordinator(
        alertRepository: MockAlertRepository(seed),
        settingsRepository: MockSettingsRepository(seed),
        localNotifications: LocalNotificationService(),
      );

      final transport = createPushTransport(
        coordinator: coordinator,
        seed: seed,
      );

      expect(transport, isA<LocalPushTransport>());
      expect(transport, isNot(isA<FcmPushTransport>()));
    });
  });
}
