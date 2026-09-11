// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuietHours _$QuietHoursFromJson(Map<String, dynamic> json) => _QuietHours(
  enabled: json['enabled'] as bool? ?? false,
  startMinutes: (json['startMinutes'] as num?)?.toInt() ?? 22 * 60,
  endMinutes: (json['endMinutes'] as num?)?.toInt() ?? 7 * 60,
  timezone: json['timezone'] as String? ?? 'UTC',
);

Map<String, dynamic> _$QuietHoursToJson(_QuietHours instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'startMinutes': instance.startMinutes,
      'endMinutes': instance.endMinutes,
      'timezone': instance.timezone,
    };

_UserSettings _$UserSettingsFromJson(
  Map<String, dynamic> json,
) => _UserSettings(
  themePreference:
      $enumDecodeNullable(_$ThemePreferenceEnumMap, json['themePreference']) ??
      ThemePreference.system,
  amoledBlack: json['amoledBlack'] as bool? ?? false,
  accentColour: (json['accentColour'] as num?)?.toInt(),
  useDynamicColour: json['useDynamicColour'] as bool? ?? true,
  listDensity:
      $enumDecodeNullable(_$ListDensityEnumMap, json['listDensity']) ??
      ListDensity.comfortable,
  chartStyle:
      $enumDecodeNullable(_$ChartStyleEnumMap, json['chartStyle']) ??
      ChartStyle.curved,
  showGridLines: json['showGridLines'] as bool? ?? true,
  timeFormat:
      $enumDecodeNullable(_$TimeFormatEnumMap, json['timeFormat']) ??
      TimeFormat.twentyFourHour,
  timezone: json['timezone'] as String? ?? 'UTC',
  firstDayOfWeek: (json['firstDayOfWeek'] as num?)?.toInt() ?? 1,
  masterMute: json['masterMute'] as bool? ?? false,
  masterMuteUntil: json['masterMuteUntil'] == null
      ? null
      : DateTime.parse(json['masterMuteUntil'] as String),
  quietHours: json['quietHours'] == null
      ? null
      : QuietHours.fromJson(json['quietHours'] as Map<String, dynamic>),
  defaultSoundByPriority:
      (json['defaultSoundByPriority'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{
        'critical': 'siren',
        'high': 'alarm',
        'normal': 'chime',
        'low': 'subtle_tick',
      },
  inAppBanners: json['inAppBanners'] as bool? ?? true,
  passcodeEnabled: json['passcodeEnabled'] as bool? ?? false,
  passcodeLength: (json['passcodeLength'] as num?)?.toInt() ?? 4,
  biometricUnlockEnabled: json['biometricUnlockEnabled'] as bool? ?? false,
  autoLockTiming:
      $enumDecodeNullable(_$AutoLockTimingEnumMap, json['autoLockTiming']) ??
      AutoLockTiming.oneMinute,
  obscureAppSwitcher: json['obscureAppSwitcher'] as bool? ?? true,
  blockScreenshotsAndroid: json['blockScreenshotsAndroid'] as bool? ?? false,
  wipeAfterTenFailedAttempts:
      json['wipeAfterTenFailedAttempts'] as bool? ?? true,
  foregroundRefreshSeconds:
      (json['foregroundRefreshSeconds'] as num?)?.toInt() ?? 30,
  cacheRetentionDays: (json['cacheRetentionDays'] as num?)?.toInt() ?? 7,
  certificatePinningEnabled:
      json['certificatePinningEnabled'] as bool? ?? false,
);

Map<String, dynamic> _$UserSettingsToJson(_UserSettings instance) =>
    <String, dynamic>{
      'themePreference': _$ThemePreferenceEnumMap[instance.themePreference]!,
      'amoledBlack': instance.amoledBlack,
      'accentColour': instance.accentColour,
      'useDynamicColour': instance.useDynamicColour,
      'listDensity': _$ListDensityEnumMap[instance.listDensity]!,
      'chartStyle': _$ChartStyleEnumMap[instance.chartStyle]!,
      'showGridLines': instance.showGridLines,
      'timeFormat': _$TimeFormatEnumMap[instance.timeFormat]!,
      'timezone': instance.timezone,
      'firstDayOfWeek': instance.firstDayOfWeek,
      'masterMute': instance.masterMute,
      'masterMuteUntil': instance.masterMuteUntil?.toIso8601String(),
      'quietHours': instance.quietHours?.toJson(),
      'defaultSoundByPriority': instance.defaultSoundByPriority,
      'inAppBanners': instance.inAppBanners,
      'passcodeEnabled': instance.passcodeEnabled,
      'passcodeLength': instance.passcodeLength,
      'biometricUnlockEnabled': instance.biometricUnlockEnabled,
      'autoLockTiming': _$AutoLockTimingEnumMap[instance.autoLockTiming]!,
      'obscureAppSwitcher': instance.obscureAppSwitcher,
      'blockScreenshotsAndroid': instance.blockScreenshotsAndroid,
      'wipeAfterTenFailedAttempts': instance.wipeAfterTenFailedAttempts,
      'foregroundRefreshSeconds': instance.foregroundRefreshSeconds,
      'cacheRetentionDays': instance.cacheRetentionDays,
      'certificatePinningEnabled': instance.certificatePinningEnabled,
    };

const _$ThemePreferenceEnumMap = {
  ThemePreference.system: 'system',
  ThemePreference.light: 'light',
  ThemePreference.dark: 'dark',
};

const _$ListDensityEnumMap = {
  ListDensity.compact: 'compact',
  ListDensity.comfortable: 'comfortable',
};

const _$ChartStyleEnumMap = {
  ChartStyle.line: 'line',
  ChartStyle.curved: 'curved',
  ChartStyle.stepped: 'stepped',
};

const _$TimeFormatEnumMap = {
  TimeFormat.twelveHour: 'twelveHour',
  TimeFormat.twentyFourHour: 'twentyFourHour',
};

const _$AutoLockTimingEnumMap = {
  AutoLockTiming.immediately: 'immediately',
  AutoLockTiming.oneMinute: 'oneMinute',
  AutoLockTiming.fiveMinutes: 'fiveMinutes',
  AutoLockTiming.fifteenMinutes: 'fifteenMinutes',
  AutoLockTiming.never: 'never',
};
