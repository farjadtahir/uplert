// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_history_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AlertHistoryItem _$AlertHistoryItemFromJson(Map<String, dynamic> json) =>
    _AlertHistoryItem(
      id: json['id'] as String,
      type: $enumDecode(_$AlertTypeEnumMap, json['type']),
      monitorId: json['monitorId'] as String,
      incidentId: json['incidentId'] as String?,
      deliveredAt: DateTime.parse(json['deliveredAt'] as String),
      isRead: json['isRead'] as bool? ?? false,
      title: json['title'] as String?,
      body: json['body'] as String?,
      monitorName: json['monitorName'] as String?,
    );

Map<String, dynamic> _$AlertHistoryItemToJson(_AlertHistoryItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$AlertTypeEnumMap[instance.type]!,
      'monitorId': instance.monitorId,
      'incidentId': instance.incidentId,
      'deliveredAt': instance.deliveredAt.toIso8601String(),
      'isRead': instance.isRead,
      'title': instance.title,
      'body': instance.body,
      'monitorName': instance.monitorName,
    };

const _$AlertTypeEnumMap = {
  AlertType.wentDown: 'wentDown',
  AlertType.recovered: 'recovered',
  AlertType.degraded: 'degraded',
  AlertType.sslExpiring: 'sslExpiring',
  AlertType.sslInvalid: 'sslInvalid',
  AlertType.domainExpiring: 'domainExpiring',
  AlertType.keywordMissing: 'keywordMissing',
  AlertType.unexpectedStatusCode: 'unexpectedStatusCode',
  AlertType.checkErrored: 'checkErrored',
  AlertType.maintenanceStarted: 'maintenanceStarted',
  AlertType.maintenanceEnded: 'maintenanceEnded',
};
