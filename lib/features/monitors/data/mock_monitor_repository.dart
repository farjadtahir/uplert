import 'dart:async';
import 'dart:math';

import '../../../core/domain/enums.dart';
import '../domain/check_result.dart';
import '../domain/monitor.dart';
import '../domain/monitor_group.dart';
import '../domain/monitor_repository.dart';
import '../domain/ssl_info.dart';
import 'mock_seed.dart';

class MockMonitorRepository implements MonitorRepository {
  MockMonitorRepository(this._seed, {this.onChanged});

  /// Called after anything the user owns changes, so it can be saved to disk.
  final Future<void> Function()? onChanged;

  Future<void> _persist() async => onChanged?.call();

  final MockSeed _seed;
  final _statusController = StreamController<List<Monitor>>.broadcast();
  final _mutedUntil = <String, DateTime>{};

  @override
  Future<DashboardSummary> getDashboardSummary({String range = '24h'}) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    final s = _seed.snapshot();
    return DashboardSummary(
      total: s.total,
      up: s.up,
      down: s.down,
      degraded: s.degraded,
      paused: s.paused,
      availabilityPercent: s.availabilityPercent,
      generatedAt: s.generatedAt,
    );
  }

  @override
  Future<MonitorListPage> listMonitors(MonitorListQuery query) async {
    await Future<void>.delayed(const Duration(milliseconds: 80));
    var items = List<Monitor>.from(_seed.monitors);

    final search = query.search?.trim().toLowerCase();
    if (search != null && search.isNotEmpty) {
      items = items
          .where(
            (m) =>
                m.name.toLowerCase().contains(search) ||
                m.url.toLowerCase().contains(search) ||
                m.tags.any((t) => t.contains(search)),
          )
          .toList();
    }

    if (query.statuses != null && query.statuses!.isNotEmpty) {
      items = items
          .where((m) => query.statuses!.contains(m.currentStatus.name))
          .toList();
    }
    if (query.groupId != null) {
      items = items.where((m) => m.groupId == query.groupId).toList();
    }
    if (query.priority != null) {
      items = items.where((m) => m.priority.name == query.priority).toList();
    }
    if (query.tag != null) {
      items = items.where((m) => m.tags.contains(query.tag)).toList();
    }

    items.sort((a, b) {
      switch (query.sort) {
        case MonitorSort.name:
          return a.name.compareTo(b.name);
        case MonitorSort.responseTime:
          return (a.lastResponseTimeMs ?? 1 << 30)
              .compareTo(b.lastResponseTimeMs ?? 1 << 30);
        case MonitorSort.uptime:
          return b.uptimePercent24h.compareTo(a.uptimePercent24h);
        case MonitorSort.priority:
          return a.priority.index.compareTo(b.priority.index);
        case MonitorSort.lastIncident:
        case MonitorSort.status:
          return _statusRank(a.currentStatus)
              .compareTo(_statusRank(b.currentStatus));
      }
    });

    final start = (query.page - 1) * query.pageSize;
    final end = (start + query.pageSize).clamp(0, items.length);
    final pageItems = start >= items.length ? <Monitor>[] : items.sublist(start, end);

    return MonitorListPage(
      items: pageItems,
      total: items.length,
      page: query.page,
      pageSize: query.pageSize,
      hasMore: end < items.length,
    );
  }

  int _statusRank(MonitorStatus status) => switch (status) {
        MonitorStatus.down => 0,
        MonitorStatus.degraded => 1,
        MonitorStatus.maintenance => 2,
        MonitorStatus.unknown => 3,
        MonitorStatus.paused => 4,
        MonitorStatus.up => 5,
      };

  @override
  Future<Monitor> getMonitor(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    return _seed.monitors.firstWhere((m) => m.id == id);
  }

  @override
  Future<Monitor> createMonitor(Monitor monitor) async {
    _seed.monitors.insert(0, monitor);
    _emit();
    await _persist();
    return monitor;
  }

  @override
  Future<Monitor> updateMonitor(Monitor monitor) async {
    final i = _seed.monitors.indexWhere((m) => m.id == monitor.id);
    if (i >= 0) _seed.monitors[i] = monitor;
    _emit();
    await _persist();
    return monitor;
  }

  @override
  Future<void> deleteMonitor(String id) async {
    _seed.monitors.removeWhere((m) => m.id == id);
    _seed.checksByMonitor.remove(id);
    _seed.sslByMonitor.remove(id);
    _seed.incidents.removeWhere((i) => i.monitorId == id);
    _seed.alerts.removeWhere((a) => a.monitorId == id);
    _seed.groups = [
      for (final group in _seed.groups)
        group.copyWith(
          monitorIds: group.monitorIds.where((mid) => mid != id).toList(),
        ),
    ];
    _mutedUntil.remove(id);
    _emit();
    await _persist();
  }

  /// Removes every monitor and related mock history.
  Future<void> clearAllMonitors() async {
    _mutedUntil.clear();
    _seed.clearAllData();
    _emit();
    await _persist();
  }

  /// Re-emits after another layer (e.g. settings reset) mutated the seed.
  void notifySeedChanged() {
    _mutedUntil.clear();
    _emit();
  }

  @override
  Future<Monitor> pauseMonitor(String id, {required bool paused}) async {
    final i = _seed.monitors.indexWhere((m) => m.id == id);
    final updated = _seed.monitors[i].copyWith(
      isPaused: paused,
      currentStatus: paused ? MonitorStatus.paused : MonitorStatus.up,
      updatedAt: DateTime.now().toUtc(),
    );
    _seed.monitors[i] = updated;
    _emit();
    await _persist();
    return updated;
  }

  @override
  Future<void> muteMonitor(String id, {required Duration duration}) async {
    _mutedUntil[id] = DateTime.now().toUtc().add(duration);
  }

  @override
  Future<CheckResult> checkNow(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final i = _seed.monitors.indexWhere((m) => m.id == id);
    final monitor = _seed.monitors[i];
    final result = CheckResult(
      id: 'chk_now_${DateTime.now().millisecondsSinceEpoch}',
      monitorId: id,
      timestamp: DateTime.now().toUtc(),
      isUp: monitor.currentStatus != MonitorStatus.down,
      statusCode: monitor.currentStatus == MonitorStatus.down ? 503 : 200,
      responseTimeMs: monitor.lastResponseTimeMs ?? 120,
      region: 'eu-west-1',
      isDegraded: monitor.currentStatus == MonitorStatus.degraded,
    );
    _seed.checksByMonitor.putIfAbsent(id, () => []).insert(0, result);
    _seed.monitors[i] = monitor.copyWith(
      lastCheckedAt: result.timestamp,
      updatedAt: result.timestamp,
    );
    _emit();
    return result;
  }

  @override
  Future<CheckResult> testCheckDraft(Monitor draft) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final responseMs = 80 + Random(42).nextInt(220);
    return CheckResult(
      id: 'chk_test_${DateTime.now().millisecondsSinceEpoch}',
      monitorId: draft.id,
      timestamp: DateTime.now().toUtc(),
      isUp: true,
      statusCode: draft.expectedStatusCodes.isNotEmpty
          ? draft.expectedStatusCodes.first
          : 200,
      responseTimeMs: responseMs,
      region: 'eu-west-1',
      isDegraded: responseMs > (draft.degradedThresholdMs ?? 99999),
    );
  }

  @override
  Future<List<CheckResult>> getCheckResults(
    String monitorId, {
    required DateTime from,
    required DateTime to,
  }) async {
    final all = _seed.checksByMonitor[monitorId] ?? [];
    return all
        .where((c) => !c.timestamp.isBefore(from) && !c.timestamp.isAfter(to))
        .toList();
  }

  @override
  Future<SslInfo?> getSslInfo(String monitorId) async {
    return _seed.sslByMonitor[monitorId];
  }

  @override
  Future<List<MonitorGroup>> listGroups() async => _seed.groups;

  @override
  Stream<List<Monitor>> watchMonitorStatuses() async* {
    yield List.unmodifiable(_seed.monitors);
    yield* _statusController.stream;
  }

  void _emit() {
    if (!_statusController.isClosed) {
      _statusController.add(List.unmodifiable(_seed.monitors));
    }
  }
}
