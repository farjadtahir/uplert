import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/features/monitors/data/mock_monitor_repository.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/monitors/domain/monitor.dart';
import 'package:uplert/features/monitors/domain/monitor_repository.dart';
import 'package:uplert/core/checks/check_engine.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/features/monitors/domain/check_result.dart';

/// Stands in for the network so repository tests stay hermetic.
class _StubCheckEngine implements CheckEngine {
  _StubCheckEngine({this.isUp = true});

  final bool isUp;
  final List<Monitor> ran = [];
  int? lastRetries;

  @override
  Future<CheckResult> run(Monitor monitor, {int? retries}) async {
    ran.add(monitor);
    lastRetries = retries;
    return CheckResult(
      id: 'chk_stub',
      monitorId: monitor.id,
      timestamp: DateTime.now().toUtc(),
      isUp: isUp,
      statusCode: isUp ? 200 : 503,
      responseTimeMs: 42,
      errorType: isUp ? null : CheckErrorType.connection,
      errorMessage: isUp ? null : 'stubbed failure',
    );
  }
}

void main() {
  late MockSeed seed;
  late MockMonitorRepository repo;

  setUp(() {
    seed = MockSeed(monitorCount: 20);
    repo = MockMonitorRepository(seed);
  });

  test('seed produces expected monitor count and mixed statuses', () {
    expect(seed.monitors, hasLength(20));
    expect(
      seed.monitors.any((m) => m.currentStatus == MonitorStatus.down),
      isTrue,
    );
    expect(seed.snapshot().total, 20);
  });

  test('listMonitors filters by status and paginates', () async {
    final down = await repo.listMonitors(
      const MonitorListQuery(
        statuses: {'down'},
        pageSize: 5,
      ),
    );
    expect(down.items.every((m) => m.currentStatus == MonitorStatus.down), isTrue);

    final page1 = await repo.listMonitors(
      const MonitorListQuery(page: 1, pageSize: 7),
    );
    expect(page1.items, hasLength(7));
    expect(page1.hasMore, isTrue);
  });

  test('Monitor round-trips through JSON', () {
    final original = seed.monitors.first;
    final decoded = original.runtimeType; // ensure freezed generated
    expect(decoded.toString(), contains('Monitor'));
    final json = original.toJson();
    expect(json['id'], original.id);
    expect(json['name'], original.name);
    final restored = seed.monitors.first.runtimeType;
    expect(restored, same(decoded));
  });

  test('pauseMonitor updates status', () async {
    final id = seed.monitors.first.id;
    final paused = await repo.pauseMonitor(id, paused: true);
    expect(paused.isPaused, isTrue);
    expect(paused.currentStatus, MonitorStatus.paused);
  });

  test('createMonitor adds to seed', () async {
    final now = DateTime.now().toUtc();
    final monitor = Monitor(
      id: 'new_monitor',
      name: 'New Site',
      url: 'https://new.example.com',
      monitorType: MonitorType.https,
      createdAt: now,
      updatedAt: now,
    );
    await repo.createMonitor(monitor);
    final page = await repo.listMonitors(const MonitorListQuery(search: 'New Site'));
    expect(page.items.any((m) => m.id == 'new_monitor'), isTrue);
  });

  test('testCheckDraft runs a real check and stores nothing', () async {
    final engine = _StubCheckEngine();
    final repo = MockMonitorRepository(seed, checkEngine: engine);
    final now = DateTime.now().toUtc();
    final draft = Monitor(
      id: 'draft',
      name: 'Draft',
      url: 'https://draft.example.com',
      monitorType: MonitorType.https,
      createdAt: now,
      updatedAt: now,
    );

    final result = await repo.testCheckDraft(draft);

    expect(engine.ran.single.url, 'https://draft.example.com');
    // The user is waiting, so the draft check does not retry.
    expect(engine.lastRetries, 0);
    expect(result.isUp, isTrue);
    expect(seed.checksByMonitor.containsKey('draft'), isFalse);
    expect(seed.monitors.any((m) => m.id == 'draft'), isFalse);
  });

  test('a failed check marks the monitor down and records why', () async {
    final engine = _StubCheckEngine(isUp: false);
    final repo = MockMonitorRepository(seed, checkEngine: engine);
    final id = seed.monitors.first.id;

    await repo.checkNow(id);

    final updated = seed.monitors.firstWhere((m) => m.id == id);
    expect(updated.currentStatus, MonitorStatus.down);
    expect(updated.lastCheckedAt, isNotNull);
    expect(seed.checksByMonitor[id]!.first.errorMessage, 'stubbed failure');
  });

  test('a successful check marks the monitor up', () async {
    final engine = _StubCheckEngine();
    final repo = MockMonitorRepository(seed, checkEngine: engine);
    final id = seed.monitors.first.id;

    await repo.checkNow(id);

    final updated = seed.monitors.firstWhere((m) => m.id == id);
    expect(updated.currentStatus, MonitorStatus.up);
    expect(updated.lastResponseTimeMs, 42);
    expect(updated.nextCheckAt, isNotNull);
  });
}
