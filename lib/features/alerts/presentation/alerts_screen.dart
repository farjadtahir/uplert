import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/enums.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/presentation/app_shell.dart';
import '../domain/alert_history_item.dart';

enum AlertFilter { all, unread, wentDown, recovered, degraded, ssl }

String? _alertFilterType(AlertFilter filter) => switch (filter) {
      AlertFilter.all || AlertFilter.unread => null,
      AlertFilter.wentDown => AlertType.wentDown.name,
      AlertFilter.recovered => AlertType.recovered.name,
      AlertFilter.degraded => AlertType.degraded.name,
      AlertFilter.ssl => AlertType.sslExpiring.name,
    };

final alertsProvider = FutureProvider.autoDispose
    .family<List<AlertHistoryItem>, AlertFilter>((ref, filter) {
  return ref.watch(alertRepositoryProvider).listAlertHistory(
        unreadOnly: filter == AlertFilter.unread ? true : null,
        type: _alertFilterType(filter),
      );
});

class AlertsScreen extends ConsumerStatefulWidget {
  const AlertsScreen({super.key});

  @override
  ConsumerState<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends ConsumerState<AlertsScreen> {
  AlertFilter _filter = AlertFilter.all;

  Future<void> _refresh() async {
    ref.invalidate(alertsProvider(_filter));
    await ref.read(alertsProvider(_filter).future);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final async = ref.watch(alertsProvider(_filter));

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navAlerts),
        actions: [
          TextButton(
            onPressed: () async {
              await ref.read(alertRepositoryProvider).clearAll();
              ref.invalidate(alertsProvider(_filter));
              ref.invalidate(unreadAlertsCountProvider);
            },
            child: Text(l10n.clearAll),
          ),
        ],
      ),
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
                  for (final filter in AlertFilter.values)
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
              data: (items) {
                if (items.isEmpty) {
                  return EmptyState(
                    title: l10n.noAlertsTitle,
                    body: l10n.noAlertsBody,
                  );
                }

                final grouped = _groupByDay(items);

                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView.builder(
                    padding: EdgeInsets.only(bottom: tokens.space4),
                    itemCount: grouped.length,
                    itemBuilder: (context, index) {
                      final entry = grouped[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                              tokens.space4,
                              tokens.space3,
                              tokens.space4,
                              tokens.space1,
                            ),
                            child: Text(
                              _dayHeader(l10n, entry.key),
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          for (final alert in entry.value)
                            ListTile(
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: tokens.space4,
                              ),
                              leading: Icon(
                                alert.isRead
                                    ? Icons.notifications_none
                                    : Icons.notifications_active,
                                color: alert.isRead
                                    ? theme.colorScheme.onSurfaceVariant
                                    : theme.colorScheme.primary,
                              ),
                              title: Text(alert.title ?? _alertTypeLabel(l10n, alert.type)),
                              subtitle: Text(
                                [
                                  alert.monitorName ?? alert.monitorId,
                                  DateFormat.jm().format(
                                    alert.deliveredAt.toLocal(),
                                  ),
                                ].join(' · '),
                              ),
                              onTap: () async {
                                await ref
                                    .read(alertRepositoryProvider)
                                    .markRead(alert.id);
                                ref.invalidate(alertsProvider(_filter));
                                ref.invalidate(unreadAlertsCountProvider);
                                if (!context.mounted) return;
                                context.push(
                                  Routes.fromAlert(
                                    monitorId: alert.monitorId,
                                    incidentId: alert.incidentId,
                                  ),
                                );
                              },
                            ),
                        ],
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

  List<MapEntry<DateTime, List<AlertHistoryItem>>> _groupByDay(
    List<AlertHistoryItem> items,
  ) {
    final map = <DateTime, List<AlertHistoryItem>>{};
    for (final alert in items) {
      final local = alert.deliveredAt.toLocal();
      final day = DateTime(local.year, local.month, local.day);
      map.putIfAbsent(day, () => []).add(alert);
    }
    final keys = map.keys.toList()..sort((a, b) => b.compareTo(a));
    return keys.map((k) => MapEntry(k, map[k]!)).toList();
  }

  String _dayHeader(AppLocalizations l10n, DateTime day) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    if (day == today) return l10n.today;
    if (day == yesterday) return l10n.yesterday;
    return DateFormat.yMMMd().format(day);
  }

  String _filterLabel(AppLocalizations l10n, AlertFilter filter) =>
      switch (filter) {
        AlertFilter.all => l10n.filterAll,
        AlertFilter.unread => l10n.alertFilterUnread,
        AlertFilter.wentDown => l10n.alertTypeWentDown,
        AlertFilter.recovered => l10n.alertTypeRecovered,
        AlertFilter.degraded => l10n.alertTypeDegraded,
        AlertFilter.ssl => l10n.alertTypeSsl,
      };

  String _alertTypeLabel(AppLocalizations l10n, AlertType type) =>
      switch (type) {
        AlertType.wentDown => l10n.alertTypeWentDown,
        AlertType.recovered => l10n.alertTypeRecovered,
        AlertType.degraded => l10n.alertTypeDegraded,
        AlertType.sslExpiring => l10n.alertTypeSsl,
        AlertType.sslInvalid => l10n.alertTypeSslInvalid,
        AlertType.domainExpiring => l10n.alertTypeDomain,
        AlertType.keywordMissing => l10n.alertTypeKeyword,
        AlertType.unexpectedStatusCode => l10n.alertTypeStatusCode,
        AlertType.checkErrored => l10n.alertTypeCheckError,
        AlertType.maintenanceStarted => l10n.alertTypeMaintenanceStart,
        AlertType.maintenanceEnded => l10n.alertTypeMaintenanceEnd,
      };
}
