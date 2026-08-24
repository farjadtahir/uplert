// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EscalationRule {

 int get afterMinutes; List<NotificationChannelType> get channels;
/// Create a copy of EscalationRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EscalationRuleCopyWith<EscalationRule> get copyWith => _$EscalationRuleCopyWithImpl<EscalationRule>(this as EscalationRule, _$identity);

  /// Serializes this EscalationRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EscalationRule&&(identical(other.afterMinutes, afterMinutes) || other.afterMinutes == afterMinutes)&&const DeepCollectionEquality().equals(other.channels, channels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,afterMinutes,const DeepCollectionEquality().hash(channels));

@override
String toString() {
  return 'EscalationRule(afterMinutes: $afterMinutes, channels: $channels)';
}


}

/// @nodoc
abstract mixin class $EscalationRuleCopyWith<$Res>  {
  factory $EscalationRuleCopyWith(EscalationRule value, $Res Function(EscalationRule) _then) = _$EscalationRuleCopyWithImpl;
@useResult
$Res call({
 int afterMinutes, List<NotificationChannelType> channels
});




}
/// @nodoc
class _$EscalationRuleCopyWithImpl<$Res>
    implements $EscalationRuleCopyWith<$Res> {
  _$EscalationRuleCopyWithImpl(this._self, this._then);

  final EscalationRule _self;
  final $Res Function(EscalationRule) _then;

/// Create a copy of EscalationRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? afterMinutes = null,Object? channels = null,}) {
  return _then(_self.copyWith(
afterMinutes: null == afterMinutes ? _self.afterMinutes : afterMinutes // ignore: cast_nullable_to_non_nullable
as int,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<NotificationChannelType>,
  ));
}

}


