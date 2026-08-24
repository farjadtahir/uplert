class AnalyticsSummary {
  const AnalyticsSummary({
    required this.availabilityPercent,
    required this.up,
    required this.down,
    required this.degraded,
    required this.paused,
    required this.total,
  });

  final double availabilityPercent;
  final int up;
  final int down;
  final int degraded;
  final int paused;
  final int total;
}

class MonitorUptimeStat {
  const MonitorUptimeStat({
    required this.monitorId,
    required this.monitorName,
    required this.uptimePercent,
    this.avgResponseMs,
  });

  final String monitorId;
  final String monitorName;
  final double uptimePercent;
  final int? avgResponseMs;
}

class IncidentFrequencyBucket {
  const IncidentFrequencyBucket({
    required this.date,
    required this.count,
  });

  final DateTime date;
  final int count;
}

abstract class AnalyticsRepository {
  Future<AnalyticsSummary> getSummary(String range);

  Future<List<MonitorUptimeStat>> getUptimeByMonitor(
    String range, {
    int limit = 10,
  });

  Future<List<MonitorUptimeStat>> getSlowestMonitors(
    String range, {
    int limit = 8,
  });

  Future<List<IncidentFrequencyBucket>> getIncidentFrequency(String range);
}
