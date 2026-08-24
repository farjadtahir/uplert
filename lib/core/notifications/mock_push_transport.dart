import '../../core/domain/enums.dart';
import '../../features/monitors/data/mock_seed.dart';
import 'notification_coordinator.dart';
import 'push_payload.dart';

/// Simulates inbound FCM data payloads in mock mode.
class MockPushTransport {
  MockPushTransport({
    required NotificationCoordinator coordinator,
    required MockSeed seed,
  })  : _coordinator = coordinator,
        _seed = seed;

  final NotificationCoordinator _coordinator;
  final MockSeed _seed;

  Future<PushPayload> sendSampleDownAlert() async {
    final monitor = _seed.monitors.firstWhere(
      (m) => m.currentStatus.name == 'down',
      orElse: () => _seed.monitors.first,
    );

    final payload = PushPayload(
      type: AlertType.wentDown,
      monitorId: monitor.id,
      priority: monitor.priority,
      soundId: 'siren',
      title: '${monitor.name} is down',
      body: 'Unexpected response from ${monitor.url}',
      bypassQuietHours: monitor.bypassQuietHours,
      deepLink: 'uplert://monitors/${monitor.id}',
      monitorName: monitor.name,
    );

    await _coordinator.deliver(payload);
    return payload;
  }

  Future<PushPayload> sendCustom(PushPayload payload) async {
    await _coordinator.deliver(payload);
    return payload;
  }
}
