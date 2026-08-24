import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/features/analytics/data/mock_analytics_repository.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';

void main() {
  late MockSeed seed;
  late MockAnalyticsRepository repo;

  setUp(() {
    seed = MockSeed(monitorCount: 24);
    repo = MockAnalyticsRepository(seed);
  });

  test('getSummary returns availability from seed snapshot', () async {
    final summary = await repo.getSummary('7d');
    final snapshot = seed.snapshot();

    expect(summary.total, snapshot.total);
    expect(summary.up, snapshot.up);
    expect(summary.down, snapshot.down);
    expect(summary.availabilityPercent, snapshot.availabilityPercent);
  });

  test('getUptimeByMonitor returns sorted stats', () async {
    final stats = await repo.getUptimeByMonitor('7d', limit: 5);
    expect(stats, hasLength(5));

    for (var i = 1; i < stats.length; i++) {
      expect(
        stats[i - 1].uptimePercent >= stats[i].uptimePercent,
        isTrue,
      );
    }
  });

  test('getIncidentFrequency returns daily buckets', () async {
    final buckets = await repo.getIncidentFrequency('7d');
    expect(buckets, hasLength(7));
    expect(
      buckets.every((b) => b.count >= 0),
      isTrue,
    );
  });

  test('getSlowestMonitors orders by average response time', () async {
    final slowest = await repo.getSlowestMonitors('7d', limit: 3);
    expect(slowest.length, lessThanOrEqualTo(3));

    for (var i = 1; i < slowest.length; i++) {
      final prev = slowest[i - 1].avgResponseMs ?? 0;
      final curr = slowest[i].avgResponseMs ?? 0;
      expect(prev >= curr, isTrue);
    }
  });
}
