import 'user_settings.dart';

abstract class SettingsRepository {
  Future<UserSettings> getSettings();

  Future<UserSettings> updateSettings(UserSettings settings);

  /// Resets monitors, alerts, incidents, and preferences to a fresh install.
  Future<void> resetAll();
}
