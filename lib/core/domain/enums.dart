// Shared domain enums for Uplert entities.

enum MonitorType {
  http,
  https,
  keyword,
  ping,
  tcpPort,
  dns,
  sslExpiry,
  heartbeat,
}

enum HttpMethod { get, post, put, patch, delete, head, options }

enum MonitorPriority { critical, high, normal, low }

enum MonitorStatus { up, down, degraded, paused, maintenance, unknown }

enum IncidentSeverity { critical, high, normal, low }

enum IncidentStatus { open, acknowledged, resolved }

enum NotificationChannelType { push, email, slack, webhook, sms, telegram }

enum AlertType {
  wentDown,
  recovered,
  degraded,
  sslExpiring,
  sslInvalid,
  domainExpiring,
  keywordMissing,
  unexpectedStatusCode,
  checkErrored,
  maintenanceStarted,
  maintenanceEnded,
}

enum ThemePreference { system, light, dark }

enum ListDensity { compact, comfortable }

enum ChartStyle { line, curved, stepped }

enum AutoLockTiming { immediately, oneMinute, fiveMinutes, fifteenMinutes, never }

enum TimeFormat { twelveHour, twentyFourHour }

/// Allowed check interval values in seconds.
const Set<int> kAllowedCheckIntervals = {
  30,
  60,
  300,
  900,
  1800,
  3600,
  21600,
  43200,
  86400,
};
