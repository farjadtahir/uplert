import '../../core/domain/enums.dart';
import '../../features/monitors/data/mock_seed.dart';
import 'push_payload.dart';

PushPayload buildSampleDownPayload(MockSeed seed) {
  final monitor = seed.monitors.firstWhere(
    (m) => m.currentStatus == MonitorStatus.down,
    orElse: () => seed.monitors.first,
  );

  return PushPayload(
    type: AlertType.wentDown,
    monitorId: monitor.id,
    priority: monitor.priority,
    soundId: 'siren',
    title: '${monitor.name} is down',
    body: 'Unexpected response from ${monitor.url}',
    bypassQuietHours: monitor.bypassQuietHours,
    deepLink: 'uplert://monitors/${monitor.id}',
    monitorName: monitor.name,
  );
}
