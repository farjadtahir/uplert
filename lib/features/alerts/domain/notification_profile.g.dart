// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EscalationRule _$EscalationRuleFromJson(Map<String, dynamic> json) =>
    _EscalationRule(
      afterMinutes: (json['afterMinutes'] as num).toInt(),
      channels: (json['channels'] as List<dynamic>)
          .map((e) => $enumDecode(_$NotificationChannelTypeEnumMap, e))
          .toList(),
    );

Map<String, dynamic> _$EscalationRuleToJson(_EscalationRule instance) =>
    <String, dynamic>{
      'afterMinutes': instance.afterMinutes,
      'channels': instance.channels
          .map((e) => _$NotificationChannelTypeEnumMap[e]!)
          .toList(),
    };

const _$NotificationChannelTypeEnumMap = {
  NotificationChannelType.push: 'push',
  NotificationChannelType.email: 'email',
  NotificationChannelType.slack: 'slack',
  NotificationChannelType.webhook: 'webhook',
  NotificationChannelType.sms: 'sms',
  NotificationChannelType.telegram: 'telegram',
};

_NotificationProfile _$NotificationProfileFromJson(Map<String, dynamic> json) =>
    _NotificationProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      channels:
          (json['channels'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$NotificationChannelTypeEnumMap, e))
              .toList() ??
          const <NotificationChannelType>[NotificationChannelType.push],
      escalationRules:
          (json['escalationRules'] as List<dynamic>?)
              ?.map((e) => EscalationRule.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <EscalationRule>[],
      reNotifyIntervalMinutes:
          (json['reNotifyIntervalMinutes'] as num?)?.toInt() ?? 15,
      maxRepeats: (json['maxRepeats'] as num?)?.toInt() ?? 4,
    );

Map<String, dynamic> _$NotificationProfileToJson(
  _NotificationProfile instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'channels': instance.channels
      .map((e) => _$NotificationChannelTypeEnumMap[e]!)
      .toList(),
  'escalationRules': instance.escalationRules.map((e) => e.toJson()).toList(),
  'reNotifyIntervalMinutes': instance.reNotifyIntervalMinutes,
  'maxRepeats': instance.maxRepeats,
};
