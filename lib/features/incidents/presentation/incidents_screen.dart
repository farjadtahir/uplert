import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/di/providers.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/incident_repository.dart';

final incidentsProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(incidentRepositoryProvider).listIncidents(
        const IncidentListQuery(pageSize: 100),
      );
});

class IncidentsScreen extends ConsumerWidget {
  const IncidentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final async = ref.watch(incidentsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navIncidents)),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => ErrorState(
          title: l10n.errorGenericTitle,
          body: l10n.errorGenericBody,
          retryLabel: l10n.retry,
          onRetry: () => ref.invalidate(incidentsProvider),
        ),
        data: (page) {
          if (page.items.isEmpty) {
            return EmptyState(
              title: l10n.noIncidentsTitle,
              body: l10n.noIncidentsBody,
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(incidentsProvider);
              await ref.read(incidentsProvider.future);
            },
            child: ListView.separated(
              itemCount: page.items.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final incident = page.items[index];
                return ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: tokens.space4,
                    vertical: tokens.space1,
                  ),
                  title: Text(incident.monitorName ?? incident.monitorId),
                  subtitle: Text(
                    [
                      incident.status.name,
                      incident.severity.name,
                      DateFormat.MMMd().add_Hm().format(
                            incident.startedAt.toLocal(),
                          ),
                    ].join(' · '),
                  ),
                  trailing: incident.status.name == 'open'
                      ? TextButton(
                          onPressed: () async {
                            await ref
                                .read(incidentRepositoryProvider)
                                .acknowledge(incident.id);
                            ref.invalidate(incidentsProvider);
                          },
                          child: Text(l10n.acknowledge),
                        )
                      : null,
                  onTap: () =>
                      context.push(Routes.incidentDetailPath(incident.id)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
