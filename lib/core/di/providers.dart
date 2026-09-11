import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/security/biometric_service.dart';
import '../../core/security/failed_attempt_service.dart';
import '../../core/security/passcode_service.dart';
import '../../core/security/screen_security_service.dart';
import '../../features/alerts/data/mock_alert_repository.dart';
import '../../features/alerts/domain/alert_repository.dart';
import '../../features/analytics/data/mock_analytics_repository.dart';
import '../../features/analytics/domain/analytics_repository.dart';
import '../../features/auth/data/mock_auth_repository.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/incidents/data/mock_incident_repository.dart';
import '../../features/incidents/domain/incident_repository.dart';
import '../../features/monitors/data/mock_monitor_repository.dart';
import '../../features/monitors/data/mock_seed.dart';
import '../../features/monitors/domain/monitor_repository.dart';
import '../../features/settings/data/mock_settings_repository.dart';
import '../../features/settings/domain/settings_repository.dart';
import '../checks/check_engine.dart';
import '../checks/check_scheduler.dart';
import '../config/env.dart';
import '../notifications/local_notification_service.dart';
import '../notifications/local_push_transport.dart';
import '../notifications/notification_delivery.dart';
import '../notifications/push_transport.dart';
import '../notifications/push_transport_factory.dart';
import '../notifications/notification_bootstrap.dart';
import '../notifications/notification_coordinator.dart';
import '../notifications/notification_permission_service.dart';
import '../persistence/seed_persistence.dart';
import '../persistence/snapshot_store.dart';
import '../theme/theme_controller.dart';

final passcodeServiceProvider = Provider<PasscodeService>((ref) {
  return PasscodeService();
});

final failedAttemptServiceProvider = Provider<FailedAttemptService>((ref) {
  return FailedAttemptService();
});

final biometricServiceProvider = Provider<BiometricService>((ref) {
  return BiometricService();
});

final screenSecurityServiceProvider = Provider<ScreenSecurityService>((ref) {
  return const ScreenSecurityService();
});

/// Durable storage for user-owned state. `main` swaps in the file-backed store;
/// tests and non-persistent contexts get the in-memory one.
final snapshotStoreProvider = Provider<SnapshotStore>((ref) {
  return InMemorySnapshotStore();
});

/// State read back from disk at start-up, or null on a first run.
/// Overridden in `main` once the snapshot has been loaded.
final restoredSnapshotProvider = Provider<Map<String, dynamic>?>((ref) => null);

final mockSeedProvider = Provider<MockSeed>((ref) {
  // Live/API mode should not ship with generated demo monitors.
  final count = Env.useMockData ? Env.mockMonitorCount : 0;
  return MockSeed(
    monitorCount: count,
    snapshot: ref.watch(restoredSnapshotProvider),
  );
});

final seedPersistenceProvider = Provider<SeedPersistence>((ref) {
  return SeedPersistence(
    seed: ref.watch(mockSeedProvider),
    store: ref.watch(snapshotStoreProvider),
  );
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return MockAuthRepository(
    ref.watch(mockSeedProvider),
    ref.watch(passcodeServiceProvider),
    prefs: ref.watch(sharedPreferencesProvider),
  );
});

/// Performs monitor checks against the real network from this device.
final checkEngineProvider = Provider<CheckEngine>((ref) => DeviceCheckEngine());

/// Concrete repository, for the scheduler which needs the check-specific API.
final localMonitorRepositoryProvider = Provider<MockMonitorRepository>((ref) {
  return MockMonitorRepository(
    ref.watch(mockSeedProvider),
    checkEngine: ref.watch(checkEngineProvider),
    onChanged: () => ref.read(seedPersistenceProvider).save(),
  );
});

final monitorRepositoryProvider = Provider<MonitorRepository>((ref) {
  return ref.watch(localMonitorRepositoryProvider);
});

final checkSchedulerProvider = Provider<CheckScheduler>((ref) {
  final scheduler = CheckScheduler(
    repository: ref.watch(localMonitorRepositoryProvider),
    coordinator: ref.watch(notificationCoordinatorProvider),
  );
  ref.onDispose(scheduler.stop);
  return scheduler;
});

final incidentRepositoryProvider = Provider<IncidentRepository>((ref) {
  return MockIncidentRepository(ref.watch(mockSeedProvider));
});

final alertRepositoryProvider = Provider<AlertRepository>((ref) {
  return MockAlertRepository(
    ref.watch(mockSeedProvider),
    onChanged: () => ref.read(seedPersistenceProvider).save(),
  );
});

final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return MockAnalyticsRepository(ref.watch(mockSeedProvider));
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return MockSettingsRepository(
    ref.watch(mockSeedProvider),
    onChanged: () => ref.read(seedPersistenceProvider).save(),
  );
});

final localNotificationServiceProvider = Provider<LocalNotificationService>(
  (ref) => LocalNotificationService(),
);

final notificationPermissionServiceProvider =
    Provider<NotificationPermissionService>(
  (ref) => const NotificationPermissionService(),
);

final notificationCoordinatorProvider = Provider<NotificationCoordinator>((ref) {
  return NotificationCoordinator(
    alertRepository: ref.watch(alertRepositoryProvider),
    settingsRepository: ref.watch(settingsRepositoryProvider),
    localNotifications: ref.watch(localNotificationServiceProvider),
  );
});

final pushTransportProvider = Provider<PushTransport>((ref) {
  return createPushTransport(
    coordinator: ref.watch(notificationCoordinatorProvider),
    seed: ref.watch(mockSeedProvider),
  );
});

/// Backward-compatible alias.
final mockPushTransportProvider = Provider<LocalPushTransport>((ref) {
  final transport = ref.watch(pushTransportProvider);
  return transport is LocalPushTransport
      ? transport
      : LocalPushTransport(
          coordinator: ref.watch(notificationCoordinatorProvider),
          seed: ref.watch(mockSeedProvider),
        );
});

final notificationDeliveryModeProvider = Provider<NotificationDeliveryMode>(
  (ref) => NotificationDelivery.mode,
);

final notificationBootstrapProvider = Provider<NotificationBootstrap>((ref) {
  return NotificationBootstrap(
    localNotifications: ref.watch(localNotificationServiceProvider),
    coordinator: ref.watch(notificationCoordinatorProvider),
    permissionService: ref.watch(notificationPermissionServiceProvider),
    pushTransport: ref.watch(pushTransportProvider),
  );
});
