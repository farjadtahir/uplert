import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/features/monitors/data/mock_monitor_repository.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/monitors/domain/monitor_repository.dart';

void main() {
  test('listMonitors paginates 500 monitors within budget', () async {
    final seed = MockSeed(monitorCount: 500);
    final repo = MockMonitorRepository(seed);

    final sw = Stopwatch()..start();
    final page = await repo.listMonitors(
      const MonitorListQuery(page: 1, pageSize: 25),
    );
    sw.stop();

    expect(seed.monitors, hasLength(500));
    expect(page.items, hasLength(25));
    expect(page.total, 500);
    expect(page.hasMore, isTrue);
    expect(sw.elapsedMilliseconds, lessThan(500));
  });

  test('listMonitors search scales with 500 monitors', () async {
    final seed = MockSeed(monitorCount: 500);
    final repo = MockMonitorRepository(seed);

    final sw = Stopwatch()..start();
    final page = await repo.listMonitors(
      const MonitorListQuery(search: 'Checkout', pageSize: 25),
    );
    sw.stop();

    expect(page.items, isNotEmpty);
    expect(
      page.items.every((m) => m.name.toLowerCase().contains('checkout')),
      isTrue,
    );
    expect(sw.elapsedMilliseconds, lessThan(500));
  });
}
