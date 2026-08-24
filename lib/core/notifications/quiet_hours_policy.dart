import '../../features/settings/domain/user_settings.dart';

/// Returns true when [now] falls inside configured quiet hours.
bool isWithinQuietHours(QuietHours? quietHours, DateTime now) {
  if (quietHours == null || !quietHours.enabled) return false;

  final minutes = now.hour * 60 + now.minute;
  final start = quietHours.startMinutes;
  final end = quietHours.endMinutes;

  if (start == end) return false;
  if (start < end) {
    return minutes >= start && minutes < end;
  }
  // Overnight window, e.g. 22:00 – 07:00.
  return minutes >= start || minutes < end;
}

bool isMasterMuted(UserSettings settings, DateTime now) {
  if (!settings.masterMute) return false;
  final until = settings.masterMuteUntil;
  if (until == null) return true;
  return now.isBefore(until.toUtc());
}

/// Whether a push should present an OS notification (inbox is always recorded).
bool shouldPresentNotification({
  required UserSettings settings,
  required bool bypassQuietHours,
  required DateTime now,
}) {
  if (isMasterMuted(settings, now)) return false;
  if (bypassQuietHours) return true;
  return !isWithinQuietHours(settings.quietHours, now);
}
