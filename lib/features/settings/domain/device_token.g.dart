// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceToken _$DeviceTokenFromJson(Map<String, dynamic> json) => _DeviceToken(
  id: json['id'] as String,
  token: json['token'] as String,
  platform: json['platform'] as String,
  deviceName: json['deviceName'] as String?,
  registeredAt: DateTime.parse(json['registeredAt'] as String),
  lastSeenAt: json['lastSeenAt'] == null
      ? null
      : DateTime.parse(json['lastSeenAt'] as String),
);

Map<String, dynamic> _$DeviceTokenToJson(_DeviceToken instance) =>
    <String, dynamic>{
      'id': instance.id,
      'token': instance.token,
      'platform': instance.platform,
      'deviceName': instance.deviceName,
      'registeredAt': instance.registeredAt.toIso8601String(),
      'lastSeenAt': instance.lastSeenAt?.toIso8601String(),
    };
