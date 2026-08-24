import '../domain/check_result.dart';
import '../domain/monitor.dart';
import '../domain/monitor_group.dart';
import '../domain/ssl_info.dart';

class MonitorListQuery {
  const MonitorListQuery({
    this.search,
    this.statuses,
    this.groupId,
    this.priority,
    this.tag,
    this.sort = MonitorSort.status,
    this.page = 1,
    this.pageSize = 50,
  });

  final String? search;
  final Set<String>? statuses;
  final String? groupId;
  final String? priority;
  final String? tag;
  final MonitorSort sort;
  final int page;
  final int pageSize;
}

enum MonitorSort {
  status,
  name,
  responseTime,
  uptime,
  priority,
  lastIncident,
}

class MonitorListPage {
  const MonitorListPage({
    required this.items,
    required this.total,
    required this.page,
    required this.pageSize,
    required this.hasMore,
  });

  final List<Monitor> items;
  final int total;
  final int page;
  final int pageSize;
  final bool hasMore;
}

class DashboardSummary {
  const DashboardSummary({
    required this.total,
    required this.up,
    required this.down,
    required this.degraded,
    required this.paused,
    required this.availabilityPercent,
    required this.generatedAt,
  });

  final int total;
  final int up;
  final int down;
  final int degraded;
  final int paused;
  final double availabilityPercent;
  final DateTime generatedAt;
}

abstract class MonitorRepository {
  Future<DashboardSummary> getDashboardSummary({String range = '24h'});

  Future<MonitorListPage> listMonitors(MonitorListQuery query);

  Future<Monitor> getMonitor(String id);

  Future<Monitor> createMonitor(Monitor monitor);

  Future<Monitor> updateMonitor(Monitor monitor);

  Future<void> deleteMonitor(String id);

  Future<Monitor> pauseMonitor(String id, {required bool paused});

  Future<void> muteMonitor(String id, {required Duration duration});

  Future<CheckResult> checkNow(String id);

  /// Runs a one-off check from unsaved form values (add flow / preview).
  Future<CheckResult> testCheckDraft(Monitor draft);

  Future<List<CheckResult>> getCheckResults(
    String monitorId, {
    required DateTime from,
    required DateTime to,
  });

  Future<SslInfo?> getSslInfo(String monitorId);

  Future<List<MonitorGroup>> listGroups();

  Stream<List<Monitor>> watchMonitorStatuses();
}
