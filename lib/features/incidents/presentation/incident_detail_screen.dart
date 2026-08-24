import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/enums.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../core/widgets/incident_pills.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/incident.dart';
import 'incident_timeline.dart';
import 'incidents_list_controller.dart';

final incidentDetailProvider =
    FutureProvider.autoDispose.family<Incident, String>((ref, id) {
  return ref.watch(incidentRepositoryProvider).getIncident(id);
});

class IncidentDetailScreen extends ConsumerStatefulWidget {
  const IncidentDetailScreen({required this.incidentId, super.key});

  final String incidentId;

  @override
  ConsumerState<IncidentDetailScreen> createState() =>
      _IncidentDetailScreenState();
}

class _IncidentDetailScreenState extends ConsumerState<IncidentDetailScreen> {
  final _rootCauseController = TextEditingController();

  @override
  void dispose() {
    _rootCauseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final async = ref.watch(incidentDetailProvider(widget.incidentId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navIncidents)),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => ErrorState(
          title: l10n.errorGenericTitle,
          body: l10n.errorGenericBody,
          retryLabel: l10n.retry,
          onRetry: () =>
              ref.invalidate(incidentDetailProvider(widget.incidentId)),
        ),
        data: (incident) {
          if (_rootCauseController.text.isEmpty &&
              incident.rootCauseNote != null) {
            _rootCauseController.text = incident.rootCauseNote!;
          }

          return ListView(
            padding: EdgeInsets.all(tokens.space4),
            children: [
              Text(
                incident.monitorName ?? incident.monitorId,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: tokens.space2),
              Wrap(
                spacing: tokens.space2,
                children: [
                  IncidentStatusPill(status: incident.status),
                  IncidentSeverityPill(severity: incident.severity),
                ],
              ),
              SizedBox(height: tokens.space3),
              Text(
                incident.cause ?? '—',
                style: theme.textTheme.bodyLarge,
              ),
              SizedBox(height: tokens.space2),
              Text(
                l10n.incidentDurationLabel(
                  formatIncidentDuration(l10n, incident),
                ),
                style: theme.textTheme.labelLarge,
              ),
              SizedBox(height: tokens.space5),
              IncidentTimeline(incident: incident),
              if (incident.affectedRegions.isNotEmpty) ...[
                SizedBox(height: tokens.space5),
                Text(
                  l10n.affectedRegions,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: tokens.space1),
                Text(incident.affectedRegions.join(', ')),
              ],
              SizedBox(height: tokens.space5),
              OutlinedButton.icon(
                onPressed: () => context.push(
                  Routes.monitorDetailPath(incident.monitorId),
                ),
                icon: const Icon(Icons.open_in_new),
                label: Text(l10n.viewMonitor),
              ),
              if (incident.status != IncidentStatus.resolved) ...[
                SizedBox(height: tokens.space5),
                TextField(
                  controller: _rootCauseController,
                  decoration: InputDecoration(
                    labelText: l10n.rootCauseNote,
                  ),
                  maxLines: 3,
                ),
                SizedBox(height: tokens.space3),
                Wrap(
                  spacing: tokens.space2,
                  children: [
                    if (incident.status == IncidentStatus.open)
                      FilledButton(
                        onPressed: () async {
                          await ref
                              .read(incidentRepositoryProvider)
                              .acknowledge(
                                incident.id,
                                note: _rootCauseController.text.isEmpty
                                    ? null
                                    : _rootCauseController.text,
                              );
                          ref.invalidate(
                            incidentDetailProvider(widget.incidentId),
                          );
                          for (final f in IncidentFilter.values) {
                            ref.invalidate(incidentsListProvider(f));
                          }
                        },
                        child: Text(l10n.acknowledge),
                      ),
                    OutlinedButton(
                      onPressed: () async {
                        await ref.read(incidentRepositoryProvider).resolve(
                              incident.id,
                              rootCauseNote: _rootCauseController.text.isEmpty
                                  ? null
                                  : _rootCauseController.text,
                            );
                        ref.invalidate(
                          incidentDetailProvider(widget.incidentId),
                        );
                        for (final f in IncidentFilter.values) {
                          ref.invalidate(incidentsListProvider(f));
                        }
                      },
                      child: Text(l10n.resolve),
                    ),
                  ],
                ),
              ] else if (incident.rootCauseNote != null) ...[
                SizedBox(height: tokens.space5),
                Text(
                  l10n.rootCauseNote,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: tokens.space1),
                Text(incident.rootCauseNote!),
                SizedBox(height: tokens.space1),
                Text(
                  DateFormat.yMMMd().add_Hm().format(
                        incident.resolvedAt!.toLocal(),
                      ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
