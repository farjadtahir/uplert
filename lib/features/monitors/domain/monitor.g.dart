// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monitor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BasicAuthCredentials _$BasicAuthCredentialsFromJson(
  Map<String, dynamic> json,
) => _BasicAuthCredentials(
  username: json['username'] as String,
  password: json['password'] as String,
);

Map<String, dynamic> _$BasicAuthCredentialsToJson(
  _BasicAuthCredentials instance,
) => <String, dynamic>{
  'username': instance.username,
  'password': instance.password,
};

_MaintenanceWindow _$MaintenanceWindowFromJson(Map<String, dynamic> json) =>
    _MaintenanceWindow(
      id: json['id'] as String,
      timezone: json['timezone'] as String,
      startsAt: json['startsAt'] == null
          ? null
          : DateTime.parse(json['startsAt'] as String),
      endsAt: json['endsAt'] == null
          ? null
          : DateTime.parse(json['endsAt'] as String),
      rrule: json['rrule'] as String?,
      label: json['label'] as String?,
    );

Map<String, dynamic> _$MaintenanceWindowToJson(_MaintenanceWindow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'timezone': instance.timezone,
      'startsAt': instance.startsAt?.toIso8601String(),
      'endsAt': instance.endsAt?.toIso8601String(),
      'rrule': instance.rrule,
      'label': instance.label,
    };

