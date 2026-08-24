import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../l10n/app_localizations.dart';
import '../../monitors/domain/monitor_repository.dart';

final analyticsSummaryProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(monitorRepositoryProvider).getDashboardSummary(range: '7d');
});

final analyticsMonitorsProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(monitorRepositoryProvider).listMonitors(
        const MonitorListQuery(pageSize: 20, sort: MonitorSort.uptime),
      );
});

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final summaryAsync = ref.watch(analyticsSummaryProvider);
    final monitorsAsync = ref.watch(analyticsMonitorsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.analyticsTitle)),
      body: summaryAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => ErrorState(
          title: l10n.errorGenericTitle,
          body: l10n.errorGenericBody,
          retryLabel: l10n.retry,
          onRetry: () {
            ref.invalidate(analyticsSummaryProvider);
            ref.invalidate(analyticsMonitorsProvider);
          },
        ),
        data: (summary) {
          return ListView(
            padding: EdgeInsets.all(tokens.space4),
            children: [
              Text(
                '${summary.availabilityPercent.toStringAsFixed(2)}%',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              Text(l10n.availability),
              SizedBox(height: tokens.space5),
              Text(
                l10n.comingInLaterPhase,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              SizedBox(height: tokens.space5),
              Text(
                l10n.leastReliable,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(height: tokens.space2),
              monitorsAsync.when(
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => const SizedBox.shrink(),
                data: (page) {
                  final sorted = [...page.items]
                    ..sort(
                      (a, b) =>
                          a.uptimePercent24h.compareTo(b.uptimePercent24h),
                    );
                  return Column(
                    children: [
                      for (final m in sorted.take(8))
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(m.name),
                          trailing: Text(
                            '${m.uptimePercent24h.toStringAsFixed(2)}%',
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
