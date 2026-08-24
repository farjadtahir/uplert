// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuietHours {

 bool get enabled;/// Minutes from midnight local to quiet-hours timezone.
 int get startMinutes; int get endMinutes; String get timezone;
/// Create a copy of QuietHours
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuietHoursCopyWith<QuietHours> get copyWith => _$QuietHoursCopyWithImpl<QuietHours>(this as QuietHours, _$identity);

  /// Serializes this QuietHours to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuietHours&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.startMinutes, startMinutes) || other.startMinutes == startMinutes)&&(identical(other.endMinutes, endMinutes) || other.endMinutes == endMinutes)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,startMinutes,endMinutes,timezone);

@override
String toString() {
  return 'QuietHours(enabled: $enabled, startMinutes: $startMinutes, endMinutes: $endMinutes, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class $QuietHoursCopyWith<$Res>  {
  factory $QuietHoursCopyWith(QuietHours value, $Res Function(QuietHours) _then) = _$QuietHoursCopyWithImpl;
@useResult
$Res call({
 bool enabled, int startMinutes, int endMinutes, String timezone
});




}
/// @nodoc
class _$QuietHoursCopyWithImpl<$Res>
    implements $QuietHoursCopyWith<$Res> {
  _$QuietHoursCopyWithImpl(this._self, this._then);

  final QuietHours _self;
  final $Res Function(QuietHours) _then;

/// Create a copy of QuietHours
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? startMinutes = null,Object? endMinutes = null,Object? timezone = null,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,startMinutes: null == startMinutes ? _self.startMinutes : startMinutes // ignore: cast_nullable_to_non_nullable
as int,endMinutes: null == endMinutes ? _self.endMinutes : endMinutes // ignore: cast_nullable_to_non_nullable
as int,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [QuietHours].
extension QuietHoursPatterns on QuietHours {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuietHours value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuietHours() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuietHours value)  $default,){
final _that = this;
switch (_that) {
case _QuietHours():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuietHours value)?  $default,){
final _that = this;
switch (_that) {
case _QuietHours() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  int startMinutes,  int endMinutes,  String timezone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuietHours() when $default != null:
return $default(_that.enabled,_that.startMinutes,_that.endMinutes,_that.timezone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  int startMinutes,  int endMinutes,  String timezone)  $default,) {final _that = this;
switch (_that) {
case _QuietHours():
return $default(_that.enabled,_that.startMinutes,_that.endMinutes,_that.timezone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  int startMinutes,  int endMinutes,  String timezone)?  $default,) {final _that = this;
switch (_that) {
case _QuietHours() when $default != null:
return $default(_that.enabled,_that.startMinutes,_that.endMinutes,_that.timezone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuietHours implements QuietHours {
  const _QuietHours({this.enabled = false, this.startMinutes = 22 * 60, this.endMinutes = 7 * 60, this.timezone = 'UTC'});
  factory _QuietHours.fromJson(Map<String, dynamic> json) => _$QuietHoursFromJson(json);

@override@JsonKey() final  bool enabled;
/// Minutes from midnight local to quiet-hours timezone.
@override@JsonKey() final  int startMinutes;
@override@JsonKey() final  int endMinutes;
@override@JsonKey() final  String timezone;

/// Create a copy of QuietHours
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuietHoursCopyWith<_QuietHours> get copyWith => __$QuietHoursCopyWithImpl<_QuietHours>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuietHoursToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuietHours&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.startMinutes, startMinutes) || other.startMinutes == startMinutes)&&(identical(other.endMinutes, endMinutes) || other.endMinutes == endMinutes)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,startMinutes,endMinutes,timezone);

@override
String toString() {
  return 'QuietHours(enabled: $enabled, startMinutes: $startMinutes, endMinutes: $endMinutes, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class _$QuietHoursCopyWith<$Res> implements $QuietHoursCopyWith<$Res> {
  factory _$QuietHoursCopyWith(_QuietHours value, $Res Function(_QuietHours) _then) = __$QuietHoursCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, int startMinutes, int endMinutes, String timezone
});




}
/// @nodoc
class __$QuietHoursCopyWithImpl<$Res>
    implements _$QuietHoursCopyWith<$Res> {
  __$QuietHoursCopyWithImpl(this._self, this._then);

  final _QuietHours _self;
  final $Res Function(_QuietHours) _then;

/// Create a copy of QuietHours
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? startMinutes = null,Object? endMinutes = null,Object? timezone = null,}) {
  return _then(_QuietHours(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,startMinutes: null == startMinutes ? _self.startMinutes : startMinutes // ignore: cast_nullable_to_non_nullable
as int,endMinutes: null == endMinutes ? _self.endMinutes : endMinutes // ignore: cast_nullable_to_non_nullable
as int,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UserSettings {

 ThemePreference get themePreference; bool get amoledBlack; int? get accentColour; bool get useDynamicColour; ListDensity get listDensity; ChartStyle get chartStyle; bool get showGridLines; TimeFormat get timeFormat; String get timezone; int get firstDayOfWeek; bool get masterMute; DateTime? get masterMuteUntil; QuietHours? get quietHours; Map<String, String> get defaultSoundByPriority; bool get inAppBanners; bool get passcodeEnabled; int get passcodeLength; bool get biometricUnlockEnabled; AutoLockTiming get autoLockTiming; bool get obscureAppSwitcher; bool get blockScreenshotsAndroid; bool get wipeAfterTenFailedAttempts; int get foregroundRefreshSeconds; int get cacheRetentionDays; bool get certificatePinningEnabled;
/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<UserSettings> get copyWith => _$UserSettingsCopyWithImpl<UserSettings>(this as UserSettings, _$identity);

  /// Serializes this UserSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSettings&&(identical(other.themePreference, themePreference) || other.themePreference == themePreference)&&(identical(other.amoledBlack, amoledBlack) || other.amoledBlack == amoledBlack)&&(identical(other.accentColour, accentColour) || other.accentColour == accentColour)&&(identical(other.useDynamicColour, useDynamicColour) || other.useDynamicColour == useDynamicColour)&&(identical(other.listDensity, listDensity) || other.listDensity == listDensity)&&(identical(other.chartStyle, chartStyle) || other.chartStyle == chartStyle)&&(identical(other.showGridLines, showGridLines) || other.showGridLines == showGridLines)&&(identical(other.timeFormat, timeFormat) || other.timeFormat == timeFormat)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.firstDayOfWeek, firstDayOfWeek) || other.firstDayOfWeek == firstDayOfWeek)&&(identical(other.masterMute, masterMute) || other.masterMute == masterMute)&&(identical(other.masterMuteUntil, masterMuteUntil) || other.masterMuteUntil == masterMuteUntil)&&(identical(other.quietHours, quietHours) || other.quietHours == quietHours)&&const DeepCollectionEquality().equals(other.defaultSoundByPriority, defaultSoundByPriority)&&(identical(other.inAppBanners, inAppBanners) || other.inAppBanners == inAppBanners)&&(identical(other.passcodeEnabled, passcodeEnabled) || other.passcodeEnabled == passcodeEnabled)&&(identical(other.passcodeLength, passcodeLength) || other.passcodeLength == passcodeLength)&&(identical(other.biometricUnlockEnabled, biometricUnlockEnabled) || other.biometricUnlockEnabled == biometricUnlockEnabled)&&(identical(other.autoLockTiming, autoLockTiming) || other.autoLockTiming == autoLockTiming)&&(identical(other.obscureAppSwitcher, obscureAppSwitcher) || other.obscureAppSwitcher == obscureAppSwitcher)&&(identical(other.blockScreenshotsAndroid, blockScreenshotsAndroid) || other.blockScreenshotsAndroid == blockScreenshotsAndroid)&&(identical(other.wipeAfterTenFailedAttempts, wipeAfterTenFailedAttempts) || other.wipeAfterTenFailedAttempts == wipeAfterTenFailedAttempts)&&(identical(other.foregroundRefreshSeconds, foregroundRefreshSeconds) || other.foregroundRefreshSeconds == foregroundRefreshSeconds)&&(identical(other.cacheRetentionDays, cacheRetentionDays) || other.cacheRetentionDays == cacheRetentionDays)&&(identical(other.certificatePinningEnabled, certificatePinningEnabled) || other.certificatePinningEnabled == certificatePinningEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,themePreference,amoledBlack,accentColour,useDynamicColour,listDensity,chartStyle,showGridLines,timeFormat,timezone,firstDayOfWeek,masterMute,masterMuteUntil,quietHours,const DeepCollectionEquality().hash(defaultSoundByPriority),inAppBanners,passcodeEnabled,passcodeLength,biometricUnlockEnabled,autoLockTiming,obscureAppSwitcher,blockScreenshotsAndroid,wipeAfterTenFailedAttempts,foregroundRefreshSeconds,cacheRetentionDays,certificatePinningEnabled]);

@override
String toString() {
  return 'UserSettings(themePreference: $themePreference, amoledBlack: $amoledBlack, accentColour: $accentColour, useDynamicColour: $useDynamicColour, listDensity: $listDensity, chartStyle: $chartStyle, showGridLines: $showGridLines, timeFormat: $timeFormat, timezone: $timezone, firstDayOfWeek: $firstDayOfWeek, masterMute: $masterMute, masterMuteUntil: $masterMuteUntil, quietHours: $quietHours, defaultSoundByPriority: $defaultSoundByPriority, inAppBanners: $inAppBanners, passcodeEnabled: $passcodeEnabled, passcodeLength: $passcodeLength, biometricUnlockEnabled: $biometricUnlockEnabled, autoLockTiming: $autoLockTiming, obscureAppSwitcher: $obscureAppSwitcher, blockScreenshotsAndroid: $blockScreenshotsAndroid, wipeAfterTenFailedAttempts: $wipeAfterTenFailedAttempts, foregroundRefreshSeconds: $foregroundRefreshSeconds, cacheRetentionDays: $cacheRetentionDays, certificatePinningEnabled: $certificatePinningEnabled)';
}


}

/// @nodoc
abstract mixin class $UserSettingsCopyWith<$Res>  {
  factory $UserSettingsCopyWith(UserSettings value, $Res Function(UserSettings) _then) = _$UserSettingsCopyWithImpl;
@useResult
$Res call({
 ThemePreference themePreference, bool amoledBlack, int? accentColour, bool useDynamicColour, ListDensity listDensity, ChartStyle chartStyle, bool showGridLines, TimeFormat timeFormat, String timezone, int firstDayOfWeek, bool masterMute, DateTime? masterMuteUntil, QuietHours? quietHours, Map<String, String> defaultSoundByPriority, bool inAppBanners, bool passcodeEnabled, int passcodeLength, bool biometricUnlockEnabled, AutoLockTiming autoLockTiming, bool obscureAppSwitcher, bool blockScreenshotsAndroid, bool wipeAfterTenFailedAttempts, int foregroundRefreshSeconds, int cacheRetentionDays, bool certificatePinningEnabled
});


$QuietHoursCopyWith<$Res>? get quietHours;

}
/// @nodoc
class _$UserSettingsCopyWithImpl<$Res>
    implements $UserSettingsCopyWith<$Res> {
  _$UserSettingsCopyWithImpl(this._self, this._then);

  final UserSettings _self;
  final $Res Function(UserSettings) _then;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themePreference = null,Object? amoledBlack = null,Object? accentColour = freezed,Object? useDynamicColour = null,Object? listDensity = null,Object? chartStyle = null,Object? showGridLines = null,Object? timeFormat = null,Object? timezone = null,Object? firstDayOfWeek = null,Object? masterMute = null,Object? masterMuteUntil = freezed,Object? quietHours = freezed,Object? defaultSoundByPriority = null,Object? inAppBanners = null,Object? passcodeEnabled = null,Object? passcodeLength = null,Object? biometricUnlockEnabled = null,Object? autoLockTiming = null,Object? obscureAppSwitcher = null,Object? blockScreenshotsAndroid = null,Object? wipeAfterTenFailedAttempts = null,Object? foregroundRefreshSeconds = null,Object? cacheRetentionDays = null,Object? certificatePinningEnabled = null,}) {
  return _then(_self.copyWith(
themePreference: null == themePreference ? _self.themePreference : themePreference // ignore: cast_nullable_to_non_nullable
as ThemePreference,amoledBlack: null == amoledBlack ? _self.amoledBlack : amoledBlack // ignore: cast_nullable_to_non_nullable
as bool,accentColour: freezed == accentColour ? _self.accentColour : accentColour // ignore: cast_nullable_to_non_nullable
as int?,useDynamicColour: null == useDynamicColour ? _self.useDynamicColour : useDynamicColour // ignore: cast_nullable_to_non_nullable
as bool,listDensity: null == listDensity ? _self.listDensity : listDensity // ignore: cast_nullable_to_non_nullable
as ListDensity,chartStyle: null == chartStyle ? _self.chartStyle : chartStyle // ignore: cast_nullable_to_non_nullable
as ChartStyle,showGridLines: null == showGridLines ? _self.showGridLines : showGridLines // ignore: cast_nullable_to_non_nullable
as bool,timeFormat: null == timeFormat ? _self.timeFormat : timeFormat // ignore: cast_nullable_to_non_nullable
as TimeFormat,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,firstDayOfWeek: null == firstDayOfWeek ? _self.firstDayOfWeek : firstDayOfWeek // ignore: cast_nullable_to_non_nullable
as int,masterMute: null == masterMute ? _self.masterMute : masterMute // ignore: cast_nullable_to_non_nullable
as bool,masterMuteUntil: freezed == masterMuteUntil ? _self.masterMuteUntil : masterMuteUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,quietHours: freezed == quietHours ? _self.quietHours : quietHours // ignore: cast_nullable_to_non_nullable
as QuietHours?,defaultSoundByPriority: null == defaultSoundByPriority ? _self.defaultSoundByPriority : defaultSoundByPriority // ignore: cast_nullable_to_non_nullable
as Map<String, String>,inAppBanners: null == inAppBanners ? _self.inAppBanners : inAppBanners // ignore: cast_nullable_to_non_nullable
as bool,passcodeEnabled: null == passcodeEnabled ? _self.passcodeEnabled : passcodeEnabled // ignore: cast_nullable_to_non_nullable
as bool,passcodeLength: null == passcodeLength ? _self.passcodeLength : passcodeLength // ignore: cast_nullable_to_non_nullable
as int,biometricUnlockEnabled: null == biometricUnlockEnabled ? _self.biometricUnlockEnabled : biometricUnlockEnabled // ignore: cast_nullable_to_non_nullable
as bool,autoLockTiming: null == autoLockTiming ? _self.autoLockTiming : autoLockTiming // ignore: cast_nullable_to_non_nullable
as AutoLockTiming,obscureAppSwitcher: null == obscureAppSwitcher ? _self.obscureAppSwitcher : obscureAppSwitcher // ignore: cast_nullable_to_non_nullable
as bool,blockScreenshotsAndroid: null == blockScreenshotsAndroid ? _self.blockScreenshotsAndroid : blockScreenshotsAndroid // ignore: cast_nullable_to_non_nullable
as bool,wipeAfterTenFailedAttempts: null == wipeAfterTenFailedAttempts ? _self.wipeAfterTenFailedAttempts : wipeAfterTenFailedAttempts // ignore: cast_nullable_to_non_nullable
as bool,foregroundRefreshSeconds: null == foregroundRefreshSeconds ? _self.foregroundRefreshSeconds : foregroundRefreshSeconds // ignore: cast_nullable_to_non_nullable
as int,cacheRetentionDays: null == cacheRetentionDays ? _self.cacheRetentionDays : cacheRetentionDays // ignore: cast_nullable_to_non_nullable
as int,certificatePinningEnabled: null == certificatePinningEnabled ? _self.certificatePinningEnabled : certificatePinningEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuietHoursCopyWith<$Res>? get quietHours {
    if (_self.quietHours == null) {
    return null;
  }

  return $QuietHoursCopyWith<$Res>(_self.quietHours!, (value) {
    return _then(_self.copyWith(quietHours: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserSettings].
extension UserSettingsPatterns on UserSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSettings value)  $default,){
final _that = this;
switch (_that) {
case _UserSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSettings value)?  $default,){
final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ThemePreference themePreference,  bool amoledBlack,  int? accentColour,  bool useDynamicColour,  ListDensity listDensity,  ChartStyle chartStyle,  bool showGridLines,  TimeFormat timeFormat,  String timezone,  int firstDayOfWeek,  bool masterMute,  DateTime? masterMuteUntil,  QuietHours? quietHours,  Map<String, String> defaultSoundByPriority,  bool inAppBanners,  bool passcodeEnabled,  int passcodeLength,  bool biometricUnlockEnabled,  AutoLockTiming autoLockTiming,  bool obscureAppSwitcher,  bool blockScreenshotsAndroid,  bool wipeAfterTenFailedAttempts,  int foregroundRefreshSeconds,  int cacheRetentionDays,  bool certificatePinningEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that.themePreference,_that.amoledBlack,_that.accentColour,_that.useDynamicColour,_that.listDensity,_that.chartStyle,_that.showGridLines,_that.timeFormat,_that.timezone,_that.firstDayOfWeek,_that.masterMute,_that.masterMuteUntil,_that.quietHours,_that.defaultSoundByPriority,_that.inAppBanners,_that.passcodeEnabled,_that.passcodeLength,_that.biometricUnlockEnabled,_that.autoLockTiming,_that.obscureAppSwitcher,_that.blockScreenshotsAndroid,_that.wipeAfterTenFailedAttempts,_that.foregroundRefreshSeconds,_that.cacheRetentionDays,_that.certificatePinningEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ThemePreference themePreference,  bool amoledBlack,  int? accentColour,  bool useDynamicColour,  ListDensity listDensity,  ChartStyle chartStyle,  bool showGridLines,  TimeFormat timeFormat,  String timezone,  int firstDayOfWeek,  bool masterMute,  DateTime? masterMuteUntil,  QuietHours? quietHours,  Map<String, String> defaultSoundByPriority,  bool inAppBanners,  bool passcodeEnabled,  int passcodeLength,  bool biometricUnlockEnabled,  AutoLockTiming autoLockTiming,  bool obscureAppSwitcher,  bool blockScreenshotsAndroid,  bool wipeAfterTenFailedAttempts,  int foregroundRefreshSeconds,  int cacheRetentionDays,  bool certificatePinningEnabled)  $default,) {final _that = this;
switch (_that) {
case _UserSettings():
return $default(_that.themePreference,_that.amoledBlack,_that.accentColour,_that.useDynamicColour,_that.listDensity,_that.chartStyle,_that.showGridLines,_that.timeFormat,_that.timezone,_that.firstDayOfWeek,_that.masterMute,_that.masterMuteUntil,_that.quietHours,_that.defaultSoundByPriority,_that.inAppBanners,_that.passcodeEnabled,_that.passcodeLength,_that.biometricUnlockEnabled,_that.autoLockTiming,_that.obscureAppSwitcher,_that.blockScreenshotsAndroid,_that.wipeAfterTenFailedAttempts,_that.foregroundRefreshSeconds,_that.cacheRetentionDays,_that.certificatePinningEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ThemePreference themePreference,  bool amoledBlack,  int? accentColour,  bool useDynamicColour,  ListDensity listDensity,  ChartStyle chartStyle,  bool showGridLines,  TimeFormat timeFormat,  String timezone,  int firstDayOfWeek,  bool masterMute,  DateTime? masterMuteUntil,  QuietHours? quietHours,  Map<String, String> defaultSoundByPriority,  bool inAppBanners,  bool passcodeEnabled,  int passcodeLength,  bool biometricUnlockEnabled,  AutoLockTiming autoLockTiming,  bool obscureAppSwitcher,  bool blockScreenshotsAndroid,  bool wipeAfterTenFailedAttempts,  int foregroundRefreshSeconds,  int cacheRetentionDays,  bool certificatePinningEnabled)?  $default,) {final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that.themePreference,_that.amoledBlack,_that.accentColour,_that.useDynamicColour,_that.listDensity,_that.chartStyle,_that.showGridLines,_that.timeFormat,_that.timezone,_that.firstDayOfWeek,_that.masterMute,_that.masterMuteUntil,_that.quietHours,_that.defaultSoundByPriority,_that.inAppBanners,_that.passcodeEnabled,_that.passcodeLength,_that.biometricUnlockEnabled,_that.autoLockTiming,_that.obscureAppSwitcher,_that.blockScreenshotsAndroid,_that.wipeAfterTenFailedAttempts,_that.foregroundRefreshSeconds,_that.cacheRetentionDays,_that.certificatePinningEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSettings implements UserSettings {
  const _UserSettings({this.themePreference = ThemePreference.system, this.amoledBlack = false, this.accentColour, this.useDynamicColour = true, this.listDensity = ListDensity.comfortable, this.chartStyle = ChartStyle.curved, this.showGridLines = true, this.timeFormat = TimeFormat.twentyFourHour, this.timezone = 'UTC', this.firstDayOfWeek = 1, this.masterMute = false, this.masterMuteUntil, this.quietHours, final  Map<String, String> defaultSoundByPriority = const <String, String>{'critical' : 'siren', 'high' : 'alarm', 'normal' : 'chime', 'low' : 'subtle_tick'}, this.inAppBanners = true, this.passcodeEnabled = false, this.passcodeLength = 6, this.biometricUnlockEnabled = false, this.autoLockTiming = AutoLockTiming.oneMinute, this.obscureAppSwitcher = true, this.blockScreenshotsAndroid = false, this.wipeAfterTenFailedAttempts = true, this.foregroundRefreshSeconds = 30, this.cacheRetentionDays = 7, this.certificatePinningEnabled = false}): _defaultSoundByPriority = defaultSoundByPriority;
  factory _UserSettings.fromJson(Map<String, dynamic> json) => _$UserSettingsFromJson(json);

@override@JsonKey() final  ThemePreference themePreference;
@override@JsonKey() final  bool amoledBlack;
@override final  int? accentColour;
@override@JsonKey() final  bool useDynamicColour;
@override@JsonKey() final  ListDensity listDensity;
@override@JsonKey() final  ChartStyle chartStyle;
@override@JsonKey() final  bool showGridLines;
@override@JsonKey() final  TimeFormat timeFormat;
@override@JsonKey() final  String timezone;
@override@JsonKey() final  int firstDayOfWeek;
@override@JsonKey() final  bool masterMute;
@override final  DateTime? masterMuteUntil;
@override final  QuietHours? quietHours;
 final  Map<String, String> _defaultSoundByPriority;
@override@JsonKey() Map<String, String> get defaultSoundByPriority {
  if (_defaultSoundByPriority is EqualUnmodifiableMapView) return _defaultSoundByPriority;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_defaultSoundByPriority);
}

@override@JsonKey() final  bool inAppBanners;
@override@JsonKey() final  bool passcodeEnabled;
@override@JsonKey() final  int passcodeLength;
@override@JsonKey() final  bool biometricUnlockEnabled;
@override@JsonKey() final  AutoLockTiming autoLockTiming;
@override@JsonKey() final  bool obscureAppSwitcher;
@override@JsonKey() final  bool blockScreenshotsAndroid;
@override@JsonKey() final  bool wipeAfterTenFailedAttempts;
@override@JsonKey() final  int foregroundRefreshSeconds;
@override@JsonKey() final  int cacheRetentionDays;
@override@JsonKey() final  bool certificatePinningEnabled;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSettingsCopyWith<_UserSettings> get copyWith => __$UserSettingsCopyWithImpl<_UserSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSettings&&(identical(other.themePreference, themePreference) || other.themePreference == themePreference)&&(identical(other.amoledBlack, amoledBlack) || other.amoledBlack == amoledBlack)&&(identical(other.accentColour, accentColour) || other.accentColour == accentColour)&&(identical(other.useDynamicColour, useDynamicColour) || other.useDynamicColour == useDynamicColour)&&(identical(other.listDensity, listDensity) || other.listDensity == listDensity)&&(identical(other.chartStyle, chartStyle) || other.chartStyle == chartStyle)&&(identical(other.showGridLines, showGridLines) || other.showGridLines == showGridLines)&&(identical(other.timeFormat, timeFormat) || other.timeFormat == timeFormat)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.firstDayOfWeek, firstDayOfWeek) || other.firstDayOfWeek == firstDayOfWeek)&&(identical(other.masterMute, masterMute) || other.masterMute == masterMute)&&(identical(other.masterMuteUntil, masterMuteUntil) || other.masterMuteUntil == masterMuteUntil)&&(identical(other.quietHours, quietHours) || other.quietHours == quietHours)&&const DeepCollectionEquality().equals(other._defaultSoundByPriority, _defaultSoundByPriority)&&(identical(other.inAppBanners, inAppBanners) || other.inAppBanners == inAppBanners)&&(identical(other.passcodeEnabled, passcodeEnabled) || other.passcodeEnabled == passcodeEnabled)&&(identical(other.passcodeLength, passcodeLength) || other.passcodeLength == passcodeLength)&&(identical(other.biometricUnlockEnabled, biometricUnlockEnabled) || other.biometricUnlockEnabled == biometricUnlockEnabled)&&(identical(other.autoLockTiming, autoLockTiming) || other.autoLockTiming == autoLockTiming)&&(identical(other.obscureAppSwitcher, obscureAppSwitcher) || other.obscureAppSwitcher == obscureAppSwitcher)&&(identical(other.blockScreenshotsAndroid, blockScreenshotsAndroid) || other.blockScreenshotsAndroid == blockScreenshotsAndroid)&&(identical(other.wipeAfterTenFailedAttempts, wipeAfterTenFailedAttempts) || other.wipeAfterTenFailedAttempts == wipeAfterTenFailedAttempts)&&(identical(other.foregroundRefreshSeconds, foregroundRefreshSeconds) || other.foregroundRefreshSeconds == foregroundRefreshSeconds)&&(identical(other.cacheRetentionDays, cacheRetentionDays) || other.cacheRetentionDays == cacheRetentionDays)&&(identical(other.certificatePinningEnabled, certificatePinningEnabled) || other.certificatePinningEnabled == certificatePinningEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,themePreference,amoledBlack,accentColour,useDynamicColour,listDensity,chartStyle,showGridLines,timeFormat,timezone,firstDayOfWeek,masterMute,masterMuteUntil,quietHours,const DeepCollectionEquality().hash(_defaultSoundByPriority),inAppBanners,passcodeEnabled,passcodeLength,biometricUnlockEnabled,autoLockTiming,obscureAppSwitcher,blockScreenshotsAndroid,wipeAfterTenFailedAttempts,foregroundRefreshSeconds,cacheRetentionDays,certificatePinningEnabled]);

@override
String toString() {
  return 'UserSettings(themePreference: $themePreference, amoledBlack: $amoledBlack, accentColour: $accentColour, useDynamicColour: $useDynamicColour, listDensity: $listDensity, chartStyle: $chartStyle, showGridLines: $showGridLines, timeFormat: $timeFormat, timezone: $timezone, firstDayOfWeek: $firstDayOfWeek, masterMute: $masterMute, masterMuteUntil: $masterMuteUntil, quietHours: $quietHours, defaultSoundByPriority: $defaultSoundByPriority, inAppBanners: $inAppBanners, passcodeEnabled: $passcodeEnabled, passcodeLength: $passcodeLength, biometricUnlockEnabled: $biometricUnlockEnabled, autoLockTiming: $autoLockTiming, obscureAppSwitcher: $obscureAppSwitcher, blockScreenshotsAndroid: $blockScreenshotsAndroid, wipeAfterTenFailedAttempts: $wipeAfterTenFailedAttempts, foregroundRefreshSeconds: $foregroundRefreshSeconds, cacheRetentionDays: $cacheRetentionDays, certificatePinningEnabled: $certificatePinningEnabled)';
}


}

/// @nodoc
abstract mixin class _$UserSettingsCopyWith<$Res> implements $UserSettingsCopyWith<$Res> {
  factory _$UserSettingsCopyWith(_UserSettings value, $Res Function(_UserSettings) _then) = __$UserSettingsCopyWithImpl;
@override @useResult
$Res call({
 ThemePreference themePreference, bool amoledBlack, int? accentColour, bool useDynamicColour, ListDensity listDensity, ChartStyle chartStyle, bool showGridLines, TimeFormat timeFormat, String timezone, int firstDayOfWeek, bool masterMute, DateTime? masterMuteUntil, QuietHours? quietHours, Map<String, String> defaultSoundByPriority, bool inAppBanners, bool passcodeEnabled, int passcodeLength, bool biometricUnlockEnabled, AutoLockTiming autoLockTiming, bool obscureAppSwitcher, bool blockScreenshotsAndroid, bool wipeAfterTenFailedAttempts, int foregroundRefreshSeconds, int cacheRetentionDays, bool certificatePinningEnabled
});


@override $QuietHoursCopyWith<$Res>? get quietHours;

}
/// @nodoc
class __$UserSettingsCopyWithImpl<$Res>
    implements _$UserSettingsCopyWith<$Res> {
  __$UserSettingsCopyWithImpl(this._self, this._then);

  final _UserSettings _self;
  final $Res Function(_UserSettings) _then;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themePreference = null,Object? amoledBlack = null,Object? accentColour = freezed,Object? useDynamicColour = null,Object? listDensity = null,Object? chartStyle = null,Object? showGridLines = null,Object? timeFormat = null,Object? timezone = null,Object? firstDayOfWeek = null,Object? masterMute = null,Object? masterMuteUntil = freezed,Object? quietHours = freezed,Object? defaultSoundByPriority = null,Object? inAppBanners = null,Object? passcodeEnabled = null,Object? passcodeLength = null,Object? biometricUnlockEnabled = null,Object? autoLockTiming = null,Object? obscureAppSwitcher = null,Object? blockScreenshotsAndroid = null,Object? wipeAfterTenFailedAttempts = null,Object? foregroundRefreshSeconds = null,Object? cacheRetentionDays = null,Object? certificatePinningEnabled = null,}) {
  return _then(_UserSettings(
themePreference: null == themePreference ? _self.themePreference : themePreference // ignore: cast_nullable_to_non_nullable
as ThemePreference,amoledBlack: null == amoledBlack ? _self.amoledBlack : amoledBlack // ignore: cast_nullable_to_non_nullable
as bool,accentColour: freezed == accentColour ? _self.accentColour : accentColour // ignore: cast_nullable_to_non_nullable
as int?,useDynamicColour: null == useDynamicColour ? _self.useDynamicColour : useDynamicColour // ignore: cast_nullable_to_non_nullable
as bool,listDensity: null == listDensity ? _self.listDensity : listDensity // ignore: cast_nullable_to_non_nullable
as ListDensity,chartStyle: null == chartStyle ? _self.chartStyle : chartStyle // ignore: cast_nullable_to_non_nullable
as ChartStyle,showGridLines: null == showGridLines ? _self.showGridLines : showGridLines // ignore: cast_nullable_to_non_nullable
as bool,timeFormat: null == timeFormat ? _self.timeFormat : timeFormat // ignore: cast_nullable_to_non_nullable
as TimeFormat,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,firstDayOfWeek: null == firstDayOfWeek ? _self.firstDayOfWeek : firstDayOfWeek // ignore: cast_nullable_to_non_nullable
as int,masterMute: null == masterMute ? _self.masterMute : masterMute // ignore: cast_nullable_to_non_nullable
as bool,masterMuteUntil: freezed == masterMuteUntil ? _self.masterMuteUntil : masterMuteUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,quietHours: freezed == quietHours ? _self.quietHours : quietHours // ignore: cast_nullable_to_non_nullable
as QuietHours?,defaultSoundByPriority: null == defaultSoundByPriority ? _self._defaultSoundByPriority : defaultSoundByPriority // ignore: cast_nullable_to_non_nullable
as Map<String, String>,inAppBanners: null == inAppBanners ? _self.inAppBanners : inAppBanners // ignore: cast_nullable_to_non_nullable
as bool,passcodeEnabled: null == passcodeEnabled ? _self.passcodeEnabled : passcodeEnabled // ignore: cast_nullable_to_non_nullable
as bool,passcodeLength: null == passcodeLength ? _self.passcodeLength : passcodeLength // ignore: cast_nullable_to_non_nullable
as int,biometricUnlockEnabled: null == biometricUnlockEnabled ? _self.biometricUnlockEnabled : biometricUnlockEnabled // ignore: cast_nullable_to_non_nullable
as bool,autoLockTiming: null == autoLockTiming ? _self.autoLockTiming : autoLockTiming // ignore: cast_nullable_to_non_nullable
as AutoLockTiming,obscureAppSwitcher: null == obscureAppSwitcher ? _self.obscureAppSwitcher : obscureAppSwitcher // ignore: cast_nullable_to_non_nullable
as bool,blockScreenshotsAndroid: null == blockScreenshotsAndroid ? _self.blockScreenshotsAndroid : blockScreenshotsAndroid // ignore: cast_nullable_to_non_nullable
as bool,wipeAfterTenFailedAttempts: null == wipeAfterTenFailedAttempts ? _self.wipeAfterTenFailedAttempts : wipeAfterTenFailedAttempts // ignore: cast_nullable_to_non_nullable
as bool,foregroundRefreshSeconds: null == foregroundRefreshSeconds ? _self.foregroundRefreshSeconds : foregroundRefreshSeconds // ignore: cast_nullable_to_non_nullable
as int,cacheRetentionDays: null == cacheRetentionDays ? _self.cacheRetentionDays : cacheRetentionDays // ignore: cast_nullable_to_non_nullable
as int,certificatePinningEnabled: null == certificatePinningEnabled ? _self.certificatePinningEnabled : certificatePinningEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuietHoursCopyWith<$Res>? get quietHours {
    if (_self.quietHours == null) {
    return null;
  }

  return $QuietHoursCopyWith<$Res>(_self.quietHours!, (value) {
    return _then(_self.copyWith(quietHours: value));
  });
}
}

// dart format on
