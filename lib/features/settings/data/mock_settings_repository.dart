import '../../monitors/data/mock_seed.dart';
import '../domain/device_token.dart';
import '../domain/settings_repository.dart';
import '../domain/user_settings.dart';

class MockSettingsRepository implements SettingsRepository {
  MockSettingsRepository(this._seed, {this.onChanged});

  /// Called after settings change, so they can be saved to disk.
  final Future<void> Function()? onChanged;

  final MockSeed _seed;

  // The seed is the single source of truth: it is what gets written to disk,
  // and what `clearAllData` reads when deciding which settings to keep.
  UserSettings get _settings => _seed.settings;
  set _settings(UserSettings value) => _seed.settings = value;

  @override
  Future<UserSettings> getSettings() async => _settings;

  @override
  Future<UserSettings> updateSettings(UserSettings settings) async {
    _settings = settings;
    await onChanged?.call();
    return _settings;
  }

  @override
  Future<List<DeviceToken>> listSessions() async => _seed.sessions;

  @override
  Future<void> revokeSession(String id) async {
    _seed.sessions.removeWhere((s) => s.id == id);
    await onChanged?.call();
  }

  @override
  Future<void> resetAll() async {
    _seed.clearAllData();
    await onChanged?.call();
  }
}