/// Adds pattern-matching-related methods to [EscalationRule].
extension EscalationRulePatterns on EscalationRule {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EscalationRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EscalationRule() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EscalationRule value)  $default,){
final _that = this;
switch (_that) {
case _EscalationRule():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EscalationRule value)?  $default,){
final _that = this;
switch (_that) {
case _EscalationRule() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int afterMinutes,  List<NotificationChannelType> channels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EscalationRule() when $default != null:
return $default(_that.afterMinutes,_that.channels);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int afterMinutes,  List<NotificationChannelType> channels)  $default,) {final _that = this;
switch (_that) {
case _EscalationRule():
return $default(_that.afterMinutes,_that.channels);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int afterMinutes,  List<NotificationChannelType> channels)?  $default,) {final _that = this;
switch (_that) {
case _EscalationRule() when $default != null:
return $default(_that.afterMinutes,_that.channels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EscalationRule implements EscalationRule {
  const _EscalationRule({required this.afterMinutes, required final  List<NotificationChannelType> channels}): _channels = channels;
  factory _EscalationRule.fromJson(Map<String, dynamic> json) => _$EscalationRuleFromJson(json);

@override final  int afterMinutes;
 final  List<NotificationChannelType> _channels;
@override List<NotificationChannelType> get channels {
  if (_channels is EqualUnmodifiableListView) return _channels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_channels);
}


/// Create a copy of EscalationRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EscalationRuleCopyWith<_EscalationRule> get copyWith => __$EscalationRuleCopyWithImpl<_EscalationRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EscalationRuleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EscalationRule&&(identical(other.afterMinutes, afterMinutes) || other.afterMinutes == afterMinutes)&&const DeepCollectionEquality().equals(other._channels, _channels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,afterMinutes,const DeepCollectionEquality().hash(_channels));

@override
String toString() {
  return 'EscalationRule(afterMinutes: $afterMinutes, channels: $channels)';
}


}

/// @nodoc
abstract mixin class _$EscalationRuleCopyWith<$Res> implements $EscalationRuleCopyWith<$Res> {
  factory _$EscalationRuleCopyWith(_EscalationRule value, $Res Function(_EscalationRule) _then) = __$EscalationRuleCopyWithImpl;
@override @useResult
$Res call({
 int afterMinutes, List<NotificationChannelType> channels
});




}
/// @nodoc
class __$EscalationRuleCopyWithImpl<$Res>
    implements _$EscalationRuleCopyWith<$Res> {
  __$EscalationRuleCopyWithImpl(this._self, this._then);

  final _EscalationRule _self;
  final $Res Function(_EscalationRule) _then;

/// Create a copy of EscalationRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? afterMinutes = null,Object? channels = null,}) {
  return _then(_EscalationRule(
afterMinutes: null == afterMinutes ? _self.afterMinutes : afterMinutes // ignore: cast_nullable_to_non_nullable
as int,channels: null == channels ? _self._channels : channels // ignore: cast_nullable_to_non_nullable
as List<NotificationChannelType>,
  ));
}


}


/// @nodoc
mixin _$NotificationProfile {

 String get id; String get name; List<NotificationChannelType> get channels; List<EscalationRule> get escalationRules; int get reNotifyIntervalMinutes; int get maxRepeats;
/// Create a copy of NotificationProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationProfileCopyWith<NotificationProfile> get copyWith => _$NotificationProfileCopyWithImpl<NotificationProfile>(this as NotificationProfile, _$identity);

  /// Serializes this NotificationProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.channels, channels)&&const DeepCollectionEquality().equals(other.escalationRules, escalationRules)&&(identical(other.reNotifyIntervalMinutes, reNotifyIntervalMinutes) || other.reNotifyIntervalMinutes == reNotifyIntervalMinutes)&&(identical(other.maxRepeats, maxRepeats) || other.maxRepeats == maxRepeats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(channels),const DeepCollectionEquality().hash(escalationRules),reNotifyIntervalMinutes,maxRepeats);

@override
String toString() {
  return 'NotificationProfile(id: $id, name: $name, channels: $channels, escalationRules: $escalationRules, reNotifyIntervalMinutes: $reNotifyIntervalMinutes, maxRepeats: $maxRepeats)';
}


}

/// @nodoc
abstract mixin class $NotificationProfileCopyWith<$Res>  {
  factory $NotificationProfileCopyWith(NotificationProfile value, $Res Function(NotificationProfile) _then) = _$NotificationProfileCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<NotificationChannelType> channels, List<EscalationRule> escalationRules, int reNotifyIntervalMinutes, int maxRepeats
});




}
/// @nodoc
class _$NotificationProfileCopyWithImpl<$Res>
    implements $NotificationProfileCopyWith<$Res> {
  _$NotificationProfileCopyWithImpl(this._self, this._then);

  final NotificationProfile _self;
  final $Res Function(NotificationProfile) _then;

/// Create a copy of NotificationProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? channels = null,Object? escalationRules = null,Object? reNotifyIntervalMinutes = null,Object? maxRepeats = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<NotificationChannelType>,escalationRules: null == escalationRules ? _self.escalationRules : escalationRules // ignore: cast_nullable_to_non_nullable
as List<EscalationRule>,reNotifyIntervalMinutes: null == reNotifyIntervalMinutes ? _self.reNotifyIntervalMinutes : reNotifyIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,maxRepeats: null == maxRepeats ? _self.maxRepeats : maxRepeats // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationProfile].
extension NotificationProfilePatterns on NotificationProfile {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationProfile() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationProfile value)  $default,){
final _that = this;
switch (_that) {
case _NotificationProfile():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationProfile value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationProfile() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<NotificationChannelType> channels,  List<EscalationRule> escalationRules,  int reNotifyIntervalMinutes,  int maxRepeats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationProfile() when $default != null:
return $default(_that.id,_that.name,_that.channels,_that.escalationRules,_that.reNotifyIntervalMinutes,_that.maxRepeats);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<NotificationChannelType> channels,  List<EscalationRule> escalationRules,  int reNotifyIntervalMinutes,  int maxRepeats)  $default,) {final _that = this;
switch (_that) {
case _NotificationProfile():
return $default(_that.id,_that.name,_that.channels,_that.escalationRules,_that.reNotifyIntervalMinutes,_that.maxRepeats);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<NotificationChannelType> channels,  List<EscalationRule> escalationRules,  int reNotifyIntervalMinutes,  int maxRepeats)?  $default,) {final _that = this;
switch (_that) {
case _NotificationProfile() when $default != null:
return $default(_that.id,_that.name,_that.channels,_that.escalationRules,_that.reNotifyIntervalMinutes,_that.maxRepeats);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationProfile implements NotificationProfile {
  const _NotificationProfile({required this.id, required this.name, final  List<NotificationChannelType> channels = const <NotificationChannelType>[NotificationChannelType.push], final  List<EscalationRule> escalationRules = const <EscalationRule>[], this.reNotifyIntervalMinutes = 15, this.maxRepeats = 4}): _channels = channels,_escalationRules = escalationRules;
  factory _NotificationProfile.fromJson(Map<String, dynamic> json) => _$NotificationProfileFromJson(json);

@override final  String id;
@override final  String name;
 final  List<NotificationChannelType> _channels;
@override@JsonKey() List<NotificationChannelType> get channels {
  if (_channels is EqualUnmodifiableListView) return _channels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_channels);
}

 final  List<EscalationRule> _escalationRules;
@override@JsonKey() List<EscalationRule> get escalationRules {
  if (_escalationRules is EqualUnmodifiableListView) return _escalationRules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_escalationRules);
}

@override@JsonKey() final  int reNotifyIntervalMinutes;
@override@JsonKey() final  int maxRepeats;

/// Create a copy of NotificationProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationProfileCopyWith<_NotificationProfile> get copyWith => __$NotificationProfileCopyWithImpl<_NotificationProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._channels, _channels)&&const DeepCollectionEquality().equals(other._escalationRules, _escalationRules)&&(identical(other.reNotifyIntervalMinutes, reNotifyIntervalMinutes) || other.reNotifyIntervalMinutes == reNotifyIntervalMinutes)&&(identical(other.maxRepeats, maxRepeats) || other.maxRepeats == maxRepeats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_channels),const DeepCollectionEquality().hash(_escalationRules),reNotifyIntervalMinutes,maxRepeats);

@override
String toString() {
  return 'NotificationProfile(id: $id, name: $name, channels: $channels, escalationRules: $escalationRules, reNotifyIntervalMinutes: $reNotifyIntervalMinutes, maxRepeats: $maxRepeats)';
}


}

