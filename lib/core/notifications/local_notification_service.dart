import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../core/domain/enums.dart';
import 'notification_channel_registry.dart';
import 'push_payload.dart';

typedef NotificationTapCallback = void Function(String? payload);

class LocalNotificationService {
  LocalNotificationService();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;
  NotificationTapCallback? _onTap;

  bool get isInitialized => _initialized;

  Future<void> initialize({required NotificationTapCallback onTap}) async {
    if (_initialized || kIsWeb) return;
    _onTap = onTap;

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
      onDidReceiveNotificationResponse: (response) {
        _onTap?.call(response.payload);
      },
    );

    await _ensureAndroidChannels();
    _initialized = true;
  }

  Future<void> _ensureAndroidChannels() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return;

    const soundIds = ['siren', 'alarm', 'chime', 'subtle_tick', 'silent'];
    for (final priority in MonitorPriority.values) {
      for (final soundId in soundIds) {
        final id = NotificationChannelRegistry.channelId(
          priority: priority,
          soundId: soundId,
        );
        await android.createNotificationChannel(
          AndroidNotificationChannel(
            id,
            NotificationChannelRegistry.channelName(priority),
            description: NotificationChannelRegistry.channelDescription(priority),
            importance: _importanceFor(priority),
          ),
        );
      }
    }
  }

  Importance _importanceFor(MonitorPriority priority) => switch (priority) {
        MonitorPriority.critical || MonitorPriority.high => Importance.high,
        MonitorPriority.normal => Importance.defaultImportance,
        MonitorPriority.low => Importance.low,
      };

  Future<void> show(PushPayload payload) async {
    if (!_initialized) return;

    final channelId = NotificationChannelRegistry.channelId(
      priority: payload.priority,
      soundId: payload.soundId,
    );

    final androidDetails = AndroidNotificationDetails(
      channelId,
      NotificationChannelRegistry.channelName(payload.priority),
      channelDescription:
          NotificationChannelRegistry.channelDescription(payload.priority),
      importance: _importanceFor(payload.priority),
      priority: payload.priority == MonitorPriority.critical ||
              payload.priority == MonitorPriority.high
          ? Priority.high
          : Priority.defaultPriority,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    await _plugin.show(
      payload.monitorId.hashCode,
      payload.title,
      payload.body,
      NotificationDetails(android: androidDetails, iOS: iosDetails),
      payload: payload.toTapPayload(),
    );
  }
}
