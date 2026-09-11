import '../../features/monitors/data/mock_seed.dart';
import 'snapshot_store.dart';

/// Saves the user-owned slice of [MockSeed] after anything changes it.
///
/// Repositories call [save] at the end of each mutating operation and await it,
/// so the write has landed before the UI reports success.
class SeedPersistence {
  SeedPersistence({required this.seed, required this.store});

  final MockSeed seed;
  final SnapshotStore store;

  Future<void> save() => store.write(seed.toSnapshot());
}