/// @nodoc
abstract mixin class _$NotificationProfileCopyWith<$Res> implements $NotificationProfileCopyWith<$Res> {
  factory _$NotificationProfileCopyWith(_NotificationProfile value, $Res Function(_NotificationProfile) _then) = __$NotificationProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<NotificationChannelType> channels, List<EscalationRule> escalationRules, int reNotifyIntervalMinutes, int maxRepeats
});




}
/// @nodoc
class __$NotificationProfileCopyWithImpl<$Res>
    implements _$NotificationProfileCopyWith<$Res> {
  __$NotificationProfileCopyWithImpl(this._self, this._then);

  final _NotificationProfile _self;
  final $Res Function(_NotificationProfile) _then;

/// Create a copy of NotificationProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? channels = null,Object? escalationRules = null,Object? reNotifyIntervalMinutes = null,Object? maxRepeats = null,}) {
  return _then(_NotificationProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,channels: null == channels ? _self._channels : channels // ignore: cast_nullable_to_non_nullable
as List<NotificationChannelType>,escalationRules: null == escalationRules ? _self._escalationRules : escalationRules // ignore: cast_nullable_to_non_nullable
as List<EscalationRule>,reNotifyIntervalMinutes: null == reNotifyIntervalMinutes ? _self.reNotifyIntervalMinutes : reNotifyIntervalMinutes // ignore: cast_nullable_to_non_nullable
as int,maxRepeats: null == maxRepeats ? _self.maxRepeats : maxRepeats // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
