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
import 'incidents_list_controller.dart';
import 'incident_timeline.dart';

class IncidentsScreen extends ConsumerStatefulWidget {
  const IncidentsScreen({super.key});

  @override
  ConsumerState<IncidentsScreen> createState() => _IncidentsScreenState();
}

class _IncidentsScreenState extends ConsumerState<IncidentsScreen> {
  IncidentFilter _filter = IncidentFilter.all;

  Future<void> _refresh() async {
    ref.invalidate(incidentsListProvider(_filter));
    await ref.read(incidentsListProvider(_filter).future);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final async = ref.watch(incidentsListProvider(_filter));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navIncidents)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              tokens.space4,
              tokens.space2,
              tokens.space4,
              tokens.space2,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final filter in IncidentFilter.values)
                    Padding(
                      padding: EdgeInsets.only(right: tokens.space2),
                      child: FilterChip(
                        label: Text(_filterLabel(l10n, filter)),
                        selected: _filter == filter,
                        onSelected: (_) => setState(() => _filter = filter),
                        showCheckmark: false,
                      ),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: async.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => ErrorState(
                title: l10n.errorGenericTitle,
                body: l10n.errorGenericBody,
                retryLabel: l10n.retry,
                onRetry: _refresh,
              ),
              data: (page) {
                if (page.items.isEmpty) {
                  return EmptyState(
                    title: l10n.noIncidentsTitle,
                    body: l10n.noIncidentsBody,
                  );
                }
                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(vertical: tokens.space2),
                    itemCount: page.items.length,
                    separatorBuilder: (_, _) => Divider(
                      height: 1,
                      indent: tokens.space4,
                    ),
                    itemBuilder: (context, index) {
                      final incident = page.items[index];
                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => context.push(
                            Routes.incidentDetailPath(incident.id),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: tokens.space4,
                              vertical: tokens.space3,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        incident.monitorName ??
                                            incident.monitorId,
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    IncidentStatusPill(status: incident.status),
                                  ],
                                ),
                                SizedBox(height: tokens.space1),
                                Text(
                                  incident.cause ?? '—',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                SizedBox(height: tokens.space2),
                                Wrap(
                                  spacing: tokens.space2,
                                  runSpacing: tokens.space1,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    IncidentSeverityPill(
                                      severity: incident.severity,
                                    ),
                                    Text(
                                      formatIncidentDuration(l10n, incident),
                                      style: theme.textTheme.labelSmall,
                                    ),
                                    Text(
                                      DateFormat.MMMd().add_Hm().format(
                                            incident.startedAt.toLocal(),
                                          ),
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                        color: theme
                                            .colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                                if (incident.status == IncidentStatus.open)
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: () async {
                                        await ref
                                            .read(incidentRepositoryProvider)
                                            .acknowledge(incident.id);
                                        ref.invalidate(
                                          incidentsListProvider(_filter),
                                        );
                                      },
                                      child: Text(l10n.acknowledge),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _filterLabel(AppLocalizations l10n, IncidentFilter filter) =>
      switch (filter) {
        IncidentFilter.all => l10n.filterAll,
        IncidentFilter.open => l10n.incidentStatusOpen,
        IncidentFilter.acknowledged => l10n.incidentStatusAcknowledged,
        IncidentFilter.resolved => l10n.incidentStatusResolved,
      };
}
