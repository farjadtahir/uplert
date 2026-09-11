import '../../features/monitors/domain/check_result.dart';
import '../../features/monitors/domain/monitor.dart';
import '../domain/enums.dart';

/// How many results to keep per monitor. Enough for the 24h chart and the
/// recent-checks list without letting saved state grow without bound.
const int kMaxStoredChecksPerMonitor = 200;

/// The result of folding a check into a monitor.
class MonitorStatusUpdate {
  const MonitorStatusUpdate({
    required this.monitor,
    required this.previousStatus,
  });

  final Monitor monitor;
  final MonitorStatus previousStatus;

  MonitorStatus get status => monitor.currentStatus;

  bool get changed => previousStatus != status;

  /// The monitor just stopped being reachable.
  bool get wentDown =>
      status == MonitorStatus.down && previousStatus != MonitorStatus.down;

  /// The monitor was down and is now serving again.
  bool get recovered =>
      previousStatus == MonitorStatus.down && status != MonitorStatus.down;
}

/// Folds [result] into [monitor], deriving status, uptime and the next due time.
///
/// [history] is that monitor's recent results, newest first, already including
/// [result]. A paused monitor keeps its paused status: a check that ran anyway
/// must not silently resume it.
MonitorStatusUpdate applyCheckResult(
  Monitor monitor,
  CheckResult result,
  List<CheckResult> history,
) {
  final previous = monitor.currentStatus;

  final status = switch (monitor.isPaused) {
    true => MonitorStatus.paused,
    false when result.isMaintenance => MonitorStatus.maintenance,
    false when !result.isUp => MonitorStatus.down,
    false when result.isDegraded => MonitorStatus.degraded,
    false => MonitorStatus.up,
  };

  return MonitorStatusUpdate(
    previousStatus: previous,
    monitor: monitor.copyWith(
      currentStatus: status,
      lastResponseTimeMs: result.responseTimeMs,
      lastCheckedAt: result.timestamp,
      updatedAt: result.timestamp,
      nextCheckAt: result.timestamp.add(
        Duration(seconds: monitor.checkIntervalSeconds),
      ),
      uptimePercent24h: uptimePercentFor(history, now: result.timestamp),
    ),
  );
}

/// Share of checks in the last 24 hours that were up, as a percentage.
///
/// A monitor with no results yet reports 100 rather than 0, so a newly added
/// site does not read as a total outage before its first check lands.
double uptimePercentFor(List<CheckResult> history, {required DateTime now}) {
  final cutoff = now.subtract(const Duration(hours: 24));
  final recent =
      history.where((check) => check.timestamp.isAfter(cutoff)).toList();
  if (recent.isEmpty) return 100.0;

  final up = recent.where((check) => check.isUp).length;
  return (up / recent.length) * 100;
}

/// Whether [monitor] is inside one of its one-off maintenance windows.
///
/// Recurring windows carry an rrule, which needs a full recurrence parser and
/// is not evaluated here.
bool isInMaintenanceWindow(Monitor monitor, DateTime at) {
  for (final window in monitor.maintenanceWindows) {
    final start = window.startsAt;
    final end = window.endsAt;
    if (start == null || end == null) continue;
    if (at.isAfter(start) && at.isBefore(end)) return true;
  }
  return false;
}
