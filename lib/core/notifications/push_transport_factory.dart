import 'package:flutter/foundation.dart';

import '../../features/monitors/data/mock_seed.dart';
import 'local_push_transport.dart';
import 'notification_coordinator.dart';
import 'push_transport.dart';

/// Alerts are raised on this device by the check scheduler, so the local
/// transport is the only one. Remote push would need a server to send it and
/// a Firebase project to route it; neither exists yet.
PushTransport createPushTransport({
  required NotificationCoordinator coordinator,
  required MockSeed seed,
}) {
  if (kDebugMode) {
    debugPrint('Uplert: alerts are raised on-device');
  }
  return LocalPushTransport(coordinator: coordinator, seed: seed);
}
