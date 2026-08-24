// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'incident.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Incident {

 String get id; String get monitorId; DateTime get startedAt; DateTime? get resolvedAt; int? get durationSeconds; String? get cause; IncidentSeverity get severity; IncidentStatus get status; String? get acknowledgedBy; DateTime? get acknowledgedAt; String? get rootCauseNote; List<String> get affectedRegions;/// Denormalised for list display.
 String? get monitorName;
/// Create a copy of Incident
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IncidentCopyWith<Incident> get copyWith => _$IncidentCopyWithImpl<Incident>(this as Incident, _$identity);

  /// Serializes this Incident to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Incident&&(identical(other.id, id) || other.id == id)&&(identical(other.monitorId, monitorId) || other.monitorId == monitorId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.cause, cause) || other.cause == cause)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status)&&(identical(other.acknowledgedBy, acknowledgedBy) || other.acknowledgedBy == acknowledgedBy)&&(identical(other.acknowledgedAt, acknowledgedAt) || other.acknowledgedAt == acknowledgedAt)&&(identical(other.rootCauseNote, rootCauseNote) || other.rootCauseNote == rootCauseNote)&&const DeepCollectionEquality().equals(other.affectedRegions, affectedRegions)&&(identical(other.monitorName, monitorName) || other.monitorName == monitorName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,monitorId,startedAt,resolvedAt,durationSeconds,cause,severity,status,acknowledgedBy,acknowledgedAt,rootCauseNote,const DeepCollectionEquality().hash(affectedRegions),monitorName);

@override
String toString() {
  return 'Incident(id: $id, monitorId: $monitorId, startedAt: $startedAt, resolvedAt: $resolvedAt, durationSeconds: $durationSeconds, cause: $cause, severity: $severity, status: $status, acknowledgedBy: $acknowledgedBy, acknowledgedAt: $acknowledgedAt, rootCauseNote: $rootCauseNote, affectedRegions: $affectedRegions, monitorName: $monitorName)';
}


}

