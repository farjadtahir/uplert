// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monitor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BasicAuthCredentials {

 String get username; String get password;
/// Create a copy of BasicAuthCredentials
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasicAuthCredentialsCopyWith<BasicAuthCredentials> get copyWith => _$BasicAuthCredentialsCopyWithImpl<BasicAuthCredentials>(this as BasicAuthCredentials, _$identity);

  /// Serializes this BasicAuthCredentials to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasicAuthCredentials&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,username,password);

@override
String toString() {
  return 'BasicAuthCredentials(username: $username, password: $password)';
}


}

/// @nodoc
abstract mixin class $BasicAuthCredentialsCopyWith<$Res>  {
  factory $BasicAuthCredentialsCopyWith(BasicAuthCredentials value, $Res Function(BasicAuthCredentials) _then) = _$BasicAuthCredentialsCopyWithImpl;
@useResult
$Res call({
 String username, String password
});




}
/// @nodoc
class _$BasicAuthCredentialsCopyWithImpl<$Res>
    implements $BasicAuthCredentialsCopyWith<$Res> {
  _$BasicAuthCredentialsCopyWithImpl(this._self, this._then);

  final BasicAuthCredentials _self;
  final $Res Function(BasicAuthCredentials) _then;

/// Create a copy of BasicAuthCredentials
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? password = null,}) {
  return _then(_self.copyWith(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BasicAuthCredentials].
extension BasicAuthCredentialsPatterns on BasicAuthCredentials {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasicAuthCredentials value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasicAuthCredentials() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasicAuthCredentials value)  $default,){
final _that = this;
switch (_that) {
case _BasicAuthCredentials():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasicAuthCredentials value)?  $default,){
final _that = this;
switch (_that) {
case _BasicAuthCredentials() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String username,  String password)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasicAuthCredentials() when $default != null:
return $default(_that.username,_that.password);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String username,  String password)  $default,) {final _that = this;
switch (_that) {
case _BasicAuthCredentials():
return $default(_that.username,_that.password);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String username,  String password)?  $default,) {final _that = this;
switch (_that) {
case _BasicAuthCredentials() when $default != null:
return $default(_that.username,_that.password);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BasicAuthCredentials implements BasicAuthCredentials {
  const _BasicAuthCredentials({required this.username, required this.password});
  factory _BasicAuthCredentials.fromJson(Map<String, dynamic> json) => _$BasicAuthCredentialsFromJson(json);

@override final  String username;
@override final  String password;

/// Create a copy of BasicAuthCredentials
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasicAuthCredentialsCopyWith<_BasicAuthCredentials> get copyWith => __$BasicAuthCredentialsCopyWithImpl<_BasicAuthCredentials>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BasicAuthCredentialsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasicAuthCredentials&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,username,password);

@override
String toString() {
  return 'BasicAuthCredentials(username: $username, password: $password)';
}


}

/// @nodoc
abstract mixin class _$BasicAuthCredentialsCopyWith<$Res> implements $BasicAuthCredentialsCopyWith<$Res> {
  factory _$BasicAuthCredentialsCopyWith(_BasicAuthCredentials value, $Res Function(_BasicAuthCredentials) _then) = __$BasicAuthCredentialsCopyWithImpl;
@override @useResult
$Res call({
 String username, String password
});




}
/// @nodoc
class __$BasicAuthCredentialsCopyWithImpl<$Res>
    implements _$BasicAuthCredentialsCopyWith<$Res> {
  __$BasicAuthCredentialsCopyWithImpl(this._self, this._then);

  final _BasicAuthCredentials _self;
  final $Res Function(_BasicAuthCredentials) _then;

/// Create a copy of BasicAuthCredentials
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? password = null,}) {
  return _then(_BasicAuthCredentials(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MaintenanceWindow {

 String get id; String get timezone;/// One-off windows use [startsAt]/[endsAt]. Recurring use [rrule].
 DateTime? get startsAt; DateTime? get endsAt; String? get rrule; String? get label;
/// Create a copy of MaintenanceWindow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceWindowCopyWith<MaintenanceWindow> get copyWith => _$MaintenanceWindowCopyWithImpl<MaintenanceWindow>(this as MaintenanceWindow, _$identity);

  /// Serializes this MaintenanceWindow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceWindow&&(identical(other.id, id) || other.id == id)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.rrule, rrule) || other.rrule == rrule)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,timezone,startsAt,endsAt,rrule,label);

@override
String toString() {
  return 'MaintenanceWindow(id: $id, timezone: $timezone, startsAt: $startsAt, endsAt: $endsAt, rrule: $rrule, label: $label)';
}


}

/// @nodoc
abstract mixin class $MaintenanceWindowCopyWith<$Res>  {
  factory $MaintenanceWindowCopyWith(MaintenanceWindow value, $Res Function(MaintenanceWindow) _then) = _$MaintenanceWindowCopyWithImpl;
@useResult
$Res call({
 String id, String timezone, DateTime? startsAt, DateTime? endsAt, String? rrule, String? label
});




}
/// @nodoc
class _$MaintenanceWindowCopyWithImpl<$Res>
    implements $MaintenanceWindowCopyWith<$Res> {
  _$MaintenanceWindowCopyWithImpl(this._self, this._then);

  final MaintenanceWindow _self;
  final $Res Function(MaintenanceWindow) _then;

/// Create a copy of MaintenanceWindow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? timezone = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? rrule = freezed,Object? label = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rrule: freezed == rrule ? _self.rrule : rrule // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceWindow].
extension MaintenanceWindowPatterns on MaintenanceWindow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceWindow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceWindow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceWindow value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceWindow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceWindow value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceWindow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String timezone,  DateTime? startsAt,  DateTime? endsAt,  String? rrule,  String? label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceWindow() when $default != null:
return $default(_that.id,_that.timezone,_that.startsAt,_that.endsAt,_that.rrule,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String timezone,  DateTime? startsAt,  DateTime? endsAt,  String? rrule,  String? label)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceWindow():
return $default(_that.id,_that.timezone,_that.startsAt,_that.endsAt,_that.rrule,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String timezone,  DateTime? startsAt,  DateTime? endsAt,  String? rrule,  String? label)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceWindow() when $default != null:
return $default(_that.id,_that.timezone,_that.startsAt,_that.endsAt,_that.rrule,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceWindow implements MaintenanceWindow {
  const _MaintenanceWindow({required this.id, required this.timezone, this.startsAt, this.endsAt, this.rrule, this.label});
  factory _MaintenanceWindow.fromJson(Map<String, dynamic> json) => _$MaintenanceWindowFromJson(json);

@override final  String id;
@override final  String timezone;
/// One-off windows use [startsAt]/[endsAt]. Recurring use [rrule].
@override final  DateTime? startsAt;
@override final  DateTime? endsAt;
@override final  String? rrule;
@override final  String? label;

/// Create a copy of MaintenanceWindow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceWindowCopyWith<_MaintenanceWindow> get copyWith => __$MaintenanceWindowCopyWithImpl<_MaintenanceWindow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceWindowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceWindow&&(identical(other.id, id) || other.id == id)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.rrule, rrule) || other.rrule == rrule)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,timezone,startsAt,endsAt,rrule,label);

@override
String toString() {
  return 'MaintenanceWindow(id: $id, timezone: $timezone, startsAt: $startsAt, endsAt: $endsAt, rrule: $rrule, label: $label)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceWindowCopyWith<$Res> implements $MaintenanceWindowCopyWith<$Res> {
  factory _$MaintenanceWindowCopyWith(_MaintenanceWindow value, $Res Function(_MaintenanceWindow) _then) = __$MaintenanceWindowCopyWithImpl;
@override @useResult
$Res call({
 String id, String timezone, DateTime? startsAt, DateTime? endsAt, String? rrule, String? label
});




}
/// @nodoc
class __$MaintenanceWindowCopyWithImpl<$Res>
    implements _$MaintenanceWindowCopyWith<$Res> {
  __$MaintenanceWindowCopyWithImpl(this._self, this._then);

  final _MaintenanceWindow _self;
  final $Res Function(_MaintenanceWindow) _then;

/// Create a copy of MaintenanceWindow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? timezone = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? rrule = freezed,Object? label = freezed,}) {
  return _then(_MaintenanceWindow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,rrule: freezed == rrule ? _self.rrule : rrule // ignore: cast_nullable_to_non_nullable
as String?,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Monitor {

 String get id; String get name; String get url; MonitorType get monitorType; HttpMethod get httpMethod; Map<String, String> get requestHeaders; String? get requestBody; BasicAuthCredentials? get basicAuth; List<int> get expectedStatusCodes; String? get keywordMustContain; String? get keywordMustNotContain; int get timeoutSeconds; bool get followRedirects; bool get verifySsl; int get checkIntervalSeconds; int get retriesBeforeDown; MonitorPriority get priority; String? get groupId; List<String> get tags; bool get isPaused; DateTime get createdAt; DateTime get updatedAt; List<MaintenanceWindow> get maintenanceWindows; String? get notificationProfileId; String? get soundId; List<int>? get vibrationPattern; bool get bypassQuietHours; bool get repeatUntilAcknowledged; int? get degradedThresholdMs; int get sslExpiryWarningDays; int get domainExpiryWarningDays; String? get notes;/// Client-side derived / cached fields (not always from API).
 MonitorStatus get currentStatus; int? get lastResponseTimeMs; DateTime? get lastCheckedAt; DateTime? get nextCheckAt; double get uptimePercent24h;
/// Create a copy of Monitor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorCopyWith<Monitor> get copyWith => _$MonitorCopyWithImpl<Monitor>(this as Monitor, _$identity);

  /// Serializes this Monitor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Monitor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.monitorType, monitorType) || other.monitorType == monitorType)&&(identical(other.httpMethod, httpMethod) || other.httpMethod == httpMethod)&&const DeepCollectionEquality().equals(other.requestHeaders, requestHeaders)&&(identical(other.requestBody, requestBody) || other.requestBody == requestBody)&&(identical(other.basicAuth, basicAuth) || other.basicAuth == basicAuth)&&const DeepCollectionEquality().equals(other.expectedStatusCodes, expectedStatusCodes)&&(identical(other.keywordMustContain, keywordMustContain) || other.keywordMustContain == keywordMustContain)&&(identical(other.keywordMustNotContain, keywordMustNotContain) || other.keywordMustNotContain == keywordMustNotContain)&&(identical(other.timeoutSeconds, timeoutSeconds) || other.timeoutSeconds == timeoutSeconds)&&(identical(other.followRedirects, followRedirects) || other.followRedirects == followRedirects)&&(identical(other.verifySsl, verifySsl) || other.verifySsl == verifySsl)&&(identical(other.checkIntervalSeconds, checkIntervalSeconds) || other.checkIntervalSeconds == checkIntervalSeconds)&&(identical(other.retriesBeforeDown, retriesBeforeDown) || other.retriesBeforeDown == retriesBeforeDown)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.isPaused, isPaused) || other.isPaused == isPaused)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.maintenanceWindows, maintenanceWindows)&&(identical(other.notificationProfileId, notificationProfileId) || other.notificationProfileId == notificationProfileId)&&(identical(other.soundId, soundId) || other.soundId == soundId)&&const DeepCollectionEquality().equals(other.vibrationPattern, vibrationPattern)&&(identical(other.bypassQuietHours, bypassQuietHours) || other.bypassQuietHours == bypassQuietHours)&&(identical(other.repeatUntilAcknowledged, repeatUntilAcknowledged) || other.repeatUntilAcknowledged == repeatUntilAcknowledged)&&(identical(other.degradedThresholdMs, degradedThresholdMs) || other.degradedThresholdMs == degradedThresholdMs)&&(identical(other.sslExpiryWarningDays, sslExpiryWarningDays) || other.sslExpiryWarningDays == sslExpiryWarningDays)&&(identical(other.domainExpiryWarningDays, domainExpiryWarningDays) || other.domainExpiryWarningDays == domainExpiryWarningDays)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.currentStatus, currentStatus) || other.currentStatus == currentStatus)&&(identical(other.lastResponseTimeMs, lastResponseTimeMs) || other.lastResponseTimeMs == lastResponseTimeMs)&&(identical(other.lastCheckedAt, lastCheckedAt) || other.lastCheckedAt == lastCheckedAt)&&(identical(other.nextCheckAt, nextCheckAt) || other.nextCheckAt == nextCheckAt)&&(identical(other.uptimePercent24h, uptimePercent24h) || other.uptimePercent24h == uptimePercent24h));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,url,monitorType,httpMethod,const DeepCollectionEquality().hash(requestHeaders),requestBody,basicAuth,const DeepCollectionEquality().hash(expectedStatusCodes),keywordMustContain,keywordMustNotContain,timeoutSeconds,followRedirects,verifySsl,checkIntervalSeconds,retriesBeforeDown,priority,groupId,const DeepCollectionEquality().hash(tags),isPaused,createdAt,updatedAt,const DeepCollectionEquality().hash(maintenanceWindows),notificationProfileId,soundId,const DeepCollectionEquality().hash(vibrationPattern),bypassQuietHours,repeatUntilAcknowledged,degradedThresholdMs,sslExpiryWarningDays,domainExpiryWarningDays,notes,currentStatus,lastResponseTimeMs,lastCheckedAt,nextCheckAt,uptimePercent24h]);

@override
String toString() {
  return 'Monitor(id: $id, name: $name, url: $url, monitorType: $monitorType, httpMethod: $httpMethod, requestHeaders: $requestHeaders, requestBody: $requestBody, basicAuth: $basicAuth, expectedStatusCodes: $expectedStatusCodes, keywordMustContain: $keywordMustContain, keywordMustNotContain: $keywordMustNotContain, timeoutSeconds: $timeoutSeconds, followRedirects: $followRedirects, verifySsl: $verifySsl, checkIntervalSeconds: $checkIntervalSeconds, retriesBeforeDown: $retriesBeforeDown, priority: $priority, groupId: $groupId, tags: $tags, isPaused: $isPaused, createdAt: $createdAt, updatedAt: $updatedAt, maintenanceWindows: $maintenanceWindows, notificationProfileId: $notificationProfileId, soundId: $soundId, vibrationPattern: $vibrationPattern, bypassQuietHours: $bypassQuietHours, repeatUntilAcknowledged: $repeatUntilAcknowledged, degradedThresholdMs: $degradedThresholdMs, sslExpiryWarningDays: $sslExpiryWarningDays, domainExpiryWarningDays: $domainExpiryWarningDays, notes: $notes, currentStatus: $currentStatus, lastResponseTimeMs: $lastResponseTimeMs, lastCheckedAt: $lastCheckedAt, nextCheckAt: $nextCheckAt, uptimePercent24h: $uptimePercent24h)';
}


}

/// @nodoc
abstract mixin class $MonitorCopyWith<$Res>  {
  factory $MonitorCopyWith(Monitor value, $Res Function(Monitor) _then) = _$MonitorCopyWithImpl;
@useResult
$Res call({
 String id, String name, String url, MonitorType monitorType, HttpMethod httpMethod, Map<String, String> requestHeaders, String? requestBody, BasicAuthCredentials? basicAuth, List<int> expectedStatusCodes, String? keywordMustContain, String? keywordMustNotContain, int timeoutSeconds, bool followRedirects, bool verifySsl, int checkIntervalSeconds, int retriesBeforeDown, MonitorPriority priority, String? groupId, List<String> tags, bool isPaused, DateTime createdAt, DateTime updatedAt, List<MaintenanceWindow> maintenanceWindows, String? notificationProfileId, String? soundId, List<int>? vibrationPattern, bool bypassQuietHours, bool repeatUntilAcknowledged, int? degradedThresholdMs, int sslExpiryWarningDays, int domainExpiryWarningDays, String? notes, MonitorStatus currentStatus, int? lastResponseTimeMs, DateTime? lastCheckedAt, DateTime? nextCheckAt, double uptimePercent24h
});


$BasicAuthCredentialsCopyWith<$Res>? get basicAuth;

}
/// @nodoc
class _$MonitorCopyWithImpl<$Res>
    implements $MonitorCopyWith<$Res> {
  _$MonitorCopyWithImpl(this._self, this._then);

  final Monitor _self;
  final $Res Function(Monitor) _then;

/// Create a copy of Monitor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? url = null,Object? monitorType = null,Object? httpMethod = null,Object? requestHeaders = null,Object? requestBody = freezed,Object? basicAuth = freezed,Object? expectedStatusCodes = null,Object? keywordMustContain = freezed,Object? keywordMustNotContain = freezed,Object? timeoutSeconds = null,Object? followRedirects = null,Object? verifySsl = null,Object? checkIntervalSeconds = null,Object? retriesBeforeDown = null,Object? priority = null,Object? groupId = freezed,Object? tags = null,Object? isPaused = null,Object? createdAt = null,Object? updatedAt = null,Object? maintenanceWindows = null,Object? notificationProfileId = freezed,Object? soundId = freezed,Object? vibrationPattern = freezed,Object? bypassQuietHours = null,Object? repeatUntilAcknowledged = null,Object? degradedThresholdMs = freezed,Object? sslExpiryWarningDays = null,Object? domainExpiryWarningDays = null,Object? notes = freezed,Object? currentStatus = null,Object? lastResponseTimeMs = freezed,Object? lastCheckedAt = freezed,Object? nextCheckAt = freezed,Object? uptimePercent24h = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,monitorType: null == monitorType ? _self.monitorType : monitorType // ignore: cast_nullable_to_non_nullable
as MonitorType,httpMethod: null == httpMethod ? _self.httpMethod : httpMethod // ignore: cast_nullable_to_non_nullable
as HttpMethod,requestHeaders: null == requestHeaders ? _self.requestHeaders : requestHeaders // ignore: cast_nullable_to_non_nullable
as Map<String, String>,requestBody: freezed == requestBody ? _self.requestBody : requestBody // ignore: cast_nullable_to_non_nullable
as String?,basicAuth: freezed == basicAuth ? _self.basicAuth : basicAuth // ignore: cast_nullable_to_non_nullable
as BasicAuthCredentials?,expectedStatusCodes: null == expectedStatusCodes ? _self.expectedStatusCodes : expectedStatusCodes // ignore: cast_nullable_to_non_nullable
as List<int>,keywordMustContain: freezed == keywordMustContain ? _self.keywordMustContain : keywordMustContain // ignore: cast_nullable_to_non_nullable
as String?,keywordMustNotContain: freezed == keywordMustNotContain ? _self.keywordMustNotContain : keywordMustNotContain // ignore: cast_nullable_to_non_nullable
as String?,timeoutSeconds: null == timeoutSeconds ? _self.timeoutSeconds : timeoutSeconds // ignore: cast_nullable_to_non_nullable
as int,followRedirects: null == followRedirects ? _self.followRedirects : followRedirects // ignore: cast_nullable_to_non_nullable
as bool,verifySsl: null == verifySsl ? _self.verifySsl : verifySsl // ignore: cast_nullable_to_non_nullable
as bool,checkIntervalSeconds: null == checkIntervalSeconds ? _self.checkIntervalSeconds : checkIntervalSeconds // ignore: cast_nullable_to_non_nullable
as int,retriesBeforeDown: null == retriesBeforeDown ? _self.retriesBeforeDown : retriesBeforeDown // ignore: cast_nullable_to_non_nullable
as int,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as MonitorPriority,groupId: freezed == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,isPaused: null == isPaused ? _self.isPaused : isPaused // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,maintenanceWindows: null == maintenanceWindows ? _self.maintenanceWindows : maintenanceWindows // ignore: cast_nullable_to_non_nullable
as List<MaintenanceWindow>,notificationProfileId: freezed == notificationProfileId ? _self.notificationProfileId : notificationProfileId // ignore: cast_nullable_to_non_nullable
as String?,soundId: freezed == soundId ? _self.soundId : soundId // ignore: cast_nullable_to_non_nullable
as String?,vibrationPattern: freezed == vibrationPattern ? _self.vibrationPattern : vibrationPattern // ignore: cast_nullable_to_non_nullable
as List<int>?,bypassQuietHours: null == bypassQuietHours ? _self.bypassQuietHours : bypassQuietHours // ignore: cast_nullable_to_non_nullable
as bool,repeatUntilAcknowledged: null == repeatUntilAcknowledged ? _self.repeatUntilAcknowledged : repeatUntilAcknowledged // ignore: cast_nullable_to_non_nullable
as bool,degradedThresholdMs: freezed == degradedThresholdMs ? _self.degradedThresholdMs : degradedThresholdMs // ignore: cast_nullable_to_non_nullable
as int?,sslExpiryWarningDays: null == sslExpiryWarningDays ? _self.sslExpiryWarningDays : sslExpiryWarningDays // ignore: cast_nullable_to_non_nullable
as int,domainExpiryWarningDays: null == domainExpiryWarningDays ? _self.domainExpiryWarningDays : domainExpiryWarningDays // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,currentStatus: null == currentStatus ? _self.currentStatus : currentStatus // ignore: cast_nullable_to_non_nullable
as MonitorStatus,lastResponseTimeMs: freezed == lastResponseTimeMs ? _self.lastResponseTimeMs : lastResponseTimeMs // ignore: cast_nullable_to_non_nullable
as int?,lastCheckedAt: freezed == lastCheckedAt ? _self.lastCheckedAt : lastCheckedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,nextCheckAt: freezed == nextCheckAt ? _self.nextCheckAt : nextCheckAt // ignore: cast_nullable_to_non_nullable
as DateTime?,uptimePercent24h: null == uptimePercent24h ? _self.uptimePercent24h : uptimePercent24h // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of Monitor
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasicAuthCredentialsCopyWith<$Res>? get basicAuth {
    if (_self.basicAuth == null) {
    return null;
  }

  return $BasicAuthCredentialsCopyWith<$Res>(_self.basicAuth!, (value) {
    return _then(_self.copyWith(basicAuth: value));
  });
}
}


/// Adds pattern-matching-related methods to [Monitor].
extension MonitorPatterns on Monitor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Monitor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Monitor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Monitor value)  $default,){
final _that = this;
switch (_that) {
case _Monitor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Monitor value)?  $default,){
final _that = this;
switch (_that) {
case _Monitor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String url,  MonitorType monitorType,  HttpMethod httpMethod,  Map<String, String> requestHeaders,  String? requestBody,  BasicAuthCredentials? basicAuth,  List<int> expectedStatusCodes,  String? keywordMustContain,  String? keywordMustNotContain,  int timeoutSeconds,  bool followRedirects,  bool verifySsl,  int checkIntervalSeconds,  int retriesBeforeDown,  MonitorPriority priority,  String? groupId,  List<String> tags,  bool isPaused,  DateTime createdAt,  DateTime updatedAt,  List<MaintenanceWindow> maintenanceWindows,  String? notificationProfileId,  String? soundId,  List<int>? vibrationPattern,  bool bypassQuietHours,  bool repeatUntilAcknowledged,  int? degradedThresholdMs,  int sslExpiryWarningDays,  int domainExpiryWarningDays,  String? notes,  MonitorStatus currentStatus,  int? lastResponseTimeMs,  DateTime? lastCheckedAt,  DateTime? nextCheckAt,  double uptimePercent24h)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Monitor() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.monitorType,_that.httpMethod,_that.requestHeaders,_that.requestBody,_that.basicAuth,_that.expectedStatusCodes,_that.keywordMustContain,_that.keywordMustNotContain,_that.timeoutSeconds,_that.followRedirects,_that.verifySsl,_that.checkIntervalSeconds,_that.retriesBeforeDown,_that.priority,_that.groupId,_that.tags,_that.isPaused,_that.createdAt,_that.updatedAt,_that.maintenanceWindows,_that.notificationProfileId,_that.soundId,_that.vibrationPattern,_that.bypassQuietHours,_that.repeatUntilAcknowledged,_that.degradedThresholdMs,_that.sslExpiryWarningDays,_that.domainExpiryWarningDays,_that.notes,_that.currentStatus,_that.lastResponseTimeMs,_that.lastCheckedAt,_that.nextCheckAt,_that.uptimePercent24h);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String url,  MonitorType monitorType,  HttpMethod httpMethod,  Map<String, String> requestHeaders,  String? requestBody,  BasicAuthCredentials? basicAuth,  List<int> expectedStatusCodes,  String? keywordMustContain,  String? keywordMustNotContain,  int timeoutSeconds,  bool followRedirects,  bool verifySsl,  int checkIntervalSeconds,  int retriesBeforeDown,  MonitorPriority priority,  String? groupId,  List<String> tags,  bool isPaused,  DateTime createdAt,  DateTime updatedAt,  List<MaintenanceWindow> maintenanceWindows,  String? notificationProfileId,  String? soundId,  List<int>? vibrationPattern,  bool bypassQuietHours,  bool repeatUntilAcknowledged,  int? degradedThresholdMs,  int sslExpiryWarningDays,  int domainExpiryWarningDays,  String? notes,  MonitorStatus currentStatus,  int? lastResponseTimeMs,  DateTime? lastCheckedAt,  DateTime? nextCheckAt,  double uptimePercent24h)  $default,) {final _that = this;
switch (_that) {
case _Monitor():
return $default(_that.id,_that.name,_that.url,_that.monitorType,_that.httpMethod,_that.requestHeaders,_that.requestBody,_that.basicAuth,_that.expectedStatusCodes,_that.keywordMustContain,_that.keywordMustNotContain,_that.timeoutSeconds,_that.followRedirects,_that.verifySsl,_that.checkIntervalSeconds,_that.retriesBeforeDown,_that.priority,_that.groupId,_that.tags,_that.isPaused,_that.createdAt,_that.updatedAt,_that.maintenanceWindows,_that.notificationProfileId,_that.soundId,_that.vibrationPattern,_that.bypassQuietHours,_that.repeatUntilAcknowledged,_that.degradedThresholdMs,_that.sslExpiryWarningDays,_that.domainExpiryWarningDays,_that.notes,_that.currentStatus,_that.lastResponseTimeMs,_that.lastCheckedAt,_that.nextCheckAt,_that.uptimePercent24h);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String url,  MonitorType monitorType,  HttpMethod httpMethod,  Map<String, String> requestHeaders,  String? requestBody,  BasicAuthCredentials? basicAuth,  List<int> expectedStatusCodes,  String? keywordMustContain,  String? keywordMustNotContain,  int timeoutSeconds,  bool followRedirects,  bool verifySsl,  int checkIntervalSeconds,  int retriesBeforeDown,  MonitorPriority priority,  String? groupId,  List<String> tags,  bool isPaused,  DateTime createdAt,  DateTime updatedAt,  List<MaintenanceWindow> maintenanceWindows,  String? notificationProfileId,  String? soundId,  List<int>? vibrationPattern,  bool bypassQuietHours,  bool repeatUntilAcknowledged,  int? degradedThresholdMs,  int sslExpiryWarningDays,  int domainExpiryWarningDays,  String? notes,  MonitorStatus currentStatus,  int? lastResponseTimeMs,  DateTime? lastCheckedAt,  DateTime? nextCheckAt,  double uptimePercent24h)?  $default,) {final _that = this;
switch (_that) {
case _Monitor() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.monitorType,_that.httpMethod,_that.requestHeaders,_that.requestBody,_that.basicAuth,_that.expectedStatusCodes,_that.keywordMustContain,_that.keywordMustNotContain,_that.timeoutSeconds,_that.followRedirects,_that.verifySsl,_that.checkIntervalSeconds,_that.retriesBeforeDown,_that.priority,_that.groupId,_that.tags,_that.isPaused,_that.createdAt,_that.updatedAt,_that.maintenanceWindows,_that.notificationProfileId,_that.soundId,_that.vibrationPattern,_that.bypassQuietHours,_that.repeatUntilAcknowledged,_that.degradedThresholdMs,_that.sslExpiryWarningDays,_that.domainExpiryWarningDays,_that.notes,_that.currentStatus,_that.lastResponseTimeMs,_that.lastCheckedAt,_that.nextCheckAt,_that.uptimePercent24h);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Monitor implements Monitor {
  const _Monitor({required this.id, required this.name, required this.url, required this.monitorType, this.httpMethod = HttpMethod.get, final  Map<String, String> requestHeaders = const <String, String>{}, this.requestBody, this.basicAuth, final  List<int> expectedStatusCodes = const <int>[200, 201, 204], this.keywordMustContain, this.keywordMustNotContain, this.timeoutSeconds = 30, this.followRedirects = true, this.verifySsl = true, this.checkIntervalSeconds = 60, this.retriesBeforeDown = 2, this.priority = MonitorPriority.normal, this.groupId, final  List<String> tags = const <String>[], this.isPaused = false, required this.createdAt, required this.updatedAt, final  List<MaintenanceWindow> maintenanceWindows = const <MaintenanceWindow>[], this.notificationProfileId, this.soundId, final  List<int>? vibrationPattern, this.bypassQuietHours = false, this.repeatUntilAcknowledged = false, this.degradedThresholdMs, this.sslExpiryWarningDays = 30, this.domainExpiryWarningDays = 30, this.notes, this.currentStatus = MonitorStatus.unknown, this.lastResponseTimeMs, this.lastCheckedAt, this.nextCheckAt, this.uptimePercent24h = 100.0}): _requestHeaders = requestHeaders,_expectedStatusCodes = expectedStatusCodes,_tags = tags,_maintenanceWindows = maintenanceWindows,_vibrationPattern = vibrationPattern;
  factory _Monitor.fromJson(Map<String, dynamic> json) => _$MonitorFromJson(json);

@override final  String id;
@override final  String name;
@override final  String url;
@override final  MonitorType monitorType;
@override@JsonKey() final  HttpMethod httpMethod;
 final  Map<String, String> _requestHeaders;
@override@JsonKey() Map<String, String> get requestHeaders {
  if (_requestHeaders is EqualUnmodifiableMapView) return _requestHeaders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_requestHeaders);
}

@override final  String? requestBody;
@override final  BasicAuthCredentials? basicAuth;
 final  List<int> _expectedStatusCodes;
@override@JsonKey() List<int> get expectedStatusCodes {
  if (_expectedStatusCodes is EqualUnmodifiableListView) return _expectedStatusCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expectedStatusCodes);
}

@override final  String? keywordMustContain;
@override final  String? keywordMustNotContain;
@override@JsonKey() final  int timeoutSeconds;
@override@JsonKey() final  bool followRedirects;
@override@JsonKey() final  bool verifySsl;
@override@JsonKey() final  int checkIntervalSeconds;
@override@JsonKey() final  int retriesBeforeDown;
@override@JsonKey() final  MonitorPriority priority;
@override final  String? groupId;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  bool isPaused;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
 final  List<MaintenanceWindow> _maintenanceWindows;
@override@JsonKey() List<MaintenanceWindow> get maintenanceWindows {
  if (_maintenanceWindows is EqualUnmodifiableListView) return _maintenanceWindows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_maintenanceWindows);
}

@override final  String? notificationProfileId;
@override final  String? soundId;
 final  List<int>? _vibrationPattern;
@override List<int>? get vibrationPattern {
  final value = _vibrationPattern;
  if (value == null) return null;
  if (_vibrationPattern is EqualUnmodifiableListView) return _vibrationPattern;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  bool bypassQuietHours;
@override@JsonKey() final  bool repeatUntilAcknowledged;
@override final  int? degradedThresholdMs;
@override@JsonKey() final  int sslExpiryWarningDays;
@override@JsonKey() final  int domainExpiryWarningDays;
@override final  String? notes;
/// Client-side derived / cached fields (not always from API).
@override@JsonKey() final  MonitorStatus currentStatus;
@override final  int? lastResponseTimeMs;
@override final  DateTime? lastCheckedAt;
@override final  DateTime? nextCheckAt;
@override@JsonKey() final  double uptimePercent24h;

/// Create a copy of Monitor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonitorCopyWith<_Monitor> get copyWith => __$MonitorCopyWithImpl<_Monitor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonitorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Monitor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.monitorType, monitorType) || other.monitorType == monitorType)&&(identical(other.httpMethod, httpMethod) || other.httpMethod == httpMethod)&&const DeepCollectionEquality().equals(other._requestHeaders, _requestHeaders)&&(identical(other.requestBody, requestBody) || other.requestBody == requestBody)&&(identical(other.basicAuth, basicAuth) || other.basicAuth == basicAuth)&&const DeepCollectionEquality().equals(other._expectedStatusCodes, _expectedStatusCodes)&&(identical(other.keywordMustContain, keywordMustContain) || other.keywordMustContain == keywordMustContain)&&(identical(other.keywordMustNotContain, keywordMustNotContain) || other.keywordMustNotContain == keywordMustNotContain)&&(identical(other.timeoutSeconds, timeoutSeconds) || other.timeoutSeconds == timeoutSeconds)&&(identical(other.followRedirects, followRedirects) || other.followRedirects == followRedirects)&&(identical(other.verifySsl, verifySsl) || other.verifySsl == verifySsl)&&(identical(other.checkIntervalSeconds, checkIntervalSeconds) || other.checkIntervalSeconds == checkIntervalSeconds)&&(identical(other.retriesBeforeDown, retriesBeforeDown) || other.retriesBeforeDown == retriesBeforeDown)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.isPaused, isPaused) || other.isPaused == isPaused)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other._maintenanceWindows, _maintenanceWindows)&&(identical(other.notificationProfileId, notificationProfileId) || other.notificationProfileId == notificationProfileId)&&(identical(other.soundId, soundId) || other.soundId == soundId)&&const DeepCollectionEquality().equals(other._vibrationPattern, _vibrationPattern)&&(identical(other.bypassQuietHours, bypassQuietHours) || other.bypassQuietHours == bypassQuietHours)&&(identical(other.repeatUntilAcknowledged, repeatUntilAcknowledged) || other.repeatUntilAcknowledged == repeatUntilAcknowledged)&&(identical(other.degradedThresholdMs, degradedThresholdMs) || other.degradedThresholdMs == degradedThresholdMs)&&(identical(other.sslExpiryWarningDays, sslExpiryWarningDays) || other.sslExpiryWarningDays == sslExpiryWarningDays)&&(identical(other.domainExpiryWarningDays, domainExpiryWarningDays) || other.domainExpiryWarningDays == domainExpiryWarningDays)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.currentStatus, currentStatus) || other.currentStatus == currentStatus)&&(identical(other.lastResponseTimeMs, lastResponseTimeMs) || other.lastResponseTimeMs == lastResponseTimeMs)&&(identical(other.lastCheckedAt, lastCheckedAt) || other.lastCheckedAt == lastCheckedAt)&&(identical(other.nextCheckAt, nextCheckAt) || other.nextCheckAt == nextCheckAt)&&(identical(other.uptimePercent24h, uptimePercent24h) || other.uptimePercent24h == uptimePercent24h));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,url,monitorType,httpMethod,const DeepCollectionEquality().hash(_requestHeaders),requestBody,basicAuth,const DeepCollectionEquality().hash(_expectedStatusCodes),keywordMustContain,keywordMustNotContain,timeoutSeconds,followRedirects,verifySsl,checkIntervalSeconds,retriesBeforeDown,priority,groupId,const DeepCollectionEquality().hash(_tags),isPaused,createdAt,updatedAt,const DeepCollectionEquality().hash(_maintenanceWindows),notificationProfileId,soundId,const DeepCollectionEquality().hash(_vibrationPattern),bypassQuietHours,repeatUntilAcknowledged,degradedThresholdMs,sslExpiryWarningDays,domainExpiryWarningDays,notes,currentStatus,lastResponseTimeMs,lastCheckedAt,nextCheckAt,uptimePercent24h]);

@override
String toString() {
  return 'Monitor(id: $id, name: $name, url: $url, monitorType: $monitorType, httpMethod: $httpMethod, requestHeaders: $requestHeaders, requestBody: $requestBody, basicAuth: $basicAuth, expectedStatusCodes: $expectedStatusCodes, keywordMustContain: $keywordMustContain, keywordMustNotContain: $keywordMustNotContain, timeoutSeconds: $timeoutSeconds, followRedirects: $followRedirects, verifySsl: $verifySsl, checkIntervalSeconds: $checkIntervalSeconds, retriesBeforeDown: $retriesBeforeDown, priority: $priority, groupId: $groupId, tags: $tags, isPaused: $isPaused, createdAt: $createdAt, updatedAt: $updatedAt, maintenanceWindows: $maintenanceWindows, notificationProfileId: $notificationProfileId, soundId: $soundId, vibrationPattern: $vibrationPattern, bypassQuietHours: $bypassQuietHours, repeatUntilAcknowledged: $repeatUntilAcknowledged, degradedThresholdMs: $degradedThresholdMs, sslExpiryWarningDays: $sslExpiryWarningDays, domainExpiryWarningDays: $domainExpiryWarningDays, notes: $notes, currentStatus: $currentStatus, lastResponseTimeMs: $lastResponseTimeMs, lastCheckedAt: $lastCheckedAt, nextCheckAt: $nextCheckAt, uptimePercent24h: $uptimePercent24h)';
}


}

/// @nodoc
abstract mixin class _$MonitorCopyWith<$Res> implements $MonitorCopyWith<$Res> {
  factory _$MonitorCopyWith(_Monitor value, $Res Function(_Monitor) _then) = __$MonitorCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String url, MonitorType monitorType, HttpMethod httpMethod, Map<String, String> requestHeaders, String? requestBody, BasicAuthCredentials? basicAuth, List<int> expectedStatusCodes, String? keywordMustContain, String? keywordMustNotContain, int timeoutSeconds, bool followRedirects, bool verifySsl, int checkIntervalSeconds, int retriesBeforeDown, MonitorPriority priority, String? groupId, List<String> tags, bool isPaused, DateTime createdAt, DateTime updatedAt, List<MaintenanceWindow> maintenanceWindows, String? notificationProfileId, String? soundId, List<int>? vibrationPattern, bool bypassQuietHours, bool repeatUntilAcknowledged, int? degradedThresholdMs, int sslExpiryWarningDays, int domainExpiryWarningDays, String? notes, MonitorStatus currentStatus, int? lastResponseTimeMs, DateTime? lastCheckedAt, DateTime? nextCheckAt, double uptimePercent24h
});


@override $BasicAuthCredentialsCopyWith<$Res>? get basicAuth;

}
/// @nodoc
class __$MonitorCopyWithImpl<$Res>
    implements _$MonitorCopyWith<$Res> {
  __$MonitorCopyWithImpl(this._self, this._then);

  final _Monitor _self;
  final $Res Function(_Monitor) _then;

/// Create a copy of Monitor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? url = null,Object? monitorType = null,Object? httpMethod = null,Object? requestHeaders = null,Object? requestBody = freezed,Object? basicAuth = freezed,Object? expectedStatusCodes = null,Object? keywordMustContain = freezed,Object? keywordMustNotContain = freezed,Object? timeoutSeconds = null,Object? followRedirects = null,Object? verifySsl = null,Object? checkIntervalSeconds = null,Object? retriesBeforeDown = null,Object? priority = null,Object? groupId = freezed,Object? tags = null,Object? isPaused = null,Object? createdAt = null,Object? updatedAt = null,Object? maintenanceWindows = null,Object? notificationProfileId = freezed,Object? soundId = freezed,Object? vibrationPattern = freezed,Object? bypassQuietHours = null,Object? repeatUntilAcknowledged = null,Object? degradedThresholdMs = freezed,Object? sslExpiryWarningDays = null,Object? domainExpiryWarningDays = null,Object? notes = freezed,Object? currentStatus = null,Object? lastResponseTimeMs = freezed,Object? lastCheckedAt = freezed,Object? nextCheckAt = freezed,Object? uptimePercent24h = null,}) {
  return _then(_Monitor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,monitorType: null == monitorType ? _self.monitorType : monitorType // ignore: cast_nullable_to_non_nullable
as MonitorType,httpMethod: null == httpMethod ? _self.httpMethod : httpMethod // ignore: cast_nullable_to_non_nullable
as HttpMethod,requestHeaders: null == requestHeaders ? _self._requestHeaders : requestHeaders // ignore: cast_nullable_to_non_nullable
as Map<String, String>,requestBody: freezed == requestBody ? _self.requestBody : requestBody // ignore: cast_nullable_to_non_nullable
as String?,basicAuth: freezed == basicAuth ? _self.basicAuth : basicAuth // ignore: cast_nullable_to_non_nullable
as BasicAuthCredentials?,expectedStatusCodes: null == expectedStatusCodes ? _self._expectedStatusCodes : expectedStatusCodes // ignore: cast_nullable_to_non_nullable
as List<int>,keywordMustContain: freezed == keywordMustContain ? _self.keywordMustContain : keywordMustContain // ignore: cast_nullable_to_non_nullable
as String?,keywordMustNotContain: freezed == keywordMustNotContain ? _self.keywordMustNotContain : keywordMustNotContain // ignore: cast_nullable_to_non_nullable
as String?,timeoutSeconds: null == timeoutSeconds ? _self.timeoutSeconds : timeoutSeconds // ignore: cast_nullable_to_non_nullable
as int,followRedirects: null == followRedirects ? _self.followRedirects : followRedirects // ignore: cast_nullable_to_non_nullable
as bool,verifySsl: null == verifySsl ? _self.verifySsl : verifySsl // ignore: cast_nullable_to_non_nullable
as bool,checkIntervalSeconds: null == checkIntervalSeconds ? _self.checkIntervalSeconds : checkIntervalSeconds // ignore: cast_nullable_to_non_nullable
as int,retriesBeforeDown: null == retriesBeforeDown ? _self.retriesBeforeDown : retriesBeforeDown // ignore: cast_nullable_to_non_nullable
as int,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as MonitorPriority,groupId: freezed == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,isPaused: null == isPaused ? _self.isPaused : isPaused // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,maintenanceWindows: null == maintenanceWindows ? _self._maintenanceWindows : maintenanceWindows // ignore: cast_nullable_to_non_nullable
as List<MaintenanceWindow>,notificationProfileId: freezed == notificationProfileId ? _self.notificationProfileId : notificationProfileId // ignore: cast_nullable_to_non_nullable
as String?,soundId: freezed == soundId ? _self.soundId : soundId // ignore: cast_nullable_to_non_nullable
as String?,vibrationPattern: freezed == vibrationPattern ? _self._vibrationPattern : vibrationPattern // ignore: cast_nullable_to_non_nullable
as List<int>?,bypassQuietHours: null == bypassQuietHours ? _self.bypassQuietHours : bypassQuietHours // ignore: cast_nullable_to_non_nullable
as bool,repeatUntilAcknowledged: null == repeatUntilAcknowledged ? _self.repeatUntilAcknowledged : repeatUntilAcknowledged // ignore: cast_nullable_to_non_nullable
as bool,degradedThresholdMs: freezed == degradedThresholdMs ? _self.degradedThresholdMs : degradedThresholdMs // ignore: cast_nullable_to_non_nullable
as int?,sslExpiryWarningDays: null == sslExpiryWarningDays ? _self.sslExpiryWarningDays : sslExpiryWarningDays // ignore: cast_nullable_to_non_nullable
as int,domainExpiryWarningDays: null == domainExpiryWarningDays ? _self.domainExpiryWarningDays : domainExpiryWarningDays // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,currentStatus: null == currentStatus ? _self.currentStatus : currentStatus // ignore: cast_nullable_to_non_nullable
as MonitorStatus,lastResponseTimeMs: freezed == lastResponseTimeMs ? _self.lastResponseTimeMs : lastResponseTimeMs // ignore: cast_nullable_to_non_nullable
as int?,lastCheckedAt: freezed == lastCheckedAt ? _self.lastCheckedAt : lastCheckedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,nextCheckAt: freezed == nextCheckAt ? _self.nextCheckAt : nextCheckAt // ignore: cast_nullable_to_non_nullable
as DateTime?,uptimePercent24h: null == uptimePercent24h ? _self.uptimePercent24h : uptimePercent24h // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of Monitor
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasicAuthCredentialsCopyWith<$Res>? get basicAuth {
    if (_self.basicAuth == null) {
    return null;
  }

  return $BasicAuthCredentialsCopyWith<$Res>(_self.basicAuth!, (value) {
    return _then(_self.copyWith(basicAuth: value));
  });
}
}

// dart format on
