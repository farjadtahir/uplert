/// How alerts reach the device.
enum NotificationDeliveryMode {
  /// On-device banners via flutter_local_notifications.
  local,
}

abstract final class NotificationDelivery {
  static NotificationDeliveryMode get mode => NotificationDeliveryMode.local;

  static bool get usesLocalPresentation => true;
}
