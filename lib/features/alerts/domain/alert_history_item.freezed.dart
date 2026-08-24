// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alert_history_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlertHistoryItem {

 String get id; AlertType get type; String get monitorId; String? get incidentId; DateTime get deliveredAt; bool get isRead; String? get title; String? get body; String? get monitorName;
/// Create a copy of AlertHistoryItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertHistoryItemCopyWith<AlertHistoryItem> get copyWith => _$AlertHistoryItemCopyWithImpl<AlertHistoryItem>(this as AlertHistoryItem, _$identity);

  /// Serializes this AlertHistoryItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertHistoryItem&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.monitorId, monitorId) || other.monitorId == monitorId)&&(identical(other.incidentId, incidentId) || other.incidentId == incidentId)&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.monitorName, monitorName) || other.monitorName == monitorName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,monitorId,incidentId,deliveredAt,isRead,title,body,monitorName);

@override
String toString() {
  return 'AlertHistoryItem(id: $id, type: $type, monitorId: $monitorId, incidentId: $incidentId, deliveredAt: $deliveredAt, isRead: $isRead, title: $title, body: $body, monitorName: $monitorName)';
}


}

/// @nodoc
abstract mixin class $AlertHistoryItemCopyWith<$Res>  {
  factory $AlertHistoryItemCopyWith(AlertHistoryItem value, $Res Function(AlertHistoryItem) _then) = _$AlertHistoryItemCopyWithImpl;
@useResult
$Res call({
 String id, AlertType type, String monitorId, String? incidentId, DateTime deliveredAt, bool isRead, String? title, String? body, String? monitorName
});




}
/// @nodoc
class _$AlertHistoryItemCopyWithImpl<$Res>
    implements $AlertHistoryItemCopyWith<$Res> {
  _$AlertHistoryItemCopyWithImpl(this._self, this._then);

  final AlertHistoryItem _self;
  final $Res Function(AlertHistoryItem) _then;

/// Create a copy of AlertHistoryItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? monitorId = null,Object? incidentId = freezed,Object? deliveredAt = null,Object? isRead = null,Object? title = freezed,Object? body = freezed,Object? monitorName = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AlertType,monitorId: null == monitorId ? _self.monitorId : monitorId // ignore: cast_nullable_to_non_nullable
as String,incidentId: freezed == incidentId ? _self.incidentId : incidentId // ignore: cast_nullable_to_non_nullable
as String?,deliveredAt: null == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,monitorName: freezed == monitorName ? _self.monitorName : monitorName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AlertHistoryItem].
extension AlertHistoryItemPatterns on AlertHistoryItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertHistoryItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertHistoryItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertHistoryItem value)  $default,){
final _that = this;
switch (_that) {
case _AlertHistoryItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertHistoryItem value)?  $default,){
final _that = this;
switch (_that) {
case _AlertHistoryItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  AlertType type,  String monitorId,  String? incidentId,  DateTime deliveredAt,  bool isRead,  String? title,  String? body,  String? monitorName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlertHistoryItem() when $default != null:
return $default(_that.id,_that.type,_that.monitorId,_that.incidentId,_that.deliveredAt,_that.isRead,_that.title,_that.body,_that.monitorName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  AlertType type,  String monitorId,  String? incidentId,  DateTime deliveredAt,  bool isRead,  String? title,  String? body,  String? monitorName)  $default,) {final _that = this;
switch (_that) {
case _AlertHistoryItem():
return $default(_that.id,_that.type,_that.monitorId,_that.incidentId,_that.deliveredAt,_that.isRead,_that.title,_that.body,_that.monitorName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  AlertType type,  String monitorId,  String? incidentId,  DateTime deliveredAt,  bool isRead,  String? title,  String? body,  String? monitorName)?  $default,) {final _that = this;
switch (_that) {
case _AlertHistoryItem() when $default != null:
return $default(_that.id,_that.type,_that.monitorId,_that.incidentId,_that.deliveredAt,_that.isRead,_that.title,_that.body,_that.monitorName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlertHistoryItem implements AlertHistoryItem {
  const _AlertHistoryItem({required this.id, required this.type, required this.monitorId, this.incidentId, required this.deliveredAt, this.isRead = false, this.title, this.body, this.monitorName});
  factory _AlertHistoryItem.fromJson(Map<String, dynamic> json) => _$AlertHistoryItemFromJson(json);

@override final  String id;
@override final  AlertType type;
@override final  String monitorId;
@override final  String? incidentId;
@override final  DateTime deliveredAt;
@override@JsonKey() final  bool isRead;
@override final  String? title;
@override final  String? body;
@override final  String? monitorName;

/// Create a copy of AlertHistoryItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertHistoryItemCopyWith<_AlertHistoryItem> get copyWith => __$AlertHistoryItemCopyWithImpl<_AlertHistoryItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertHistoryItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertHistoryItem&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.monitorId, monitorId) || other.monitorId == monitorId)&&(identical(other.incidentId, incidentId) || other.incidentId == incidentId)&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.monitorName, monitorName) || other.monitorName == monitorName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,monitorId,incidentId,deliveredAt,isRead,title,body,monitorName);

@override
String toString() {
  return 'AlertHistoryItem(id: $id, type: $type, monitorId: $monitorId, incidentId: $incidentId, deliveredAt: $deliveredAt, isRead: $isRead, title: $title, body: $body, monitorName: $monitorName)';
}


}

/// @nodoc
abstract mixin class _$AlertHistoryItemCopyWith<$Res> implements $AlertHistoryItemCopyWith<$Res> {
  factory _$AlertHistoryItemCopyWith(_AlertHistoryItem value, $Res Function(_AlertHistoryItem) _then) = __$AlertHistoryItemCopyWithImpl;
@override @useResult
$Res call({
 String id, AlertType type, String monitorId, String? incidentId, DateTime deliveredAt, bool isRead, String? title, String? body, String? monitorName
});




}
/// @nodoc
class __$AlertHistoryItemCopyWithImpl<$Res>
    implements _$AlertHistoryItemCopyWith<$Res> {
  __$AlertHistoryItemCopyWithImpl(this._self, this._then);

  final _AlertHistoryItem _self;
  final $Res Function(_AlertHistoryItem) _then;

/// Create a copy of AlertHistoryItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? monitorId = null,Object? incidentId = freezed,Object? deliveredAt = null,Object? isRead = null,Object? title = freezed,Object? body = freezed,Object? monitorName = freezed,}) {
  return _then(_AlertHistoryItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AlertType,monitorId: null == monitorId ? _self.monitorId : monitorId // ignore: cast_nullable_to_non_nullable
as String,incidentId: freezed == incidentId ? _self.incidentId : incidentId // ignore: cast_nullable_to_non_nullable
as String?,deliveredAt: null == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,monitorName: freezed == monitorName ? _self.monitorName : monitorName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
