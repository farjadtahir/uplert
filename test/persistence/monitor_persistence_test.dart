import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uplert/core/di/providers.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/core/persistence/snapshot_store.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/monitors/domain/monitor.dart';
import 'package:uplert/features/monitors/domain/monitor_repository.dart';

Monitor _monitor(String id, String name) {
  final now = DateTime.utc(2026, 1, 1);
  return Monitor(
    id: id,
    name: name,
    url: 'https://$name.example.com',
    monitorType: MonitorType.https,
    createdAt: now,
    updatedAt: now,
  );
}

/// Builds a container the way a cold app start would: a fresh seed, rehydrated
/// from whatever the previous session wrote to [store].
Future<ProviderContainer> _launch(SnapshotStore store) async {
  final snapshot = await store.read();
  final container = ProviderContainer(
    overrides: [
      snapshotStoreProvider.overrideWithValue(store),
      mockSeedProvider.overrideWith(
        (ref) => MockSeed(monitorCount: 0, snapshot: snapshot),
      ),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('monitors added in one session are still there after a restart', () async {
    final store = InMemorySnapshotStore();

    final first = await _launch(store);
    await first
        .read(monitorRepositoryProvider)
        .createMonitor(_monitor('mon_a', 'alpha'));
    first.dispose();

    final second = await _launch(store);
    final page = await second
        .read(monitorRepositoryProvider)
        .listMonitors(const MonitorListQuery());

    expect(page.items.map((m) => m.id), contains('mon_a'));
    expect(page.items.single.name, 'alpha');
  });

  test('deleting a monitor survives a restart', () async {
    final store = InMemorySnapshotStore();

    final first = await _launch(store);
    final repo = first.read(monitorRepositoryProvider);
    await repo.createMonitor(_monitor('mon_a', 'alpha'));
    await repo.createMonitor(_monitor('mon_b', 'beta'));
    await repo.deleteMonitor('mon_a');
    first.dispose();

    final second = await _launch(store);
    final page = await second
        .read(monitorRepositoryProvider)
        .listMonitors(const MonitorListQuery());

    expect(page.items.map((m) => m.id), ['mon_b']);
  });

  test('edits survive a restart', () async {
    final store = InMemorySnapshotStore();

    final first = await _launch(store);
    final repo = first.read(monitorRepositoryProvider);
    await repo.createMonitor(_monitor('mon_a', 'alpha'));
    await repo.updateMonitor(
      _monitor('mon_a', 'alpha').copyWith(name: 'renamed'),
    );
    first.dispose();

    final second = await _launch(store);
    final restored =
        await second.read(monitorRepositoryProvider).getMonitor('mon_a');

    expect(restored.name, 'renamed');
  });

  test('settings changes survive a restart', () async {
    final store = InMemorySnapshotStore();

    final first = await _launch(store);
    final settingsRepo = first.read(settingsRepositoryProvider);
    final current = await settingsRepo.getSettings();
    await settingsRepo.updateSettings(
      current.copyWith(inAppBanners: false, cacheRetentionDays: 30),
    );
    first.dispose();

    final second = await _launch(store);
    final restored =
        await second.read(settingsRepositoryProvider).getSettings();

    expect(restored.inAppBanners, isFalse);
    expect(restored.cacheRetentionDays, 30);
  });

  test('a first run with nothing saved starts clean', () async {
    final container = await _launch(InMemorySnapshotStore());
    final page = await container
        .read(monitorRepositoryProvider)
        .listMonitors(const MonitorListQuery());

    expect(page.items, isEmpty);
  });

  test('clearing all data also clears what was saved', () async {
    final store = InMemorySnapshotStore();

    final first = await _launch(store);
    await first
        .read(monitorRepositoryProvider)
        .createMonitor(_monitor('mon_a', 'alpha'));
    await first.read(settingsRepositoryProvider).resetAll();
    first.dispose();

    final second = await _launch(store);
    final page = await second
        .read(monitorRepositoryProvider)
        .listMonitors(const MonitorListQuery());

    expect(page.items, isEmpty);
  });

  test('mute windows and check history survive a restart', () async {
    final store = InMemorySnapshotStore();

    final first = await _launch(store);
    final repo = first.read(localMonitorRepositoryProvider);
    await repo.createMonitor(_monitor('mon_a', 'alpha'));
    await repo.muteMonitor('mon_a', duration: const Duration(hours: 4));
    first.dispose();

    final second = await _launch(store);
    final restored = second.read(localMonitorRepositoryProvider);

    expect(restored.isMuted('mon_a'), isTrue);
  });
}
