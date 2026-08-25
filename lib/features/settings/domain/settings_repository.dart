import 'device_token.dart';
import 'user_settings.dart';

abstract class SettingsRepository {
  Future<UserSettings> getSettings();

  Future<UserSettings> updateSettings(UserSettings settings);

  Future<List<DeviceToken>> listSessions();

  Future<void> revokeSession(String id);

  Future<String> exportJson();

  Future<void> importJson(String json);

  Future<int> cacheSizeBytes();

  Future<void> clearCache();

  /// Resets monitors, alerts, incidents, and preferences to a fresh install.
  Future<void> resetAll();
}