_Monitor _$MonitorFromJson(Map<String, dynamic> json) => _Monitor(
  id: json['id'] as String,
  name: json['name'] as String,
  url: json['url'] as String,
  monitorType: $enumDecode(_$MonitorTypeEnumMap, json['monitorType']),
  httpMethod:
      $enumDecodeNullable(_$HttpMethodEnumMap, json['httpMethod']) ??
      HttpMethod.get,
  requestHeaders:
      (json['requestHeaders'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
  requestBody: json['requestBody'] as String?,
  basicAuth: json['basicAuth'] == null
      ? null
      : BasicAuthCredentials.fromJson(
          json['basicAuth'] as Map<String, dynamic>,
        ),
  expectedStatusCodes:
      (json['expectedStatusCodes'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[200, 201, 204],
  keywordMustContain: json['keywordMustContain'] as String?,
  keywordMustNotContain: json['keywordMustNotContain'] as String?,
  timeoutSeconds: (json['timeoutSeconds'] as num?)?.toInt() ?? 30,
  followRedirects: json['followRedirects'] as bool? ?? true,
  verifySsl: json['verifySsl'] as bool? ?? true,
  checkIntervalSeconds: (json['checkIntervalSeconds'] as num?)?.toInt() ?? 60,
  retriesBeforeDown: (json['retriesBeforeDown'] as num?)?.toInt() ?? 2,
  priority:
      $enumDecodeNullable(_$MonitorPriorityEnumMap, json['priority']) ??
      MonitorPriority.normal,
  groupId: json['groupId'] as String?,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  isPaused: json['isPaused'] as bool? ?? false,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  maintenanceWindows:
      (json['maintenanceWindows'] as List<dynamic>?)
          ?.map((e) => MaintenanceWindow.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MaintenanceWindow>[],
  notificationProfileId: json['notificationProfileId'] as String?,
  soundId: json['soundId'] as String?,
  vibrationPattern: (json['vibrationPattern'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  bypassQuietHours: json['bypassQuietHours'] as bool? ?? false,
  repeatUntilAcknowledged: json['repeatUntilAcknowledged'] as bool? ?? false,
  degradedThresholdMs: (json['degradedThresholdMs'] as num?)?.toInt(),
  sslExpiryWarningDays: (json['sslExpiryWarningDays'] as num?)?.toInt() ?? 30,
  domainExpiryWarningDays:
      (json['domainExpiryWarningDays'] as num?)?.toInt() ?? 30,
  notes: json['notes'] as String?,
  currentStatus:
      $enumDecodeNullable(_$MonitorStatusEnumMap, json['currentStatus']) ??
      MonitorStatus.unknown,
  lastResponseTimeMs: (json['lastResponseTimeMs'] as num?)?.toInt(),
  lastCheckedAt: json['lastCheckedAt'] == null
      ? null
      : DateTime.parse(json['lastCheckedAt'] as String),
  nextCheckAt: json['nextCheckAt'] == null
      ? null
      : DateTime.parse(json['nextCheckAt'] as String),
  uptimePercent24h: (json['uptimePercent24h'] as num?)?.toDouble() ?? 100.0,
);

Map<String, dynamic> _$MonitorToJson(_Monitor instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'url': instance.url,
  'monitorType': _$MonitorTypeEnumMap[instance.monitorType]!,
  'httpMethod': _$HttpMethodEnumMap[instance.httpMethod]!,
  'requestHeaders': instance.requestHeaders,
  'requestBody': instance.requestBody,
  'basicAuth': instance.basicAuth?.toJson(),
  'expectedStatusCodes': instance.expectedStatusCodes,
  'keywordMustContain': instance.keywordMustContain,
  'keywordMustNotContain': instance.keywordMustNotContain,
  'timeoutSeconds': instance.timeoutSeconds,
  'followRedirects': instance.followRedirects,
  'verifySsl': instance.verifySsl,
  'checkIntervalSeconds': instance.checkIntervalSeconds,
  'retriesBeforeDown': instance.retriesBeforeDown,
  'priority': _$MonitorPriorityEnumMap[instance.priority]!,
  'groupId': instance.groupId,
  'tags': instance.tags,
  'isPaused': instance.isPaused,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'maintenanceWindows': instance.maintenanceWindows
      .map((e) => e.toJson())
      .toList(),
  'notificationProfileId': instance.notificationProfileId,
  'soundId': instance.soundId,
  'vibrationPattern': instance.vibrationPattern,
  'bypassQuietHours': instance.bypassQuietHours,
  'repeatUntilAcknowledged': instance.repeatUntilAcknowledged,
  'degradedThresholdMs': instance.degradedThresholdMs,
  'sslExpiryWarningDays': instance.sslExpiryWarningDays,
  'domainExpiryWarningDays': instance.domainExpiryWarningDays,
  'notes': instance.notes,
  'currentStatus': _$MonitorStatusEnumMap[instance.currentStatus]!,
  'lastResponseTimeMs': instance.lastResponseTimeMs,
  'lastCheckedAt': instance.lastCheckedAt?.toIso8601String(),
  'nextCheckAt': instance.nextCheckAt?.toIso8601String(),
  'uptimePercent24h': instance.uptimePercent24h,
};

const _$MonitorTypeEnumMap = {
  MonitorType.http: 'http',
  MonitorType.https: 'https',
  MonitorType.keyword: 'keyword',
  MonitorType.ping: 'ping',
  MonitorType.tcpPort: 'tcpPort',
  MonitorType.dns: 'dns',
  MonitorType.sslExpiry: 'sslExpiry',
  MonitorType.heartbeat: 'heartbeat',
};

const _$HttpMethodEnumMap = {
  HttpMethod.get: 'get',
  HttpMethod.post: 'post',
  HttpMethod.put: 'put',
  HttpMethod.patch: 'patch',
  HttpMethod.delete: 'delete',
  HttpMethod.head: 'head',
  HttpMethod.options: 'options',
};

const _$MonitorPriorityEnumMap = {
  MonitorPriority.critical: 'critical',
  MonitorPriority.high: 'high',
  MonitorPriority.normal: 'normal',
  MonitorPriority.low: 'low',
};

const _$MonitorStatusEnumMap = {
  MonitorStatus.up: 'up',
  MonitorStatus.down: 'down',
  MonitorStatus.degraded: 'degraded',
  MonitorStatus.paused: 'paused',
  MonitorStatus.maintenance: 'maintenance',
  MonitorStatus.unknown: 'unknown',
};
