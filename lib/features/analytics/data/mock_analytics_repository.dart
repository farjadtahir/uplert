import '../../monitors/data/mock_seed.dart';
import '../../monitors/domain/check_result.dart';
import '../domain/analytics_repository.dart';

class MockAnalyticsRepository implements AnalyticsRepository {
  MockAnalyticsRepository(this._seed);

  final MockSeed _seed;

  DateTime _rangeStart(String range) {
    final now = _seed.now;
    return switch (range) {
      '24h' => now.subtract(const Duration(hours: 24)),
      '30d' => now.subtract(const Duration(days: 30)),
      _ => now.subtract(const Duration(days: 7)),
    };
  }

  @override
  Future<AnalyticsSummary> getSummary(String range) async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    final snapshot = _seed.snapshot();
    return AnalyticsSummary(
      availabilityPercent: snapshot.availabilityPercent,
      up: snapshot.up,
      down: snapshot.down,
      degraded: snapshot.degraded,
      paused: snapshot.paused,
      total: snapshot.total,
    );
  }

  @override
  Future<List<MonitorUptimeStat>> getUptimeByMonitor(
    String range, {
    int limit = 10,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    final sorted = [..._seed.monitors]
      ..sort((a, b) => b.uptimePercent24h.compareTo(a.uptimePercent24h));
    return sorted.take(limit).map((m) {
      return MonitorUptimeStat(
        monitorId: m.id,
        monitorName: m.name,
        uptimePercent: m.uptimePercent24h,
        avgResponseMs: _avgResponse(m.id, range),
      );
    }).toList();
  }

  @override
  Future<List<MonitorUptimeStat>> getSlowestMonitors(
    String range, {
    int limit = 8,
  }) async {
    final stats = await getUptimeByMonitor(range, limit: _seed.monitors.length);
    stats.sort(
      (a, b) => (b.avgResponseMs ?? 0).compareTo(a.avgResponseMs ?? 0),
    );
    return stats.take(limit).toList();
  }

  @override
  Future<List<IncidentFrequencyBucket>> getIncidentFrequency(
    String range,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    final from = _rangeStart(range);
    final buckets = <DateTime, int>{};

    for (final incident in _seed.incidents) {
      if (incident.startedAt.isBefore(from)) continue;
      final day = DateTime.utc(
        incident.startedAt.year,
        incident.startedAt.month,
        incident.startedAt.day,
      );
      buckets[day] = (buckets[day] ?? 0) + 1;
    }

    final days = switch (range) {
      '24h' => 1,
      '30d' => 30,
      _ => 7,
    };

    final now = _seed.now;
    final result = <IncidentFrequencyBucket>[];
    for (var i = days - 1; i >= 0; i--) {
      final day = DateTime.utc(now.year, now.month, now.day)
          .subtract(Duration(days: i));
      result.add(IncidentFrequencyBucket(date: day, count: buckets[day] ?? 0));
    }
    return result;
  }

  int? _avgResponse(String monitorId, String range) {
    final from = _rangeStart(range);
    final checks = _seed.checksByMonitor[monitorId] ?? [];
    final recent = checks.where((c) => !c.timestamp.isBefore(from)).toList();
    if (recent.isEmpty) return null;
    final values = recent
        .map((CheckResult c) => c.responseTimeMs)
        .whereType<int>()
        .toList();
    if (values.isEmpty) return null;
    return values.reduce((a, b) => a + b) ~/ values.length;
  }
}
