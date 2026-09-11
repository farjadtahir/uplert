import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../features/monitors/data/mock_monitor_repository.dart';
import '../../features/monitors/domain/monitor.dart';
import '../domain/enums.dart';
import '../notifications/notification_coordinator.dart';
import '../notifications/push_payload.dart';
import 'check_applier.dart';

/// Runs each monitor's check when it falls due, while the app is running.
///
/// This is foreground scheduling. Both mobile platforms stop timers once the
/// app is backgrounded, so checks resume on the next launch rather than
/// continuing while the app is closed.
class CheckScheduler {
  CheckScheduler({
    required MockMonitorRepository repository,
    required NotificationCoordinator coordinator,
    Duration tick = const Duration(seconds: 15),
    int maxConcurrent = 4,
  })  : _repository = repository,
        _coordinator = coordinator,
        _tick = tick,
        _maxConcurrent = maxConcurrent;

  final MockMonitorRepository _repository;
  final NotificationCoordinator _coordinator;
  final Duration _tick;
  final int _maxConcurrent;

  Timer? _timer;
  bool _running = false;

  bool get isRunning => _timer != null;

  void start() {
    if (_timer != null) return;
    _timer = Timer.periodic(_tick, (_) => runDue());
    // Don't wait a full tick before the first pass.
    unawaited(runDue());
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  /// Checks every monitor that is due, then alerts on any status change.
  Future<void> runDue({DateTime? now}) async {
    if (_running) return; // A slow pass must not stack up behind itself.
    _running = true;
    try {
      final at = now ?? DateTime.now().toUtc();
      final due = _repository.dueMonitors(at);

      for (var i = 0; i < due.length; i += _maxConcurrent) {
        final batch = due.skip(i).take(_maxConcurrent);
        await Future.wait(batch.map(_checkOne));
      }
    } finally {
      _running = false;
    }
  }

  Future<void> _checkOne(Monitor monitor) async {
    try {
      await _repository.checkNow(monitor.id);
      final update = _repository.lastUpdate;
      if (update == null || !update.changed) return;
      await _announce(update);
    } catch (error) {
      debugPrint('Uplert: check failed for ${monitor.name} ($error)');
    }
  }

  Future<void> _announce(MonitorStatusUpdate update) async {
    final monitor = update.monitor;
    if (_repository.isMuted(monitor.id)) return;

    final (type, title, body) = switch (update) {
      _ when update.wentDown => (
          AlertType.wentDown,
          '${monitor.name} is down',
          _reason(update) ?? 'The last check did not succeed.',
        ),
      _ when update.recovered => (
          AlertType.recovered,
          '${monitor.name} is back up',
          'Responded in ${monitor.lastResponseTimeMs ?? 0} ms.',
        ),
      _ => (null, '', ''),
    };
    if (type == null) return;

    await _coordinator.deliver(
      PushPayload(
        type: type,
        monitorId: monitor.id,
        monitorName: monitor.name,
        priority: monitor.priority,
        soundId: monitor.soundId ?? 'chime',
        title: title,
        body: body,
        bypassQuietHours: monitor.bypassQuietHours,
        deepLink: '/app/monitors/${monitor.id}',
      ),
    );
  }

  String? _reason(MonitorStatusUpdate update) {
    final latest = _repository.latestCheck(update.monitor.id);
    return latest?.errorMessage;
  }
}
