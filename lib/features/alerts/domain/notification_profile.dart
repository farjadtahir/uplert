import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/enums.dart';

part 'notification_profile.freezed.dart';
part 'notification_profile.g.dart';

@freezed
abstract class EscalationRule with _$EscalationRule {
  const factory EscalationRule({
    required int afterMinutes,
    required List<NotificationChannelType> channels,
  }) = _EscalationRule;

  factory EscalationRule.fromJson(Map<String, dynamic> json) =>
      _$EscalationRuleFromJson(json);
}

@freezed
abstract class NotificationProfile with _$NotificationProfile {
  const factory NotificationProfile({
    required String id,
    required String name,
    @Default(<NotificationChannelType>[NotificationChannelType.push])
    List<NotificationChannelType> channels,
    @Default(<EscalationRule>[]) List<EscalationRule> escalationRules,
    @Default(15) int reNotifyIntervalMinutes,
    @Default(4) int maxRepeats,
  }) = _NotificationProfile;

  factory NotificationProfile.fromJson(Map<String, dynamic> json) =>
      _$NotificationProfileFromJson(json);
}
