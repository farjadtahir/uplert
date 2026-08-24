import 'package:uuid/uuid.dart';

import '../../features/alerts/domain/alert_history_item.dart';
import '../../features/alerts/domain/alert_repository.dart';
import '../../features/settings/domain/settings_repository.dart';
import 'deep_link_parser.dart';
import 'local_notification_service.dart';
import 'push_payload.dart';
import 'quiet_hours_policy.dart';

class NotificationCoordinator {
  NotificationCoordinator({
    required AlertRepository alertRepository,
    required SettingsRepository settingsRepository,
    required LocalNotificationService localNotifications,
  })  : _alerts = alertRepository,
        _settings = settingsRepository,
        _local = localNotifications;

  final AlertRepository _alerts;
  final SettingsRepository _settings;
  final LocalNotificationService _local;
  final _uuid = const Uuid();

  Future<AlertHistoryItem> deliver(PushPayload payload) async {
    final settings = await _settings.getSettings();
    final now = DateTime.now().toUtc();

    final item = await _alerts.recordDelivered(
      AlertHistoryItem(
        id: 'alert_${_uuid.v4()}',
        type: payload.type,
        monitorId: payload.monitorId,
        incidentId: payload.incidentId,
        deliveredAt: now,
        title: payload.title,
        body: payload.body,
        monitorName: payload.monitorName,
      ),
    );

    if (shouldPresentNotification(
      settings: settings,
      bypassQuietHours: payload.bypassQuietHours,
      now: now,
    )) {
      await _local.show(payload);
    }

    return item;
  }

  String? routeForTap(String? payload, {String? deepLink}) {
    final fromDeepLink = DeepLinkParser.toRoute(deepLink);
    if (fromDeepLink != null) return fromDeepLink;

    final parsed = PushPayload.fromTapPayload(payload);
    if (parsed == null) return null;
    if (parsed.incidentId != null) {
      return '/app/incidents/${parsed.incidentId}';
    }
    return '/app/monitors/${parsed.monitorId}';
  }
}