/// @nodoc
abstract mixin class $IncidentCopyWith<$Res>  {
  factory $IncidentCopyWith(Incident value, $Res Function(Incident) _then) = _$IncidentCopyWithImpl;
@useResult
$Res call({
 String id, String monitorId, DateTime startedAt, DateTime? resolvedAt, int? durationSeconds, String? cause, IncidentSeverity severity, IncidentStatus status, String? acknowledgedBy, DateTime? acknowledgedAt, String? rootCauseNote, List<String> affectedRegions, String? monitorName
});




}
/// @nodoc
class _$IncidentCopyWithImpl<$Res>
    implements $IncidentCopyWith<$Res> {
  _$IncidentCopyWithImpl(this._self, this._then);

  final Incident _self;
  final $Res Function(Incident) _then;

/// Create a copy of Incident
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? monitorId = null,Object? startedAt = null,Object? resolvedAt = freezed,Object? durationSeconds = freezed,Object? cause = freezed,Object? severity = null,Object? status = null,Object? acknowledgedBy = freezed,Object? acknowledgedAt = freezed,Object? rootCauseNote = freezed,Object? affectedRegions = null,Object? monitorName = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,monitorId: null == monitorId ? _self.monitorId : monitorId // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,cause: freezed == cause ? _self.cause : cause // ignore: cast_nullable_to_non_nullable
as String?,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as IncidentSeverity,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IncidentStatus,acknowledgedBy: freezed == acknowledgedBy ? _self.acknowledgedBy : acknowledgedBy // ignore: cast_nullable_to_non_nullable
as String?,acknowledgedAt: freezed == acknowledgedAt ? _self.acknowledgedAt : acknowledgedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rootCauseNote: freezed == rootCauseNote ? _self.rootCauseNote : rootCauseNote // ignore: cast_nullable_to_non_nullable
as String?,affectedRegions: null == affectedRegions ? _self.affectedRegions : affectedRegions // ignore: cast_nullable_to_non_nullable
as List<String>,monitorName: freezed == monitorName ? _self.monitorName : monitorName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Incident].
extension IncidentPatterns on Incident {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Incident value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Incident() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Incident value)  $default,){
final _that = this;
switch (_that) {
case _Incident():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Incident value)?  $default,){
final _that = this;
switch (_that) {
case _Incident() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String monitorId,  DateTime startedAt,  DateTime? resolvedAt,  int? durationSeconds,  String? cause,  IncidentSeverity severity,  IncidentStatus status,  String? acknowledgedBy,  DateTime? acknowledgedAt,  String? rootCauseNote,  List<String> affectedRegions,  String? monitorName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Incident() when $default != null:
return $default(_that.id,_that.monitorId,_that.startedAt,_that.resolvedAt,_that.durationSeconds,_that.cause,_that.severity,_that.status,_that.acknowledgedBy,_that.acknowledgedAt,_that.rootCauseNote,_that.affectedRegions,_that.monitorName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String monitorId,  DateTime startedAt,  DateTime? resolvedAt,  int? durationSeconds,  String? cause,  IncidentSeverity severity,  IncidentStatus status,  String? acknowledgedBy,  DateTime? acknowledgedAt,  String? rootCauseNote,  List<String> affectedRegions,  String? monitorName)  $default,) {final _that = this;
switch (_that) {
case _Incident():
return $default(_that.id,_that.monitorId,_that.startedAt,_that.resolvedAt,_that.durationSeconds,_that.cause,_that.severity,_that.status,_that.acknowledgedBy,_that.acknowledgedAt,_that.rootCauseNote,_that.affectedRegions,_that.monitorName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String monitorId,  DateTime startedAt,  DateTime? resolvedAt,  int? durationSeconds,  String? cause,  IncidentSeverity severity,  IncidentStatus status,  String? acknowledgedBy,  DateTime? acknowledgedAt,  String? rootCauseNote,  List<String> affectedRegions,  String? monitorName)?  $default,) {final _that = this;
switch (_that) {
case _Incident() when $default != null:
return $default(_that.id,_that.monitorId,_that.startedAt,_that.resolvedAt,_that.durationSeconds,_that.cause,_that.severity,_that.status,_that.acknowledgedBy,_that.acknowledgedAt,_that.rootCauseNote,_that.affectedRegions,_that.monitorName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Incident implements Incident {
  const _Incident({required this.id, required this.monitorId, required this.startedAt, this.resolvedAt, this.durationSeconds, this.cause, required this.severity, this.status = IncidentStatus.open, this.acknowledgedBy, this.acknowledgedAt, this.rootCauseNote, final  List<String> affectedRegions = const <String>[], this.monitorName}): _affectedRegions = affectedRegions;
  factory _Incident.fromJson(Map<String, dynamic> json) => _$IncidentFromJson(json);

@override final  String id;
@override final  String monitorId;
@override final  DateTime startedAt;
@override final  DateTime? resolvedAt;
@override final  int? durationSeconds;
@override final  String? cause;
@override final  IncidentSeverity severity;
@override@JsonKey() final  IncidentStatus status;
@override final  String? acknowledgedBy;
@override final  DateTime? acknowledgedAt;
@override final  String? rootCauseNote;
 final  List<String> _affectedRegions;
@override@JsonKey() List<String> get affectedRegions {
  if (_affectedRegions is EqualUnmodifiableListView) return _affectedRegions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_affectedRegions);
}

/// Denormalised for list display.
@override final  String? monitorName;

/// Create a copy of Incident
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncidentCopyWith<_Incident> get copyWith => __$IncidentCopyWithImpl<_Incident>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IncidentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Incident&&(identical(other.id, id) || other.id == id)&&(identical(other.monitorId, monitorId) || other.monitorId == monitorId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.cause, cause) || other.cause == cause)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.status, status) || other.status == status)&&(identical(other.acknowledgedBy, acknowledgedBy) || other.acknowledgedBy == acknowledgedBy)&&(identical(other.acknowledgedAt, acknowledgedAt) || other.acknowledgedAt == acknowledgedAt)&&(identical(other.rootCauseNote, rootCauseNote) || other.rootCauseNote == rootCauseNote)&&const DeepCollectionEquality().equals(other._affectedRegions, _affectedRegions)&&(identical(other.monitorName, monitorName) || other.monitorName == monitorName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,monitorId,startedAt,resolvedAt,durationSeconds,cause,severity,status,acknowledgedBy,acknowledgedAt,rootCauseNote,const DeepCollectionEquality().hash(_affectedRegions),monitorName);

@override
String toString() {
  return 'Incident(id: $id, monitorId: $monitorId, startedAt: $startedAt, resolvedAt: $resolvedAt, durationSeconds: $durationSeconds, cause: $cause, severity: $severity, status: $status, acknowledgedBy: $acknowledgedBy, acknowledgedAt: $acknowledgedAt, rootCauseNote: $rootCauseNote, affectedRegions: $affectedRegions, monitorName: $monitorName)';
}


}

/// @nodoc
abstract mixin class _$IncidentCopyWith<$Res> implements $IncidentCopyWith<$Res> {
  factory _$IncidentCopyWith(_Incident value, $Res Function(_Incident) _then) = __$IncidentCopyWithImpl;
@override @useResult
$Res call({
 String id, String monitorId, DateTime startedAt, DateTime? resolvedAt, int? durationSeconds, String? cause, IncidentSeverity severity, IncidentStatus status, String? acknowledgedBy, DateTime? acknowledgedAt, String? rootCauseNote, List<String> affectedRegions, String? monitorName
});




}
/// @nodoc
class __$IncidentCopyWithImpl<$Res>
    implements _$IncidentCopyWith<$Res> {
  __$IncidentCopyWithImpl(this._self, this._then);

  final _Incident _self;
  final $Res Function(_Incident) _then;

/// Create a copy of Incident
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? monitorId = null,Object? startedAt = null,Object? resolvedAt = freezed,Object? durationSeconds = freezed,Object? cause = freezed,Object? severity = null,Object? status = null,Object? acknowledgedBy = freezed,Object? acknowledgedAt = freezed,Object? rootCauseNote = freezed,Object? affectedRegions = null,Object? monitorName = freezed,}) {
  return _then(_Incident(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,monitorId: null == monitorId ? _self.monitorId : monitorId // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,cause: freezed == cause ? _self.cause : cause // ignore: cast_nullable_to_non_nullable
as String?,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as IncidentSeverity,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IncidentStatus,acknowledgedBy: freezed == acknowledgedBy ? _self.acknowledgedBy : acknowledgedBy // ignore: cast_nullable_to_non_nullable
as String?,acknowledgedAt: freezed == acknowledgedAt ? _self.acknowledgedAt : acknowledgedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rootCauseNote: freezed == rootCauseNote ? _self.rootCauseNote : rootCauseNote // ignore: cast_nullable_to_non_nullable
as String?,affectedRegions: null == affectedRegions ? _self._affectedRegions : affectedRegions // ignore: cast_nullable_to_non_nullable
as List<String>,monitorName: freezed == monitorName ? _self.monitorName : monitorName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
