import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import '../../features/monitors/data/mock_seed.dart';
import 'notification_coordinator.dart';
import 'push_payload.dart';
import 'push_sample.dart';
import 'push_transport.dart';

/// Remote push via FCM. Requires native Firebase config and `FCM_CONFIGURED=true`.
class FcmPushTransport implements PushTransport {
  FcmPushTransport({
    required NotificationCoordinator coordinator,
    required MockSeed seed,
  })  : _coordinator = coordinator,
        _seed = seed;

  final NotificationCoordinator _coordinator;
  final MockSeed _seed;

  @override
  Future<void> initialize() async {
    if (kIsWeb) return;

    await Firebase.initializeApp();

    FirebaseMessaging.onMessage.listen(_onForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_onOpenedAppMessage);

    final initial = await FirebaseMessaging.instance.getInitialMessage();
    if (initial != null) {
      await _onOpenedAppMessage(initial);
    }
  }

  Future<void> _onForegroundMessage(RemoteMessage message) async {
    final payload = _payloadFromMessage(message);
    if (payload != null) {
      await _coordinator.deliver(payload);
    }
  }

  Future<void> _onOpenedAppMessage(RemoteMessage message) async {
    final payload = _payloadFromMessage(message);
    if (payload != null) {
      await _coordinator.deliver(payload);
    }
  }

  PushPayload? _payloadFromMessage(RemoteMessage message) {
    if (message.data.isEmpty) return null;
    return PushPayload.fromDataMap(message.data);
  }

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
