import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/core/notifications/deep_link_parser.dart';
import 'package:uplert/core/notifications/notification_channel_registry.dart';
import 'package:uplert/core/notifications/push_payload.dart';
import 'package:uplert/core/notifications/quiet_hours_policy.dart';
import 'package:uplert/features/settings/domain/user_settings.dart';

void main() {
  group('NotificationChannelRegistry', () {
    test('builds deterministic channel id', () {
      expect(
        NotificationChannelRegistry.channelId(
          priority: MonitorPriority.critical,
          soundId: 'siren',
        ),
        'uplert_critical_siren_v1',
      );
    });
  });

  group('PushPayload', () {
    test('parses FCM data map', () {
      final payload = PushPayload.fromDataMap({
        'type': 'went_down',
        'monitor_id': 'mon_1',
        'priority': 'critical',
        'sound_id': 'siren',
        'title': 'Down',
        'body': '503 error',
        'bypass_quiet_hours': 'true',
      });

      expect(payload.type, AlertType.wentDown);
      expect(payload.monitorId, 'mon_1');
      expect(payload.bypassQuietHours, isTrue);
    });

    test('round-trips tap payload', () {
      const payload = PushPayload(
        type: AlertType.wentDown,
        monitorId: 'mon_1',
        incidentId: 'inc_1',
        priority: MonitorPriority.high,
        soundId: 'alarm',
        title: 't',
        body: 'b',
      );
      final restored = PushPayload.fromTapPayload(payload.toTapPayload());
      expect(restored?.monitorId, 'mon_1');
      expect(restored?.incidentId, 'inc_1');
    });
  });

  group('quiet hours', () {
    test('detects overnight quiet window', () {
      const quiet = QuietHours(enabled: true, startMinutes: 22 * 60, endMinutes: 7 * 60);
      final lateNight = DateTime(2026, 1, 1, 23, 0);
      expect(isWithinQuietHours(quiet, lateNight), isTrue);
    });

    test('master mute suppresses presentation', () {
      const settings = UserSettings(masterMute: true);
      expect(
        shouldPresentNotification(
          settings: settings,
          bypassQuietHours: false,
          now: DateTime.utc(2026, 1, 1, 12),
        ),
        isFalse,
      );
    });
  });

  group('DeepLinkParser', () {
    test('parses monitor deep link', () {
      expect(
        DeepLinkParser.toRoute('uplert://monitors/mon_abc'),
        '/app/monitors/mon_abc',
      );
    });
  });
}
