import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/settings/domain/user_settings.dart';
import '../domain/enums.dart';

const _kThemeKey = 'theme_preference';
const _kAmoledKey = 'amoled_black';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

final themeControllerProvider =
    StateNotifierProvider<ThemeController, ThemeViewState>((ref) {
  return ThemeController(ref.watch(sharedPreferencesProvider));
});

class ThemeViewState {
  const ThemeViewState({
    required this.preference,
    required this.amoledBlack,
  });

  final ThemePreference preference;
  final bool amoledBlack;

  ThemeMode get themeMode => switch (preference) {
        ThemePreference.system => ThemeMode.system,
        ThemePreference.light => ThemeMode.light,
        ThemePreference.dark => ThemeMode.dark,
      };

  ThemeViewState copyWith({
    ThemePreference? preference,
    bool? amoledBlack,
  }) {
    return ThemeViewState(
      preference: preference ?? this.preference,
      amoledBlack: amoledBlack ?? this.amoledBlack,
    );
  }
}

class ThemeController extends StateNotifier<ThemeViewState> {
  ThemeController(this._prefs)
      : super(
          ThemeViewState(
            preference: _readPreference(_prefs),
            amoledBlack: _prefs.getBool(_kAmoledKey) ?? false,
          ),
        );

  final SharedPreferences _prefs;

  static ThemePreference _readPreference(SharedPreferences prefs) {
    final raw = prefs.getString(_kThemeKey);
    return ThemePreference.values.firstWhere(
      (e) => e.name == raw,
      orElse: () => ThemePreference.system,
    );
  }

  Future<void> setPreference(ThemePreference preference) async {
    await _prefs.setString(_kThemeKey, preference.name);
    state = state.copyWith(preference: preference);
  }

  Future<void> setAmoledBlack(bool enabled) async {
    await _prefs.setBool(_kAmoledKey, enabled);
    state = state.copyWith(amoledBlack: enabled);
  }

  Future<void> resetToDefaults() async {
    await _prefs.remove(_kThemeKey);
    await _prefs.remove(_kAmoledKey);
    state = const ThemeViewState(
      preference: ThemePreference.system,
      amoledBlack: false,
    );
  }

  void applyFromSettings(UserSettings settings) {
    state = ThemeViewState(
      preference: settings.themePreference,
      amoledBlack: settings.amoledBlack,
    );
  }
}
