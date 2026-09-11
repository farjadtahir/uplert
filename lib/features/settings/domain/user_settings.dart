import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/enums.dart';

part 'user_settings.freezed.dart';
part 'user_settings.g.dart';

@freezed
abstract class QuietHours with _$QuietHours {
  const factory QuietHours({
    @Default(false) bool enabled,
    /// Minutes from midnight local to quiet-hours timezone.
    @Default(22 * 60) int startMinutes,
    @Default(7 * 60) int endMinutes,
    @Default('UTC') String timezone,
  }) = _QuietHours;

  factory QuietHours.fromJson(Map<String, dynamic> json) =>
      _$QuietHoursFromJson(json);
}

@freezed
abstract class UserSettings with _$UserSettings {
  const factory UserSettings({
    @Default(ThemePreference.system) ThemePreference themePreference,
    @Default(false) bool amoledBlack,
    int? accentColour,
    @Default(true) bool useDynamicColour,
    @Default(ListDensity.comfortable) ListDensity listDensity,
    @Default(ChartStyle.curved) ChartStyle chartStyle,
    @Default(true) bool showGridLines,
    @Default(TimeFormat.twentyFourHour) TimeFormat timeFormat,
    @Default('UTC') String timezone,
    @Default(1) int firstDayOfWeek,
    @Default(false) bool masterMute,
    DateTime? masterMuteUntil,
    QuietHours? quietHours,
    @Default(<String, String>{
      'critical': 'siren',
      'high': 'alarm',
      'normal': 'chime',
      'low': 'subtle_tick',
    })
    Map<String, String> defaultSoundByPriority,
    @Default(true) bool inAppBanners,
    @Default(false) bool passcodeEnabled,
    @Default(4) int passcodeLength,
    @Default(false) bool biometricUnlockEnabled,
    @Default(AutoLockTiming.oneMinute) AutoLockTiming autoLockTiming,
    @Default(true) bool obscureAppSwitcher,
    @Default(false) bool blockScreenshotsAndroid,
    @Default(true) bool wipeAfterTenFailedAttempts,
    @Default(30) int foregroundRefreshSeconds,
    @Default(7) int cacheRetentionDays,
    @Default(false) bool certificatePinningEnabled,
  }) = _UserSettings;

  factory UserSettings.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsFromJson(json);
}
