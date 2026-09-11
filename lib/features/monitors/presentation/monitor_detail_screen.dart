import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/di/providers.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../core/widgets/status_pill.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/presentation/dashboard_list_controller.dart';
import '../../incidents/domain/incident_repository.dart';
import '../domain/check_result.dart';
import '../domain/monitor.dart';
import '../domain/ssl_info.dart';
import 'widgets/recent_checks_list.dart';
import 'widgets/response_time_chart.dart';
import 'widgets/ssl_info_card.dart';
import 'widgets/status_timeline.dart';

final monitorDetailProvider =
    FutureProvider.autoDispose.family<Monitor, String>((ref, id) {
  return ref.watch(monitorRepositoryProvider).getMonitor(id);
});

final monitorChecksProvider =
    FutureProvider.autoDispose.family<List<CheckResult>, String>((ref, id) async {
  final now = DateTime.now().toUtc();
  return ref.read(monitorRepositoryProvider).getCheckResults(
        id,
        from: now.subtract(const Duration(hours: 24)),
        to: now,
      );
});

final monitorSslProvider =
    FutureProvider.autoDispose.family<SslInfo?, String>((ref, id) {
  return ref.watch(monitorRepositoryProvider).getSslInfo(id);
});

final monitorIncidentsProvider =
    FutureProvider.autoDispose.family<IncidentListPage, String>((ref, id) {
  return ref.watch(incidentRepositoryProvider).listIncidents(
        IncidentListQuery(monitorId: id, pageSize: 5),
      );
});

class MonitorDetailScreen extends ConsumerWidget {
  const MonitorDetailScreen({required this.monitorId, super.key});

  final String monitorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final async = ref.watch(monitorDetailProvider(monitorId));
    final checksAsync = ref.watch(monitorChecksProvider(monitorId));
    final sslAsync = ref.watch(monitorSslProvider(monitorId));
    final incidentsAsync = ref.watch(monitorIncidentsProvider(monitorId));

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: async.when(
        // Loading and error states keep their own app bar so the back button
        // stays reachable when the monitor never loads.
        loading: () => const _DetailScaffoldMessage(
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (_, _) => _DetailScaffoldMessage(
          child: ErrorState(
            title: l10n.errorGenericTitle,
            body: l10n.errorGenericBody,
            retryLabel: l10n.retry,
            onRetry: () => ref.invalidate(monitorDetailProvider(monitorId)),
          ),
        ),
        data: (monitor) {
          final next = monitor.nextCheckAt;
          final nextLabel = next == null
              ? '—'
              : l10n.nextCheckIn(DateFormat.Hm().format(next.toLocal()));

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                title: Text(
                  monitor.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => _leaveDetail(context),
                ),
                actions: [
                  IconButton(
                    tooltip: l10n.edit,
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () =>
                        context.push(Routes.editMonitorPath(monitorId)),
                  ),
                  IconButton(
                    tooltip: l10n.delete,
                    icon: Icon(
                      Icons.delete_outline,
                      color: theme.colorScheme.error,
                    ),
                    onPressed: () => _confirmDelete(
                      context,
                      ref,
                      l10n,
                      monitor.name,
                      monitorId,
                    ),
                  ),
                ],
              ),
              SliverPadding(
                padding: EdgeInsets.all(tokens.space4),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Text(
                      monitor.url,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    SizedBox(height: tokens.space3),
                    Row(
                      children: [
                        StatusPill(status: monitor.currentStatus),
                        SizedBox(width: tokens.space3),
                        Text(
                          l10n.uptime24h(
                            monitor.uptimePercent24h.toStringAsFixed(1),
                          ),
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: tokens.space1),
                    Text(
                      nextLabel,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    SizedBox(height: tokens.space5),
                    Text(
                      l10n.responseTime,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: tokens.space2),
                    checksAsync.when(
                      loading: () => const SizedBox(
                        height: 180,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      error: (_, _) => Text(l10n.errorGenericBody),
                      data: (checks) => ResponseTimeChart(checks: checks),
                    ),
                    SizedBox(height: tokens.space5),
                    checksAsync.when(
                      loading: () => const SizedBox.shrink(),
                      error: (_, _) => const SizedBox.shrink(),
                      data: (checks) => StatusTimeline(checks: checks),
                    ),
                    SizedBox(height: tokens.space5),
                    sslAsync.when(
                      loading: () => const SizedBox.shrink(),
                      error: (_, _) => const SizedBox.shrink(),
                      data: (ssl) =>
                          ssl == null ? const SizedBox.shrink() : SslInfoCard(sslInfo: ssl),
                    ),
                    SizedBox(height: tokens.space5),
                    checksAsync.when(
                      loading: () => const SizedBox.shrink(),
                      error: (_, _) => const SizedBox.shrink(),
                      data: (checks) => RecentChecksList(checks: checks),
                    ),
                    SizedBox(height: tokens.space5),
                    incidentsAsync.when(
                      loading: () => const SizedBox.shrink(),
                      error: (_, _) => const SizedBox.shrink(),
                      data: (page) {
                        if (page.items.isEmpty) return const SizedBox.shrink();
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.navIncidents,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: tokens.space2),
                            ...page.items.map(
                              (incident) => ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(incident.cause ?? '—'),
                                subtitle: Text(
                                  DateFormat.MMMd().add_Hm().format(
                                        incident.startedAt.toLocal(),
                                      ),
                                ),
                                trailing: Text(incident.status.name),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: tokens.space5),
                    Wrap(
                      spacing: tokens.space2,
                      runSpacing: tokens.space2,
                      children: [
                        FilledButton.tonal(
                          onPressed: () async {
                            await ref
                                .read(monitorRepositoryProvider)
                                .checkNow(monitor.id);
                            ref.invalidate(monitorDetailProvider(monitorId));
                            ref.invalidate(monitorChecksProvider(monitorId));
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(l10n.checkNow)),
                              );
                            }
                          },
                          child: Text(l10n.checkNow),
                        ),
                        OutlinedButton(
                          onPressed: () async {
                            await ref
                                .read(monitorRepositoryProvider)
                                .pauseMonitor(
                                  monitor.id,
                                  paused: !monitor.isPaused,
                                );
                            ref.invalidate(monitorDetailProvider(monitorId));
                          },
                          child: Text(
                            monitor.isPaused ? l10n.resume : l10n.pause,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: tokens.space6),
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String monitorName,
    String monitorId,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteMonitorTitle),
        content: Text(l10n.deleteMonitorConfirm(monitorName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    await ref.read(monitorRepositoryProvider).deleteMonitor(monitorId);
    ref.invalidate(dashboardListControllerProvider);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.monitorDeleted)),
      );
      // The monitor is gone, so never leave this screen on the stack.
      _leaveDetail(context);
    }
  }
}

/// Returns to the previous screen, falling back to the dashboard when this
/// screen was opened directly (for example from a notification deep link).
void _leaveDetail(BuildContext context) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go(Routes.dashboard);
  }
}

/// Wraps the detail screen's non-data states with a back-capable app bar.
class _DetailScaffoldMessage extends StatelessWidget {
  const _DetailScaffoldMessage({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          backgroundColor: Colors.transparent,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => _leaveDetail(context),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}
