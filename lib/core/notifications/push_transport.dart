import 'push_payload.dart';

/// Delivers inbound alert payloads into the notification pipeline.
abstract interface class PushTransport {
  /// Registers listeners (FCM) or no-ops for local-only mode.
  Future<void> initialize();

  /// Sends a sample down alert for settings → test notification.
  Future<PushPayload> sendSampleDownAlert();

  Future<PushPayload> sendCustom(PushPayload payload);
}
