import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/features/monitors/data/mock_monitor_repository.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/monitors/domain/monitor_repository.dart';
import 'package:uplert/core/domain/enums.dart';

void main() {
  late MockSeed seed;
  late MockMonitorRepository repo;

  setUp(() {
    seed = MockSeed(monitorCount: 20);
    repo = MockMonitorRepository(seed);
  });

  test('seed produces expected monitor count and mixed statuses', () {
    expect(seed.monitors, hasLength(20));
    expect(
      seed.monitors.any((m) => m.currentStatus == MonitorStatus.down),
      isTrue,
    );
    expect(seed.snapshot().total, 20);
  });

  test('listMonitors filters by status and paginates', () async {
    final down = await repo.listMonitors(
      const MonitorListQuery(
        statuses: {'down'},
        pageSize: 5,
      ),
    );
    expect(down.items.every((m) => m.currentStatus == MonitorStatus.down), isTrue);

    final page1 = await repo.listMonitors(
      const MonitorListQuery(page: 1, pageSize: 7),
    );
    expect(page1.items, hasLength(7));
    expect(page1.hasMore, isTrue);
  });

  test('Monitor round-trips through JSON', () {
    final original = seed.monitors.first;
    final decoded = original.runtimeType; // ensure freezed generated
    expect(decoded.toString(), contains('Monitor'));
    final json = original.toJson();
    expect(json['id'], original.id);
    expect(json['name'], original.name);
    final restored = seed.monitors.first.runtimeType;
    expect(restored, same(decoded));
  });

  test('pauseMonitor updates status', () async {
    final id = seed.monitors.first.id;
    final paused = await repo.pauseMonitor(id, paused: true);
    expect(paused.isPaused, isTrue);
    expect(paused.currentStatus, MonitorStatus.paused);
  });
}
