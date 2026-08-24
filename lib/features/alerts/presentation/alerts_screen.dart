import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/di/providers.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/presentation/app_shell.dart';

final alertsProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(alertRepositoryProvider).listAlertHistory();
});

class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final async = ref.watch(alertsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navAlerts),
        actions: [
          TextButton(
            onPressed: () async {
              await ref.read(alertRepositoryProvider).clearAll();
              ref.invalidate(alertsProvider);
            },
            child: Text(l10n.clearAll),
          ),
        ],
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => ErrorState(
          title: l10n.errorGenericTitle,
          body: l10n.errorGenericBody,
          retryLabel: l10n.retry,
          onRetry: () => ref.invalidate(alertsProvider),
        ),
        data: (items) {
          if (items.isEmpty) {
            return EmptyState(
              title: l10n.noAlertsTitle,
              body: l10n.noAlertsBody,
            );
          }
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final alert = items[index];
              return ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: tokens.space4,
                ),
                leading: Icon(
                  alert.isRead
                      ? Icons.notifications_none
                      : Icons.notifications_active,
                ),
                title: Text(alert.title ?? alert.type.name),
                subtitle: Text(
                  [
                    alert.monitorName ?? alert.monitorId,
                    DateFormat.MMMd().add_Hm().format(
                          alert.deliveredAt.toLocal(),
                        ),
                  ].join(' · '),
                ),
                onTap: () async {
                  await ref.read(alertRepositoryProvider).markRead(alert.id);
                  ref.invalidate(alertsProvider);
                  ref.invalidate(unreadAlertsCountProvider);
                  if (!context.mounted) return;
                  context.push(
                    Routes.fromAlert(
                      monitorId: alert.monitorId,
                      incidentId: alert.incidentId,
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
