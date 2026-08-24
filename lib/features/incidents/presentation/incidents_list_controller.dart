import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../domain/incident_repository.dart';
import 'incident_timeline.dart';

final incidentsListProvider = FutureProvider.autoDispose
    .family<IncidentListPage, IncidentFilter>((ref, filter) {
  return ref.watch(incidentRepositoryProvider).listIncidents(
        IncidentListQuery(
          status: incidentFilterToStatus(filter),
          pageSize: 100,
        ),
      );
});
