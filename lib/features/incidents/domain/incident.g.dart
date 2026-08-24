// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'incident.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Incident _$IncidentFromJson(Map<String, dynamic> json) => _Incident(
  id: json['id'] as String,
  monitorId: json['monitorId'] as String,
  startedAt: DateTime.parse(json['startedAt'] as String),
  resolvedAt: json['resolvedAt'] == null
      ? null
      : DateTime.parse(json['resolvedAt'] as String),
  durationSeconds: (json['durationSeconds'] as num?)?.toInt(),
  cause: json['cause'] as String?,
  severity: $enumDecode(_$IncidentSeverityEnumMap, json['severity']),
  status:
      $enumDecodeNullable(_$IncidentStatusEnumMap, json['status']) ??
      IncidentStatus.open,
  acknowledgedBy: json['acknowledgedBy'] as String?,
  acknowledgedAt: json['acknowledgedAt'] == null
      ? null
      : DateTime.parse(json['acknowledgedAt'] as String),
  rootCauseNote: json['rootCauseNote'] as String?,
  affectedRegions:
      (json['affectedRegions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  monitorName: json['monitorName'] as String?,
);

Map<String, dynamic> _$IncidentToJson(_Incident instance) => <String, dynamic>{
  'id': instance.id,
  'monitorId': instance.monitorId,
  'startedAt': instance.startedAt.toIso8601String(),
  'resolvedAt': instance.resolvedAt?.toIso8601String(),
  'durationSeconds': instance.durationSeconds,
  'cause': instance.cause,
  'severity': _$IncidentSeverityEnumMap[instance.severity]!,
  'status': _$IncidentStatusEnumMap[instance.status]!,
  'acknowledgedBy': instance.acknowledgedBy,
  'acknowledgedAt': instance.acknowledgedAt?.toIso8601String(),
  'rootCauseNote': instance.rootCauseNote,
  'affectedRegions': instance.affectedRegions,
  'monitorName': instance.monitorName,
};

const _$IncidentSeverityEnumMap = {
  IncidentSeverity.critical: 'critical',
  IncidentSeverity.high: 'high',
  IncidentSeverity.normal: 'normal',
  IncidentSeverity.low: 'low',
};

const _$IncidentStatusEnumMap = {
  IncidentStatus.open: 'open',
  IncidentStatus.acknowledged: 'acknowledged',
  IncidentStatus.resolved: 'resolved',
};
