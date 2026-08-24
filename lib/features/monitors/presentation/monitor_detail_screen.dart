import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/di/providers.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../core/widgets/status_pill.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/monitor.dart';

final monitorDetailProvider =
    FutureProvider.autoDispose.family<Monitor, String>((ref, id) {
  return ref.watch(monitorRepositoryProvider).getMonitor(id);
});

class MonitorDetailScreen extends ConsumerWidget {
  const MonitorDetailScreen({required this.monitorId, super.key});

  final String monitorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final async = ref.watch(monitorDetailProvider(monitorId));

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navDashboard),
        actions: [
          IconButton(
            tooltip: l10n.edit,
            onPressed: () {},
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => ErrorState(
          title: l10n.errorGenericTitle,
          body: l10n.errorGenericBody,
          retryLabel: l10n.retry,
          onRetry: () => ref.invalidate(monitorDetailProvider(monitorId)),
        ),
        data: (monitor) {
          final next = monitor.nextCheckAt;
          final nextLabel = next == null
              ? '—'
              : l10n.nextCheckIn(
                  DateFormat.Hm().format(next.toLocal()),
                );
          return ListView(
            padding: EdgeInsets.all(tokens.space4),
            children: [
              Text(
                monitor.name,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              SizedBox(height: tokens.space2),
              Text(
                monitor.url,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              SizedBox(height: tokens.space4),
              Row(
                children: [
                  StatusPill(status: monitor.currentStatus),
                  SizedBox(width: tokens.space3),
                  Text(
                    '${monitor.uptimePercent24h.toStringAsFixed(2)}% ${l10n.uptime}',
                  ),
                ],
              ),
              SizedBox(height: tokens.space2),
              Text(nextLabel),
              SizedBox(height: tokens.space5),
              Text(
                l10n.responseTime,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(height: tokens.space2),
              Text(
                monitor.lastResponseTimeMs == null
                    ? '—'
                    : l10n.msUnit(monitor.lastResponseTimeMs!),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: tokens.space2),
              Text(
                l10n.comingInLaterPhase,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              SizedBox(height: tokens.space6),
              Wrap(
                spacing: tokens.space2,
                runSpacing: tokens.space2,
                children: [
                  FilledButton.tonal(
                    onPressed: () async {
                      await ref
                          .read(monitorRepositoryProvider)
                          .checkNow(monitor.id);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.checkNow)),
                        );
                      }
                      ref.invalidate(monitorDetailProvider(monitorId));
                    },
                    child: Text(l10n.checkNow),
                  ),
                  OutlinedButton(
                    onPressed: () async {
                      await ref.read(monitorRepositoryProvider).pauseMonitor(
                            monitor.id,
                            paused: !monitor.isPaused,
                          );
                      ref.invalidate(monitorDetailProvider(monitorId));
                    },
                    child: Text(monitor.isPaused ? l10n.resume : l10n.pause),
                  ),
                ],
              ),
              SizedBox(height: tokens.space4),
              TextButton(
                onPressed: () => context.pop(),
                child: Text(l10n.cancel),
              ),
            ],
          );
        },
      ),
    );
  }
}
