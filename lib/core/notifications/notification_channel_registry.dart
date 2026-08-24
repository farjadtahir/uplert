import '../../core/domain/enums.dart';

/// Deterministic Android channel IDs: `uplert_{priority}_{soundId}_v1`.
abstract final class NotificationChannelRegistry {
  static const channelVersion = 'v1';

  static String channelId({
    required MonitorPriority priority,
    required String soundId,
  }) {
    final safeSound = soundId.replaceAll(RegExp(r'[^a-z0-9_]'), '_');
    return 'uplert_${priority.name}_${safeSound}_$channelVersion';
  }

  static String channelName(MonitorPriority priority) {
    return switch (priority) {
      MonitorPriority.critical => 'Critical alerts',
      MonitorPriority.high => 'High priority alerts',
      MonitorPriority.normal => 'Monitor alerts',
      MonitorPriority.low => 'Low priority alerts',
    };
  }

  static String channelDescription(MonitorPriority priority) {
    return switch (priority) {
      MonitorPriority.critical =>
        'Critical monitor down and recovery alerts',
      MonitorPriority.high => 'High priority monitor status alerts',
      MonitorPriority.normal => 'Standard uptime monitor alerts',
      MonitorPriority.low => 'Low priority informational alerts',
    };
  }
}
