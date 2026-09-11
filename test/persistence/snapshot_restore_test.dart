import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/monitors/domain/monitor.dart';

Monitor _monitor(String id) => Monitor(
      id: id,
      name: id,
      url: 'https://$id.example.com',
      monitorType: MonitorType.https,
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );

void main() {
  test('snapshot round-trips monitors, groups, settings and profiles', () {
    final source = MockSeed(monitorCount: 0);
    source.monitors.add(_monitor('mon_a'));
    source.settings = source.settings.copyWith(
      inAppBanners: false,
      cacheRetentionDays: 21,
    );

    final restored = MockSeed(monitorCount: 0, snapshot: source.toSnapshot());

    expect(restored.monitors.map((m) => m.id), ['mon_a']);
    expect(restored.settings.inAppBanners, isFalse);
    expect(restored.settings.cacheRetentionDays, 21);
    expect(restored.groups.length, source.groups.length);
    expect(restored.profiles.length, source.profiles.length);
  });

  test('a damaged snapshot does not stop the app from starting', () {
    final seed = MockSeed(monitorCount: 0, snapshot: const {
      'version': 1,
      'monitors': 'not-a-list',
      'settings': {'themePreference': 'nonsense-value'},
      'groups': [
        {'totally': 'wrong'},
      ],
    });

    // Nothing threw, and the seed is still usable.
    expect(seed.monitors, isEmpty);
    expect(seed.groups, isEmpty);
    expect(seed.settings, isNotNull);
  });

  test('individually unreadable monitors are skipped, good ones kept', () {
    final good = _monitor('mon_good').toJson();
    final seed = MockSeed(monitorCount: 0, snapshot: {
      'version': 1,
      'monitors': [
        good,
        {'id': 'mon_bad'},
        'garbage',
      ],
    });

    expect(seed.monitors.map((m) => m.id), ['mon_good']);
  });

  test('a snapshot from a newer build is ignored rather than half-applied', () {
    final seed = MockSeed(monitorCount: 0, snapshot: {
      'version': MockSeed.snapshotVersion + 1,
      'monitors': [_monitor('mon_future').toJson()],
    });

    expect(seed.monitors, isEmpty);
  });

  test('restoring monitors drops history belonging to replaced ones', () {
    final demo = MockSeed(monitorCount: 5);
    expect(demo.checksByMonitor, isNotEmpty);

    final restored = MockSeed(monitorCount: 5, snapshot: {
      'version': 1,
      'monitors': [_monitor('mon_new').toJson()],
    });

    expect(restored.monitors.map((m) => m.id), ['mon_new']);
    expect(restored.checksByMonitor.keys, everyElement('mon_new'));
    expect(restored.incidents, isEmpty);
    expect(restored.session.user.monitorUsage, 1);
  });
}
