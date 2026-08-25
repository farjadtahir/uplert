import 'dart:convert';

import '../../monitors/data/mock_seed.dart';
import '../domain/device_token.dart';
import '../domain/settings_repository.dart';
import '../domain/user_settings.dart';

class MockSettingsRepository implements SettingsRepository {
  MockSettingsRepository(this._seed);

  final MockSeed _seed;
  late UserSettings _settings = _seed.settings;

  @override
  Future<UserSettings> getSettings() async => _settings;

  @override
  Future<UserSettings> updateSettings(UserSettings settings) async {
    _settings = settings;
    return _settings;
  }

  @override
  Future<List<DeviceToken>> listSessions() async => _seed.sessions;

  @override
  Future<void> revokeSession(String id) async {
    _seed.sessions.removeWhere((s) => s.id == id);
  }

  @override
  Future<String> exportJson() async {
    return const JsonEncoder.withIndent('  ').convert({
      'settings': _settings.toJson(),
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
    });
  }

  @override
  Future<void> importJson(String json) async {
    final map = jsonDecode(json) as Map<String, dynamic>;
    if (map['settings'] is Map<String, dynamic>) {
      _settings = UserSettings.fromJson(map['settings'] as Map<String, dynamic>);
    }
  }

  @override
  Future<int> cacheSizeBytes() async => 2 * 1024 * 1024;

  @override
  Future<void> clearCache() async {}

  @override
  Future<void> resetAll() async {
    _seed.clearAllData();
    _settings = _seed.settings;
  }
}
