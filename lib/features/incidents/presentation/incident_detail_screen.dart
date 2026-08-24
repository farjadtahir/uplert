import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/di/providers.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/incident.dart';

final incidentDetailProvider =
    FutureProvider.autoDispose.family<Incident, String>((ref, id) {
  return ref.watch(incidentRepositoryProvider).getIncident(id);
});

class IncidentDetailScreen extends ConsumerWidget {
  const IncidentDetailScreen({required this.incidentId, super.key});

  final String incidentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final async = ref.watch(incidentDetailProvider(incidentId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navIncidents)),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => ErrorState(
          title: l10n.errorGenericTitle,
          body: l10n.errorGenericBody,
          retryLabel: l10n.retry,
          onRetry: () => ref.invalidate(incidentDetailProvider(incidentId)),
        ),
        data: (incident) {
          return ListView(
            padding: EdgeInsets.all(tokens.space4),
            children: [
              Text(
                incident.monitorName ?? incident.monitorId,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(height: tokens.space2),
              Text(incident.cause ?? '—'),
              SizedBox(height: tokens.space4),
              Text(
                DateFormat.yMMMd().add_Hm().format(incident.startedAt.toLocal()),
              ),
              if (incident.resolvedAt != null)
                Text(
                  DateFormat.yMMMd()
                      .add_Hm()
                      .format(incident.resolvedAt!.toLocal()),
                ),
              SizedBox(height: tokens.space5),
              if (incident.status.name != 'resolved')
                FilledButton(
                  onPressed: () async {
                    await ref
                        .read(incidentRepositoryProvider)
                        .acknowledge(incident.id);
                    ref.invalidate(incidentDetailProvider(incidentId));
                  },
                  child: Text(l10n.acknowledge),
                ),
            ],
          );
        },
      ),
    );
  }
}
