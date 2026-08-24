// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CheckResult {

 String get id; String get monitorId; DateTime get timestamp; bool get isUp; int? get statusCode; int? get responseTimeMs; String? get region; String? get errorType; String? get errorMessage; Map<String, String>? get responseHeadersSnapshot; bool get isDegraded; bool get isMaintenance;
/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckResultCopyWith<CheckResult> get copyWith => _$CheckResultCopyWithImpl<CheckResult>(this as CheckResult, _$identity);

  /// Serializes this CheckResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckResult&&(identical(other.id, id) || other.id == id)&&(identical(other.monitorId, monitorId) || other.monitorId == monitorId)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.isUp, isUp) || other.isUp == isUp)&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.responseTimeMs, responseTimeMs) || other.responseTimeMs == responseTimeMs)&&(identical(other.region, region) || other.region == region)&&(identical(other.errorType, errorType) || other.errorType == errorType)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.responseHeadersSnapshot, responseHeadersSnapshot)&&(identical(other.isDegraded, isDegraded) || other.isDegraded == isDegraded)&&(identical(other.isMaintenance, isMaintenance) || other.isMaintenance == isMaintenance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,monitorId,timestamp,isUp,statusCode,responseTimeMs,region,errorType,errorMessage,const DeepCollectionEquality().hash(responseHeadersSnapshot),isDegraded,isMaintenance);

@override
String toString() {
  return 'CheckResult(id: $id, monitorId: $monitorId, timestamp: $timestamp, isUp: $isUp, statusCode: $statusCode, responseTimeMs: $responseTimeMs, region: $region, errorType: $errorType, errorMessage: $errorMessage, responseHeadersSnapshot: $responseHeadersSnapshot, isDegraded: $isDegraded, isMaintenance: $isMaintenance)';
}


}

