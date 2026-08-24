import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/enums.dart';

part 'incident.freezed.dart';
part 'incident.g.dart';

@freezed
abstract class Incident with _$Incident {
  const factory Incident({
    required String id,
    required String monitorId,
    required DateTime startedAt,
    DateTime? resolvedAt,
    int? durationSeconds,
    String? cause,
    required IncidentSeverity severity,
    @Default(IncidentStatus.open) IncidentStatus status,
    String? acknowledgedBy,
    DateTime? acknowledgedAt,
    String? rootCauseNote,
    @Default(<String>[]) List<String> affectedRegions,
    /// Denormalised for list display.
    String? monitorName,
  }) = _Incident;

  factory Incident.fromJson(Map<String, dynamic> json) =>
      _$IncidentFromJson(json);
}
