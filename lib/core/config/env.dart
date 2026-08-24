/// Compile-time environment configuration via `--dart-define`.
///
/// Example:
/// ```
/// flutter run --dart-define=USE_MOCK_DATA=true
/// ```
abstract final class Env {
  static const bool useMockData = bool.fromEnvironment(
    'USE_MOCK_DATA',
    defaultValue: true,
  );

  /// Self-hosted backend on the same device / local network.
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://127.0.0.1:8000/api/v1',
  );

  static const String appFlavor = String.fromEnvironment(
    'APP_FLAVOR',
    defaultValue: 'dev',
  );

  static const bool enableCertificatePinning = bool.fromEnvironment(
    'ENABLE_CERT_PINNING',
    defaultValue: false,
  );

  /// Set `true` when Firebase config files and native wiring are present.
  static const bool fcmConfigured = bool.fromEnvironment(
    'FCM_CONFIGURED',
    defaultValue: false,
  );

  /// Mock repository seed size. Use 500 for performance profiling.
  static const int mockMonitorCount = int.fromEnvironment(
    'MOCK_MONITOR_COUNT',
    defaultValue: 500,
  );

  static bool get isDev => appFlavor == 'dev';
  static bool get isStaging => appFlavor == 'staging';
  static bool get isProduction => appFlavor == 'production';
}
