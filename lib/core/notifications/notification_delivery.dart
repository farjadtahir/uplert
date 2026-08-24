import '../config/env.dart';

/// How inbound alerts reach the device.
enum NotificationDeliveryMode {
  /// On-device banners via [flutter_local_notifications] (default).
  local,

  /// Remote push via Firebase Cloud Messaging + local presentation.
  fcm,
}

abstract final class NotificationDelivery {
  static NotificationDeliveryMode get mode =>
      Env.fcmConfigured ? NotificationDeliveryMode.fcm : NotificationDeliveryMode.local;

  static bool get usesLocalPresentation => true;

  static bool get usesFcmTransport => Env.fcmConfigured;
}
