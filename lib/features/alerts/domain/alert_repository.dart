import 'alert_history_item.dart';
import 'notification_profile.dart';

abstract class AlertRepository {
  Future<List<AlertHistoryItem>> listAlertHistory({
    bool? unreadOnly,
    String? type,
  });

  Future<void> markRead(String id);

  Future<void> clearAll();

  Future<AlertHistoryItem> recordDelivered(AlertHistoryItem item);

  Future<List<NotificationProfile>> listProfiles();

  Future<NotificationProfile> upsertProfile(NotificationProfile profile);
}
