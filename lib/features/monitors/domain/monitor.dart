import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/enums.dart';

part 'monitor.freezed.dart';
part 'monitor.g.dart';

@freezed
abstract class BasicAuthCredentials with _$BasicAuthCredentials {
  const factory BasicAuthCredentials({
    required String username,
    required String password,
  }) = _BasicAuthCredentials;

  factory BasicAuthCredentials.fromJson(Map<String, dynamic> json) =>
      _$BasicAuthCredentialsFromJson(json);
}

@freezed
abstract class MaintenanceWindow with _$MaintenanceWindow {
  const factory MaintenanceWindow({
    required String id,
    required String timezone,
    /// One-off windows use [startsAt]/[endsAt]. Recurring use [rrule].
    DateTime? startsAt,
    DateTime? endsAt,
    String? rrule,
    String? label,
  }) = _MaintenanceWindow;

  factory MaintenanceWindow.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceWindowFromJson(json);
}

@freezed
abstract class Monitor with _$Monitor {
  const factory Monitor({
    required String id,
    required String name,
    required String url,
    required MonitorType monitorType,
    @Default(HttpMethod.get) HttpMethod httpMethod,
    @Default(<String, String>{}) Map<String, String> requestHeaders,
    String? requestBody,
    BasicAuthCredentials? basicAuth,
    @Default(<int>[200, 201, 204]) List<int> expectedStatusCodes,
    String? keywordMustContain,
    String? keywordMustNotContain,
    @Default(30) int timeoutSeconds,
    @Default(true) bool followRedirects,
    @Default(true) bool verifySsl,
    @Default(60) int checkIntervalSeconds,
    @Default(2) int retriesBeforeDown,
    @Default(MonitorPriority.normal) MonitorPriority priority,
    String? groupId,
    @Default(<String>[]) List<String> tags,
    @Default(false) bool isPaused,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(<MaintenanceWindow>[]) List<MaintenanceWindow> maintenanceWindows,
    String? notificationProfileId,
    String? soundId,
    List<int>? vibrationPattern,
    @Default(false) bool bypassQuietHours,
    @Default(false) bool repeatUntilAcknowledged,
    int? degradedThresholdMs,
    @Default(30) int sslExpiryWarningDays,
    @Default(30) int domainExpiryWarningDays,
    String? notes,
    /// Client-side derived / cached fields (not always from API).
    @Default(MonitorStatus.unknown) MonitorStatus currentStatus,
    int? lastResponseTimeMs,
    DateTime? lastCheckedAt,
    DateTime? nextCheckAt,
    @Default(100.0) double uptimePercent24h,
  }) = _Monitor;

  factory Monitor.fromJson(Map<String, dynamic> json) =>
      _$MonitorFromJson(json);
}
