import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/security/passcode_service.dart';
import '../../features/alerts/data/mock_alert_repository.dart';
import '../../features/alerts/domain/alert_repository.dart';
import '../../features/auth/data/mock_auth_repository.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/incidents/data/mock_incident_repository.dart';
import '../../features/incidents/domain/incident_repository.dart';
import '../../features/monitors/data/mock_monitor_repository.dart';
import '../../features/monitors/data/mock_seed.dart';
import '../../features/monitors/domain/monitor_repository.dart';
import '../../features/settings/data/mock_settings_repository.dart';
import '../../features/settings/domain/settings_repository.dart';
import '../config/env.dart';

final passcodeServiceProvider = Provider<PasscodeService>((ref) {
  return PasscodeService();
});

final mockSeedProvider = Provider<MockSeed>((ref) {
  return MockSeed(monitorCount: 48);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return MockAuthRepository(
    ref.watch(mockSeedProvider),
    ref.watch(passcodeServiceProvider),
  );
});

final monitorRepositoryProvider = Provider<MonitorRepository>((ref) {
  if (Env.useMockData) {
    return MockMonitorRepository(ref.watch(mockSeedProvider));
  }
  return MockMonitorRepository(ref.watch(mockSeedProvider));
});

final incidentRepositoryProvider = Provider<IncidentRepository>((ref) {
  if (Env.useMockData) {
    return MockIncidentRepository(ref.watch(mockSeedProvider));
  }
  return MockIncidentRepository(ref.watch(mockSeedProvider));
});

final alertRepositoryProvider = Provider<AlertRepository>((ref) {
  if (Env.useMockData) {
    return MockAlertRepository(ref.watch(mockSeedProvider));
  }
  return MockAlertRepository(ref.watch(mockSeedProvider));
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  if (Env.useMockData) {
    return MockSettingsRepository(ref.watch(mockSeedProvider));
  }
  return MockSettingsRepository(ref.watch(mockSeedProvider));
});
