// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monitor_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MonitorGroup {

 String get id; String get name;/// ARGB colour as 0xAARRGGBB int for transport; mapped to Color in UI via tokens.
 int get colour; String? get icon; List<String> get monitorIds;
/// Create a copy of MonitorGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorGroupCopyWith<MonitorGroup> get copyWith => _$MonitorGroupCopyWithImpl<MonitorGroup>(this as MonitorGroup, _$identity);

  /// Serializes this MonitorGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.colour, colour) || other.colour == colour)&&(identical(other.icon, icon) || other.icon == icon)&&const DeepCollectionEquality().equals(other.monitorIds, monitorIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,colour,icon,const DeepCollectionEquality().hash(monitorIds));

@override
String toString() {
  return 'MonitorGroup(id: $id, name: $name, colour: $colour, icon: $icon, monitorIds: $monitorIds)';
}


}

/// @nodoc
abstract mixin class $MonitorGroupCopyWith<$Res>  {
  factory $MonitorGroupCopyWith(MonitorGroup value, $Res Function(MonitorGroup) _then) = _$MonitorGroupCopyWithImpl;
@useResult
$Res call({
 String id, String name, int colour, String? icon, List<String> monitorIds
});




}
/// @nodoc
class _$MonitorGroupCopyWithImpl<$Res>
    implements $MonitorGroupCopyWith<$Res> {
  _$MonitorGroupCopyWithImpl(this._self, this._then);

  final MonitorGroup _self;
  final $Res Function(MonitorGroup) _then;

/// Create a copy of MonitorGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? colour = null,Object? icon = freezed,Object? monitorIds = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colour: null == colour ? _self.colour : colour // ignore: cast_nullable_to_non_nullable
as int,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,monitorIds: null == monitorIds ? _self.monitorIds : monitorIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MonitorGroup].
extension MonitorGroupPatterns on MonitorGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonitorGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonitorGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonitorGroup value)  $default,){
final _that = this;
switch (_that) {
case _MonitorGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonitorGroup value)?  $default,){
final _that = this;
switch (_that) {
case _MonitorGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int colour,  String? icon,  List<String> monitorIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonitorGroup() when $default != null:
return $default(_that.id,_that.name,_that.colour,_that.icon,_that.monitorIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int colour,  String? icon,  List<String> monitorIds)  $default,) {final _that = this;
switch (_that) {
case _MonitorGroup():
return $default(_that.id,_that.name,_that.colour,_that.icon,_that.monitorIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int colour,  String? icon,  List<String> monitorIds)?  $default,) {final _that = this;
switch (_that) {
case _MonitorGroup() when $default != null:
return $default(_that.id,_that.name,_that.colour,_that.icon,_that.monitorIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MonitorGroup implements MonitorGroup {
  const _MonitorGroup({required this.id, required this.name, required this.colour, this.icon, final  List<String> monitorIds = const <String>[]}): _monitorIds = monitorIds;
  factory _MonitorGroup.fromJson(Map<String, dynamic> json) => _$MonitorGroupFromJson(json);

@override final  String id;
@override final  String name;
/// ARGB colour as 0xAARRGGBB int for transport; mapped to Color in UI via tokens.
@override final  int colour;
@override final  String? icon;
 final  List<String> _monitorIds;
@override@JsonKey() List<String> get monitorIds {
  if (_monitorIds is EqualUnmodifiableListView) return _monitorIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_monitorIds);
}


/// Create a copy of MonitorGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonitorGroupCopyWith<_MonitorGroup> get copyWith => __$MonitorGroupCopyWithImpl<_MonitorGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonitorGroupToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonitorGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.colour, colour) || other.colour == colour)&&(identical(other.icon, icon) || other.icon == icon)&&const DeepCollectionEquality().equals(other._monitorIds, _monitorIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,colour,icon,const DeepCollectionEquality().hash(_monitorIds));

@override
String toString() {
  return 'MonitorGroup(id: $id, name: $name, colour: $colour, icon: $icon, monitorIds: $monitorIds)';
}


}

/// @nodoc
abstract mixin class _$MonitorGroupCopyWith<$Res> implements $MonitorGroupCopyWith<$Res> {
  factory _$MonitorGroupCopyWith(_MonitorGroup value, $Res Function(_MonitorGroup) _then) = __$MonitorGroupCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int colour, String? icon, List<String> monitorIds
});




}
/// @nodoc
class __$MonitorGroupCopyWithImpl<$Res>
    implements _$MonitorGroupCopyWith<$Res> {
  __$MonitorGroupCopyWithImpl(this._self, this._then);

  final _MonitorGroup _self;
  final $Res Function(_MonitorGroup) _then;

/// Create a copy of MonitorGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? colour = null,Object? icon = freezed,Object? monitorIds = null,}) {
  return _then(_MonitorGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,colour: null == colour ? _self.colour : colour // ignore: cast_nullable_to_non_nullable
as int,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,monitorIds: null == monitorIds ? _self._monitorIds : monitorIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
