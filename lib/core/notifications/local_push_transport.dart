import '../../features/monitors/data/mock_seed.dart';
import 'notification_coordinator.dart';
import 'push_payload.dart';
import 'push_sample.dart';
import 'push_transport.dart';

/// Local-only transport: simulates inbound push payloads without FCM.
class LocalPushTransport implements PushTransport {
  LocalPushTransport({
    required NotificationCoordinator coordinator,
    required MockSeed seed,
  })  : _coordinator = coordinator,
        _seed = seed;

  final NotificationCoordinator _coordinator;
  final MockSeed _seed;

  @override
  Future<void> initialize() async {}

  @override
  Future<PushPayload> sendSampleDownAlert() async {
    final payload = buildSampleDownPayload(_seed);
    await _coordinator.deliver(payload);
    return payload;
  }

  @override
  Future<PushPayload> sendCustom(PushPayload payload) async {
    await _coordinator.deliver(payload);
    return payload;
  }
}

/// @deprecated Use [LocalPushTransport].
typedef MockPushTransport = LocalPushTransport;