/// @nodoc
abstract mixin class $CheckResultCopyWith<$Res>  {
  factory $CheckResultCopyWith(CheckResult value, $Res Function(CheckResult) _then) = _$CheckResultCopyWithImpl;
@useResult
$Res call({
 String id, String monitorId, DateTime timestamp, bool isUp, int? statusCode, int? responseTimeMs, String? region, String? errorType, String? errorMessage, Map<String, String>? responseHeadersSnapshot, bool isDegraded, bool isMaintenance
});




}
/// @nodoc
class _$CheckResultCopyWithImpl<$Res>
    implements $CheckResultCopyWith<$Res> {
  _$CheckResultCopyWithImpl(this._self, this._then);

  final CheckResult _self;
  final $Res Function(CheckResult) _then;

/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? monitorId = null,Object? timestamp = null,Object? isUp = null,Object? statusCode = freezed,Object? responseTimeMs = freezed,Object? region = freezed,Object? errorType = freezed,Object? errorMessage = freezed,Object? responseHeadersSnapshot = freezed,Object? isDegraded = null,Object? isMaintenance = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,monitorId: null == monitorId ? _self.monitorId : monitorId // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,isUp: null == isUp ? _self.isUp : isUp // ignore: cast_nullable_to_non_nullable
as bool,statusCode: freezed == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int?,responseTimeMs: freezed == responseTimeMs ? _self.responseTimeMs : responseTimeMs // ignore: cast_nullable_to_non_nullable
as int?,region: freezed == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String?,errorType: freezed == errorType ? _self.errorType : errorType // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,responseHeadersSnapshot: freezed == responseHeadersSnapshot ? _self.responseHeadersSnapshot : responseHeadersSnapshot // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,isDegraded: null == isDegraded ? _self.isDegraded : isDegraded // ignore: cast_nullable_to_non_nullable
as bool,isMaintenance: null == isMaintenance ? _self.isMaintenance : isMaintenance // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckResult].
extension CheckResultPatterns on CheckResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckResult value)  $default,){
final _that = this;
switch (_that) {
case _CheckResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckResult value)?  $default,){
final _that = this;
switch (_that) {
case _CheckResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String monitorId,  DateTime timestamp,  bool isUp,  int? statusCode,  int? responseTimeMs,  String? region,  String? errorType,  String? errorMessage,  Map<String, String>? responseHeadersSnapshot,  bool isDegraded,  bool isMaintenance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckResult() when $default != null:
return $default(_that.id,_that.monitorId,_that.timestamp,_that.isUp,_that.statusCode,_that.responseTimeMs,_that.region,_that.errorType,_that.errorMessage,_that.responseHeadersSnapshot,_that.isDegraded,_that.isMaintenance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String monitorId,  DateTime timestamp,  bool isUp,  int? statusCode,  int? responseTimeMs,  String? region,  String? errorType,  String? errorMessage,  Map<String, String>? responseHeadersSnapshot,  bool isDegraded,  bool isMaintenance)  $default,) {final _that = this;
switch (_that) {
case _CheckResult():
return $default(_that.id,_that.monitorId,_that.timestamp,_that.isUp,_that.statusCode,_that.responseTimeMs,_that.region,_that.errorType,_that.errorMessage,_that.responseHeadersSnapshot,_that.isDegraded,_that.isMaintenance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String monitorId,  DateTime timestamp,  bool isUp,  int? statusCode,  int? responseTimeMs,  String? region,  String? errorType,  String? errorMessage,  Map<String, String>? responseHeadersSnapshot,  bool isDegraded,  bool isMaintenance)?  $default,) {final _that = this;
switch (_that) {
case _CheckResult() when $default != null:
return $default(_that.id,_that.monitorId,_that.timestamp,_that.isUp,_that.statusCode,_that.responseTimeMs,_that.region,_that.errorType,_that.errorMessage,_that.responseHeadersSnapshot,_that.isDegraded,_that.isMaintenance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CheckResult implements CheckResult {
  const _CheckResult({required this.id, required this.monitorId, required this.timestamp, required this.isUp, this.statusCode, this.responseTimeMs, this.region, this.errorType, this.errorMessage, final  Map<String, String>? responseHeadersSnapshot, this.isDegraded = false, this.isMaintenance = false}): _responseHeadersSnapshot = responseHeadersSnapshot;
  factory _CheckResult.fromJson(Map<String, dynamic> json) => _$CheckResultFromJson(json);

@override final  String id;
@override final  String monitorId;
@override final  DateTime timestamp;
@override final  bool isUp;
@override final  int? statusCode;
@override final  int? responseTimeMs;
@override final  String? region;
@override final  String? errorType;
@override final  String? errorMessage;
 final  Map<String, String>? _responseHeadersSnapshot;
@override Map<String, String>? get responseHeadersSnapshot {
  final value = _responseHeadersSnapshot;
  if (value == null) return null;
  if (_responseHeadersSnapshot is EqualUnmodifiableMapView) return _responseHeadersSnapshot;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@JsonKey() final  bool isDegraded;
@override@JsonKey() final  bool isMaintenance;

/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckResultCopyWith<_CheckResult> get copyWith => __$CheckResultCopyWithImpl<_CheckResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckResult&&(identical(other.id, id) || other.id == id)&&(identical(other.monitorId, monitorId) || other.monitorId == monitorId)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.isUp, isUp) || other.isUp == isUp)&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.responseTimeMs, responseTimeMs) || other.responseTimeMs == responseTimeMs)&&(identical(other.region, region) || other.region == region)&&(identical(other.errorType, errorType) || other.errorType == errorType)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other._responseHeadersSnapshot, _responseHeadersSnapshot)&&(identical(other.isDegraded, isDegraded) || other.isDegraded == isDegraded)&&(identical(other.isMaintenance, isMaintenance) || other.isMaintenance == isMaintenance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,monitorId,timestamp,isUp,statusCode,responseTimeMs,region,errorType,errorMessage,const DeepCollectionEquality().hash(_responseHeadersSnapshot),isDegraded,isMaintenance);

@override
String toString() {
  return 'CheckResult(id: $id, monitorId: $monitorId, timestamp: $timestamp, isUp: $isUp, statusCode: $statusCode, responseTimeMs: $responseTimeMs, region: $region, errorType: $errorType, errorMessage: $errorMessage, responseHeadersSnapshot: $responseHeadersSnapshot, isDegraded: $isDegraded, isMaintenance: $isMaintenance)';
}


}

/// @nodoc
abstract mixin class _$CheckResultCopyWith<$Res> implements $CheckResultCopyWith<$Res> {
  factory _$CheckResultCopyWith(_CheckResult value, $Res Function(_CheckResult) _then) = __$CheckResultCopyWithImpl;
@override @useResult
$Res call({
 String id, String monitorId, DateTime timestamp, bool isUp, int? statusCode, int? responseTimeMs, String? region, String? errorType, String? errorMessage, Map<String, String>? responseHeadersSnapshot, bool isDegraded, bool isMaintenance
});




}
/// @nodoc
class __$CheckResultCopyWithImpl<$Res>
    implements _$CheckResultCopyWith<$Res> {
  __$CheckResultCopyWithImpl(this._self, this._then);

  final _CheckResult _self;
  final $Res Function(_CheckResult) _then;

/// Create a copy of CheckResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? monitorId = null,Object? timestamp = null,Object? isUp = null,Object? statusCode = freezed,Object? responseTimeMs = freezed,Object? region = freezed,Object? errorType = freezed,Object? errorMessage = freezed,Object? responseHeadersSnapshot = freezed,Object? isDegraded = null,Object? isMaintenance = null,}) {
  return _then(_CheckResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,monitorId: null == monitorId ? _self.monitorId : monitorId // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,isUp: null == isUp ? _self.isUp : isUp // ignore: cast_nullable_to_non_nullable
as bool,statusCode: freezed == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int?,responseTimeMs: freezed == responseTimeMs ? _self.responseTimeMs : responseTimeMs // ignore: cast_nullable_to_non_nullable
as int?,region: freezed == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String?,errorType: freezed == errorType ? _self.errorType : errorType // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,responseHeadersSnapshot: freezed == responseHeadersSnapshot ? _self._responseHeadersSnapshot : responseHeadersSnapshot // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,isDegraded: null == isDegraded ? _self.isDegraded : isDegraded // ignore: cast_nullable_to_non_nullable
as bool,isMaintenance: null == isMaintenance ? _self.isMaintenance : isMaintenance // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
