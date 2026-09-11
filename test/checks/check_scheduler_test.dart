import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/checks/check_applier.dart';
import 'package:uplert/core/checks/check_engine.dart';
import 'package:uplert/core/checks/check_scheduler.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/core/notifications/local_notification_service.dart';
import 'package:uplert/core/notifications/notification_coordinator.dart';
import 'package:uplert/features/alerts/data/mock_alert_repository.dart';
import 'package:uplert/features/monitors/data/mock_monitor_repository.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/monitors/domain/check_result.dart';
import 'package:uplert/features/monitors/domain/monitor.dart';
import 'package:uplert/features/settings/data/mock_settings_repository.dart';

class _StubEngine implements CheckEngine {
  _StubEngine(this.isUp);
  bool isUp;
  int runs = 0;

  @override
  Future<CheckResult> run(Monitor monitor, {int? retries}) async {
    runs++;
    return CheckResult(
      id: 'chk_${monitor.id}_$runs',
      monitorId: monitor.id,
      timestamp: DateTime.now().toUtc(),
      isUp: isUp,
      responseTimeMs: 10,
      errorMessage: isUp ? null : 'host unreachable',
    );
  }
}

Monitor _monitor(String id, {DateTime? nextCheckAt, bool paused = false}) {
  final now = DateTime.utc(2026, 1, 1);
  return Monitor(
    id: id,
    name: id,
    url: 'https://$id.example.com',
    monitorType: MonitorType.https,
    isPaused: paused,
    nextCheckAt: nextCheckAt,
    createdAt: now,
    updatedAt: now,
  );
}

({CheckScheduler scheduler, MockSeed seed, MockMonitorRepository repo})
    _build(_StubEngine engine) {
  final seed = MockSeed(monitorCount: 0);
  final repo = MockMonitorRepository(seed, checkEngine: engine);
  final coordinator = NotificationCoordinator(
    alertRepository: MockAlertRepository(seed),
    settingsRepository: MockSettingsRepository(seed),
    localNotifications: LocalNotificationService(),
  );
  return (
    scheduler: CheckScheduler(repository: repo, coordinator: coordinator),
    seed: seed,
    repo: repo,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a monitor that has never been checked is due immediately', () async {
    final engine = _StubEngine(true);
    final built = _build(engine);
    built.seed.monitors.add(_monitor('mon_a'));

    await built.scheduler.runDue();

    expect(engine.runs, 1);
    expect(built.seed.monitors.single.currentStatus, MonitorStatus.up);
  });

  test('a monitor not yet due is skipped', () async {
    final engine = _StubEngine(true);
    final built = _build(engine);
    final future = DateTime.now().toUtc().add(const Duration(hours: 1));
    built.seed.monitors.add(_monitor('mon_a', nextCheckAt: future));

    await built.scheduler.runDue();

    expect(engine.runs, 0);
  });

  test('a paused monitor is never checked', () async {
    final engine = _StubEngine(true);
    final built = _build(engine);
    built.seed.monitors.add(_monitor('mon_a', paused: true));

    await built.scheduler.runDue();

    expect(engine.runs, 0);
  });

  test('going down records an alert, and recovery records another', () async {
    final engine = _StubEngine(false);
    final built = _build(engine);
    built.seed.monitors.add(_monitor('mon_a'));

    await built.scheduler.runDue();
    expect(built.seed.monitors.single.currentStatus, MonitorStatus.down);
    expect(built.seed.alerts.where((a) => a.type == AlertType.wentDown), hasLength(1));

    engine.isUp = true;
    built.seed.monitors[0] =
        built.seed.monitors[0].copyWith(nextCheckAt: null);
    await built.scheduler.runDue();

    expect(built.seed.monitors.single.currentStatus, MonitorStatus.up);
    expect(built.seed.alerts.where((a) => a.type == AlertType.recovered), hasLength(1));
  });

  test('a steady monitor does not raise repeat alerts', () async {
    final engine = _StubEngine(true);
    final built = _build(engine);
    built.seed.monitors.add(_monitor('mon_a'));

    await built.scheduler.runDue();
    built.seed.monitors[0] = built.seed.monitors[0].copyWith(nextCheckAt: null);
    await built.scheduler.runDue();

    expect(engine.runs, 2);
    expect(built.seed.alerts, isEmpty);
  });

  test('a muted monitor is still checked but raises no alert', () async {
    final engine = _StubEngine(false);
    final built = _build(engine);
    built.seed.monitors.add(_monitor('mon_a'));
    await built.repo.muteMonitor('mon_a', duration: const Duration(hours: 2));

    await built.scheduler.runDue();

    expect(engine.runs, 1);
    expect(built.seed.monitors.single.currentStatus, MonitorStatus.down);
    expect(built.seed.alerts, isEmpty);
  });

  test('uptime is the share of recent checks that succeeded', () {
    final now = DateTime.utc(2026, 6, 1, 12);
    CheckResult at(int hoursAgo, {required bool up}) => CheckResult(
          id: 'c$hoursAgo',
          monitorId: 'mon_a',
          timestamp: now.subtract(Duration(hours: hoursAgo)),
          isUp: up,
        );

    expect(
      uptimePercentFor([at(1, up: true), at(2, up: true)], now: now),
      100.0,
    );
    expect(
      uptimePercentFor([at(1, up: true), at(2, up: false)], now: now),
      50.0,
    );
    // Results older than 24h fall out of the window.
    expect(uptimePercentFor([at(30, up: false)], now: now), 100.0);
    expect(uptimePercentFor([], now: now), 100.0);
  });
}
