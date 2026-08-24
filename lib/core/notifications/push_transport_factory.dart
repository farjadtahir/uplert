import 'package:flutter/foundation.dart';

import 'fcm_push_transport.dart';
import 'local_push_transport.dart';
import 'notification_coordinator.dart';
import 'notification_delivery.dart';
import 'push_transport.dart';
import '../../features/monitors/data/mock_seed.dart';

PushTransport createPushTransport({
  required NotificationCoordinator coordinator,
  required MockSeed seed,
}) {
  if (NotificationDelivery.usesFcmTransport) {
    if (kDebugMode) {
      debugPrint('Uplert: using FCM push transport');
    }
    return FcmPushTransport(coordinator: coordinator, seed: seed);
  }

  if (kDebugMode) {
    debugPrint('Uplert: using local notification transport (FCM not configured)');
  }
  return LocalPushTransport(coordinator: coordinator, seed: seed);
}
