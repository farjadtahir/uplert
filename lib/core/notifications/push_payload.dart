import '../../core/domain/enums.dart';

/// Data-only FCM payload per [docs/api-contract.md].
class PushPayload {
  const PushPayload({
    required this.type,
    required this.monitorId,
    required this.priority,
    required this.soundId,
    required this.title,
    required this.body,
    this.incidentId,
    this.bypassQuietHours = false,
    this.deepLink,
    this.monitorName,
  });

  final AlertType type;
  final String monitorId;
  final String? incidentId;
  final MonitorPriority priority;
  final String soundId;
  final String title;
  final String body;
  final bool bypassQuietHours;
  final String? deepLink;
  final String? monitorName;

  factory PushPayload.fromDataMap(Map<String, dynamic> data) {
    return PushPayload(
      type: _parseAlertType(data['type'] as String? ?? 'check_errored'),
      monitorId: data['monitor_id'] as String? ?? '',
      incidentId: data['incident_id'] as String?,
      priority: _parsePriority(data['priority'] as String? ?? 'normal'),
      soundId: data['sound_id'] as String? ?? 'chime',
      title: data['title'] as String? ?? 'Uplert',
      body: data['body'] as String? ?? '',
      bypassQuietHours: _parseBool(data['bypass_quiet_hours']),
      deepLink: data['deep_link'] as String?,
      monitorName: data['monitor_name'] as String?,
    );
  }

  Map<String, String> toDataMap() {
    return {
      'type': _alertTypeWire(type),
      'monitor_id': monitorId,
      if (incidentId != null) 'incident_id': incidentId!,
      'priority': priority.name,
      'sound_id': soundId,
      'title': title,
      'body': body,
      'bypass_quiet_hours': bypassQuietHours.toString(),
      if (deepLink != null) 'deep_link': deepLink!,
      if (monitorName != null) 'monitor_name': monitorName!,
    };
  }

  /// Compact payload stored on notification tap.
  String toTapPayload() => '$monitorId|${incidentId ?? ''}';

  static PushPayload? fromTapPayload(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    final parts = raw.split('|');
    if (parts.isEmpty || parts.first.isEmpty) return null;
    return PushPayload(
      type: AlertType.wentDown,
      monitorId: parts.first,
      incidentId: parts.length > 1 && parts[1].isNotEmpty ? parts[1] : null,
      priority: MonitorPriority.normal,
      soundId: 'chime',
      title: '',
      body: '',
    );
  }

  static AlertType _parseAlertType(String raw) {
    final camel = raw.replaceAllMapped(
      RegExp(r'_([a-z])'),
      (m) => m.group(1)!.toUpperCase(),
    );
    return AlertType.values.firstWhere(
      (e) => e.name == camel,
      orElse: () => AlertType.checkErrored,
    );
  }

  static MonitorPriority _parsePriority(String raw) =>
      MonitorPriority.values.firstWhere(
        (e) => e.name == raw,
        orElse: () => MonitorPriority.normal,
      );

  static bool _parseBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    return value.toString().toLowerCase() == 'true';
  }

  static String _alertTypeWire(AlertType type) {
    return type.name.replaceAllMapped(
      RegExp(r'([A-Z])'),
      (m) => '_${m.group(1)!.toLowerCase()}',
    );
  }
}
