import 'incident.dart';

class IncidentListQuery {
  const IncidentListQuery({
    this.status,
    this.severity,
    this.monitorId,
    this.from,
    this.to,
    this.page = 1,
    this.pageSize = 50,
  });

  final String? status;
  final String? severity;
  final String? monitorId;
  final DateTime? from;
  final DateTime? to;
  final int page;
  final int pageSize;
}

class IncidentListPage {
  const IncidentListPage({
    required this.items,
    required this.total,
    required this.page,
    required this.hasMore,
  });

  final List<Incident> items;
  final int total;
  final int page;
  final bool hasMore;
}

abstract class IncidentRepository {
  Future<IncidentListPage> listIncidents(IncidentListQuery query);

  Future<Incident> getIncident(String id);

  Future<Incident> acknowledge(String id, {String? note});

  Future<void> bulkAcknowledge(List<String> ids);

  Future<Incident> resolve(String id, {String? rootCauseNote});
}
