// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monitor_group.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MonitorGroup _$MonitorGroupFromJson(Map<String, dynamic> json) =>
    _MonitorGroup(
      id: json['id'] as String,
      name: json['name'] as String,
      colour: (json['colour'] as num).toInt(),
      icon: json['icon'] as String?,
      monitorIds:
          (json['monitorIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$MonitorGroupToJson(_MonitorGroup instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'colour': instance.colour,
      'icon': instance.icon,
      'monitorIds': instance.monitorIds,
    };
