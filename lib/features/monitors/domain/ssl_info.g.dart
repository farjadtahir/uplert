// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ssl_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SslInfo _$SslInfoFromJson(Map<String, dynamic> json) => _SslInfo(
  monitorId: json['monitorId'] as String,
  issuer: json['issuer'] as String?,
  subject: json['subject'] as String?,
  validFrom: json['validFrom'] == null
      ? null
      : DateTime.parse(json['validFrom'] as String),
  validTo: json['validTo'] == null
      ? null
      : DateTime.parse(json['validTo'] as String),
  daysRemaining: (json['daysRemaining'] as num?)?.toInt(),
  isValid: json['isValid'] as bool? ?? true,
  chainWarnings:
      (json['chainWarnings'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$SslInfoToJson(_SslInfo instance) => <String, dynamic>{
  'monitorId': instance.monitorId,
  'issuer': instance.issuer,
  'subject': instance.subject,
  'validFrom': instance.validFrom?.toIso8601String(),
  'validTo': instance.validTo?.toIso8601String(),
  'daysRemaining': instance.daysRemaining,
  'isValid': instance.isValid,
  'chainWarnings': instance.chainWarnings,
};
