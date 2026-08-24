import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/features/incidents/data/mock_incident_repository.dart';
import 'package:uplert/features/incidents/domain/incident_repository.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';

void main() {
  late MockSeed seed;
  late MockIncidentRepository repo;

  setUp(() {
    seed = MockSeed(monitorCount: 20);
    repo = MockIncidentRepository(seed);
  });

  test('listIncidents filters by status', () async {
    final open = await repo.listIncidents(
      const IncidentListQuery(status: 'open'),
    );
    expect(
      open.items.every((i) => i.status == IncidentStatus.open),
      isTrue,
    );

    final resolved = await repo.listIncidents(
      const IncidentListQuery(status: 'resolved'),
    );
    expect(
      resolved.items.every((i) => i.status == IncidentStatus.resolved),
      isTrue,
    );
  });

  test('acknowledge updates incident status', () async {
    final open = await repo.listIncidents(
      const IncidentListQuery(status: 'open'),
    );
    expect(open.items, isNotEmpty);

    final id = open.items.first.id;
    final updated = await repo.acknowledge(id, note: 'Investigating');

    expect(updated.status, IncidentStatus.acknowledged);
    expect(updated.acknowledgedAt, isNotNull);
    expect(updated.rootCauseNote, 'Investigating');
  });

  test('resolve closes incident with root cause', () async {
    final page = await repo.listIncidents(const IncidentListQuery());
    final target = page.items.firstWhere(
      (i) => i.status != IncidentStatus.resolved,
    );

    final resolved = await repo.resolve(
      target.id,
      rootCauseNote: 'DNS misconfiguration',
    );

    expect(resolved.status, IncidentStatus.resolved);
    expect(resolved.resolvedAt, isNotNull);
    expect(resolved.rootCauseNote, 'DNS misconfiguration');
  });
}
