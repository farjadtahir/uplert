import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/notifications/local_notification_service.dart';
import 'package:uplert/core/notifications/local_push_transport.dart';
import 'package:uplert/core/notifications/notification_coordinator.dart';
import 'package:uplert/core/notifications/notification_delivery.dart';
import 'package:uplert/core/notifications/push_transport_factory.dart';
import 'package:uplert/features/alerts/data/mock_alert_repository.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/settings/data/mock_settings_repository.dart';

void main() {
  test('alerts are presented locally on this device', () {
    expect(NotificationDelivery.mode, NotificationDeliveryMode.local);
    expect(NotificationDelivery.usesLocalPresentation, isTrue);
  });

  test('createPushTransport returns the local transport', () {
    final seed = MockSeed(monitorCount: 8);
    final coordinator = NotificationCoordinator(
      alertRepository: MockAlertRepository(seed),
      settingsRepository: MockSettingsRepository(seed),
      localNotifications: LocalNotificationService(),
    );

    final transport = createPushTransport(coordinator: coordinator, seed: seed);

    expect(transport, isA<LocalPushTransport>());
  });
}
