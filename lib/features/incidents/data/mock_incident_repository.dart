import '../../../core/domain/enums.dart';
import '../../monitors/data/mock_seed.dart';
import '../domain/incident.dart';
import '../domain/incident_repository.dart';

class MockIncidentRepository implements IncidentRepository {
  MockIncidentRepository(this._seed);

  final MockSeed _seed;

  @override
  Future<IncidentListPage> listIncidents(IncidentListQuery query) async {
    await Future<void>.delayed(const Duration(milliseconds: 80));
    var items = List<Incident>.from(_seed.incidents);

    if (query.status != null) {
      items = items.where((i) => i.status.name == query.status).toList();
    }
    if (query.severity != null) {
      items = items.where((i) => i.severity.name == query.severity).toList();
    }
    if (query.monitorId != null) {
      items = items.where((i) => i.monitorId == query.monitorId).toList();
    }
    if (query.from != null) {
      items = items.where((i) => !i.startedAt.isBefore(query.from!)).toList();
    }
    if (query.to != null) {
      items = items.where((i) => !i.startedAt.isAfter(query.to!)).toList();
    }

    items.sort((a, b) => b.startedAt.compareTo(a.startedAt));
    final start = (query.page - 1) * query.pageSize;
    final end = (start + query.pageSize).clamp(0, items.length);
    final pageItems =
        start >= items.length ? <Incident>[] : items.sublist(start, end);

    return IncidentListPage(
      items: pageItems,
      total: items.length,
      page: query.page,
      hasMore: end < items.length,
    );
  }

  @override
  Future<Incident> getIncident(String id) async {
    return _seed.incidents.firstWhere((i) => i.id == id);
  }

  @override
  Future<Incident> acknowledge(String id, {String? note}) async {
    final i = _seed.incidents.indexWhere((e) => e.id == id);
    final updated = _seed.incidents[i].copyWith(
      status: IncidentStatus.acknowledged,
      acknowledgedBy: 'demo@uplert.app',
      acknowledgedAt: DateTime.now().toUtc(),
      rootCauseNote: note ?? _seed.incidents[i].rootCauseNote,
    );
    _seed.incidents[i] = updated;
    return updated;
  }

  @override
  Future<void> bulkAcknowledge(List<String> ids) async {
    for (final id in ids) {
      await acknowledge(id);
    }
  }

  @override
  Future<Incident> resolve(String id, {String? rootCauseNote}) async {
    final i = _seed.incidents.indexWhere((e) => e.id == id);
    final current = _seed.incidents[i];
    final now = DateTime.now().toUtc();
    final updated = current.copyWith(
      status: IncidentStatus.resolved,
      resolvedAt: now,
      durationSeconds: now.difference(current.startedAt).inSeconds,
      rootCauseNote: rootCauseNote ?? current.rootCauseNote,
    );
    _seed.incidents[i] = updated;
    return updated;
  }
}
