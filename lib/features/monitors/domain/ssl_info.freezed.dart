// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ssl_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SslInfo {

 String get monitorId; String? get issuer; String? get subject; DateTime? get validFrom; DateTime? get validTo; int? get daysRemaining; bool get isValid; List<String> get chainWarnings;
/// Create a copy of SslInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SslInfoCopyWith<SslInfo> get copyWith => _$SslInfoCopyWithImpl<SslInfo>(this as SslInfo, _$identity);

  /// Serializes this SslInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SslInfo&&(identical(other.monitorId, monitorId) || other.monitorId == monitorId)&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validTo, validTo) || other.validTo == validTo)&&(identical(other.daysRemaining, daysRemaining) || other.daysRemaining == daysRemaining)&&(identical(other.isValid, isValid) || other.isValid == isValid)&&const DeepCollectionEquality().equals(other.chainWarnings, chainWarnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,monitorId,issuer,subject,validFrom,validTo,daysRemaining,isValid,const DeepCollectionEquality().hash(chainWarnings));

@override
String toString() {
  return 'SslInfo(monitorId: $monitorId, issuer: $issuer, subject: $subject, validFrom: $validFrom, validTo: $validTo, daysRemaining: $daysRemaining, isValid: $isValid, chainWarnings: $chainWarnings)';
}


}

