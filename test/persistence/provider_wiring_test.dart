import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/di/providers.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/core/persistence/snapshot_store.dart';
import 'package:uplert/features/monitors/domain/monitor.dart';

void main() {
  test('the real provider graph restores saved monitors at start-up', () async {
    // Exactly what main() overrides — the seed provider itself is untouched.
    final saved = Monitor(
      id: 'mon_saved',
      name: 'saved site',
      url: 'https://saved.example.com',
      monitorType: MonitorType.https,
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );
    final store = InMemorySnapshotStore();
    await store.write({
      'version': 1,
      'monitors': [saved.toJson()],
    });

    final container = ProviderContainer(
      overrides: [
        snapshotStoreProvider.overrideWithValue(store),
        restoredSnapshotProvider.overrideWithValue(await store.read()),
      ],
    );
    addTearDown(container.dispose);

    final found =
        await container.read(monitorRepositoryProvider).getMonitor('mon_saved');
    expect(found.name, 'saved site');

    // The persistence service must write through the same seed the repository
    // mutates, otherwise saves would silently capture stale state.
    expect(
      container.read(seedPersistenceProvider).seed,
      same(container.read(mockSeedProvider)),
    );
  });
}
