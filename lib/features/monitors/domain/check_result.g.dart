// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CheckResult _$CheckResultFromJson(Map<String, dynamic> json) => _CheckResult(
  id: json['id'] as String,
  monitorId: json['monitorId'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  isUp: json['isUp'] as bool,
  statusCode: (json['statusCode'] as num?)?.toInt(),
  responseTimeMs: (json['responseTimeMs'] as num?)?.toInt(),
  region: json['region'] as String?,
  errorType: json['errorType'] as String?,
  errorMessage: json['errorMessage'] as String?,
  responseHeadersSnapshot:
      (json['responseHeadersSnapshot'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
  isDegraded: json['isDegraded'] as bool? ?? false,
  isMaintenance: json['isMaintenance'] as bool? ?? false,
);

Map<String, dynamic> _$CheckResultToJson(_CheckResult instance) =>
    <String, dynamic>{
      'id': instance.id,
      'monitorId': instance.monitorId,
      'timestamp': instance.timestamp.toIso8601String(),
      'isUp': instance.isUp,
      'statusCode': instance.statusCode,
      'responseTimeMs': instance.responseTimeMs,
      'region': instance.region,
      'errorType': instance.errorType,
      'errorMessage': instance.errorMessage,
      'responseHeadersSnapshot': instance.responseHeadersSnapshot,
      'isDegraded': instance.isDegraded,
      'isMaintenance': instance.isMaintenance,
    };