/// @nodoc
abstract mixin class $SslInfoCopyWith<$Res>  {
  factory $SslInfoCopyWith(SslInfo value, $Res Function(SslInfo) _then) = _$SslInfoCopyWithImpl;
@useResult
$Res call({
 String monitorId, String? issuer, String? subject, DateTime? validFrom, DateTime? validTo, int? daysRemaining, bool isValid, List<String> chainWarnings
});




}
/// @nodoc
class _$SslInfoCopyWithImpl<$Res>
    implements $SslInfoCopyWith<$Res> {
  _$SslInfoCopyWithImpl(this._self, this._then);

  final SslInfo _self;
  final $Res Function(SslInfo) _then;

/// Create a copy of SslInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? monitorId = null,Object? issuer = freezed,Object? subject = freezed,Object? validFrom = freezed,Object? validTo = freezed,Object? daysRemaining = freezed,Object? isValid = null,Object? chainWarnings = null,}) {
  return _then(_self.copyWith(
monitorId: null == monitorId ? _self.monitorId : monitorId // ignore: cast_nullable_to_non_nullable
as String,issuer: freezed == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as String?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,validFrom: freezed == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,validTo: freezed == validTo ? _self.validTo : validTo // ignore: cast_nullable_to_non_nullable
as DateTime?,daysRemaining: freezed == daysRemaining ? _self.daysRemaining : daysRemaining // ignore: cast_nullable_to_non_nullable
as int?,isValid: null == isValid ? _self.isValid : isValid // ignore: cast_nullable_to_non_nullable
as bool,chainWarnings: null == chainWarnings ? _self.chainWarnings : chainWarnings // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SslInfo].
extension SslInfoPatterns on SslInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SslInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SslInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SslInfo value)  $default,){
final _that = this;
switch (_that) {
case _SslInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SslInfo value)?  $default,){
final _that = this;
switch (_that) {
case _SslInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String monitorId,  String? issuer,  String? subject,  DateTime? validFrom,  DateTime? validTo,  int? daysRemaining,  bool isValid,  List<String> chainWarnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SslInfo() when $default != null:
return $default(_that.monitorId,_that.issuer,_that.subject,_that.validFrom,_that.validTo,_that.daysRemaining,_that.isValid,_that.chainWarnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String monitorId,  String? issuer,  String? subject,  DateTime? validFrom,  DateTime? validTo,  int? daysRemaining,  bool isValid,  List<String> chainWarnings)  $default,) {final _that = this;
switch (_that) {
case _SslInfo():
return $default(_that.monitorId,_that.issuer,_that.subject,_that.validFrom,_that.validTo,_that.daysRemaining,_that.isValid,_that.chainWarnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String monitorId,  String? issuer,  String? subject,  DateTime? validFrom,  DateTime? validTo,  int? daysRemaining,  bool isValid,  List<String> chainWarnings)?  $default,) {final _that = this;
switch (_that) {
case _SslInfo() when $default != null:
return $default(_that.monitorId,_that.issuer,_that.subject,_that.validFrom,_that.validTo,_that.daysRemaining,_that.isValid,_that.chainWarnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SslInfo implements SslInfo {
  const _SslInfo({required this.monitorId, this.issuer, this.subject, this.validFrom, this.validTo, this.daysRemaining, this.isValid = true, final  List<String> chainWarnings = const <String>[]}): _chainWarnings = chainWarnings;
  factory _SslInfo.fromJson(Map<String, dynamic> json) => _$SslInfoFromJson(json);

@override final  String monitorId;
@override final  String? issuer;
@override final  String? subject;
@override final  DateTime? validFrom;
@override final  DateTime? validTo;
@override final  int? daysRemaining;
@override@JsonKey() final  bool isValid;
 final  List<String> _chainWarnings;
@override@JsonKey() List<String> get chainWarnings {
  if (_chainWarnings is EqualUnmodifiableListView) return _chainWarnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_chainWarnings);
}


/// Create a copy of SslInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SslInfoCopyWith<_SslInfo> get copyWith => __$SslInfoCopyWithImpl<_SslInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SslInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SslInfo&&(identical(other.monitorId, monitorId) || other.monitorId == monitorId)&&(identical(other.issuer, issuer) || other.issuer == issuer)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validTo, validTo) || other.validTo == validTo)&&(identical(other.daysRemaining, daysRemaining) || other.daysRemaining == daysRemaining)&&(identical(other.isValid, isValid) || other.isValid == isValid)&&const DeepCollectionEquality().equals(other._chainWarnings, _chainWarnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,monitorId,issuer,subject,validFrom,validTo,daysRemaining,isValid,const DeepCollectionEquality().hash(_chainWarnings));

@override
String toString() {
  return 'SslInfo(monitorId: $monitorId, issuer: $issuer, subject: $subject, validFrom: $validFrom, validTo: $validTo, daysRemaining: $daysRemaining, isValid: $isValid, chainWarnings: $chainWarnings)';
}


}

/// @nodoc
abstract mixin class _$SslInfoCopyWith<$Res> implements $SslInfoCopyWith<$Res> {
  factory _$SslInfoCopyWith(_SslInfo value, $Res Function(_SslInfo) _then) = __$SslInfoCopyWithImpl;
@override @useResult
$Res call({
 String monitorId, String? issuer, String? subject, DateTime? validFrom, DateTime? validTo, int? daysRemaining, bool isValid, List<String> chainWarnings
});




}
/// @nodoc
class __$SslInfoCopyWithImpl<$Res>
    implements _$SslInfoCopyWith<$Res> {
  __$SslInfoCopyWithImpl(this._self, this._then);

  final _SslInfo _self;
  final $Res Function(_SslInfo) _then;

/// Create a copy of SslInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? monitorId = null,Object? issuer = freezed,Object? subject = freezed,Object? validFrom = freezed,Object? validTo = freezed,Object? daysRemaining = freezed,Object? isValid = null,Object? chainWarnings = null,}) {
  return _then(_SslInfo(
monitorId: null == monitorId ? _self.monitorId : monitorId // ignore: cast_nullable_to_non_nullable
as String,issuer: freezed == issuer ? _self.issuer : issuer // ignore: cast_nullable_to_non_nullable
as String?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,validFrom: freezed == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,validTo: freezed == validTo ? _self.validTo : validTo // ignore: cast_nullable_to_non_nullable
as DateTime?,daysRemaining: freezed == daysRemaining ? _self.daysRemaining : daysRemaining // ignore: cast_nullable_to_non_nullable
as int?,isValid: null == isValid ? _self.isValid : isValid // ignore: cast_nullable_to_non_nullable
as bool,chainWarnings: null == chainWarnings ? _self._chainWarnings : chainWarnings // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
