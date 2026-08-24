import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/analytics_repository.dart';
import 'widgets/availability_donut_chart.dart';
import 'widgets/incident_frequency_chart.dart';
import 'widgets/uptime_bar_chart.dart';

final analyticsSummaryProvider =
    FutureProvider.autoDispose.family<AnalyticsSummary, String>((ref, range) {
  return ref.watch(analyticsRepositoryProvider).getSummary(range);
});

final analyticsUptimeProvider =
    FutureProvider.autoDispose.family<List<MonitorUptimeStat>, String>(
  (ref, range) {
    return ref
        .watch(analyticsRepositoryProvider)
        .getUptimeByMonitor(range, limit: 8);
  },
);

final analyticsSlowestProvider =
    FutureProvider.autoDispose.family<List<MonitorUptimeStat>, String>(
  (ref, range) {
    return ref.watch(analyticsRepositoryProvider).getSlowestMonitors(range);
  },
);

final analyticsIncidentFrequencyProvider =
    FutureProvider.autoDispose.family<List<IncidentFrequencyBucket>, String>(
  (ref, range) {
    return ref.watch(analyticsRepositoryProvider).getIncidentFrequency(range);
  },
);

class AnalyticsScreen extends ConsumerStatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  ConsumerState<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends ConsumerState<AnalyticsScreen> {
  String _range = '7d';

  Future<void> _refresh() async {
    ref.invalidate(analyticsSummaryProvider(_range));
    ref.invalidate(analyticsUptimeProvider(_range));
    ref.invalidate(analyticsSlowestProvider(_range));
    ref.invalidate(analyticsIncidentFrequencyProvider(_range));
    await ref.read(analyticsSummaryProvider(_range).future);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final summaryAsync = ref.watch(analyticsSummaryProvider(_range));
    final uptimeAsync = ref.watch(analyticsUptimeProvider(_range));
    final slowestAsync = ref.watch(analyticsSlowestProvider(_range));
    final frequencyAsync =
        ref.watch(analyticsIncidentFrequencyProvider(_range));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.analyticsTitle)),
      body: summaryAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => ErrorState(
          title: l10n.errorGenericTitle,
          body: l10n.errorGenericBody,
          retryLabel: l10n.retry,
          onRetry: _refresh,
        ),
        data: (summary) {
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              padding: EdgeInsets.all(tokens.space4),
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final range in const ['24h', '7d', '30d'])
                        Padding(
                          padding: EdgeInsets.only(right: tokens.space2),
                          child: FilterChip(
                            label: Text(_rangeLabel(l10n, range)),
                            selected: _range == range,
                            onSelected: (_) => setState(() => _range = range),
                            showCheckmark: false,
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(height: tokens.space4),
                Text(
                  l10n.analyticsAvailabilitySection,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: tokens.space3),
                AvailabilityDonutChart(summary: summary),
                SizedBox(height: tokens.space5),
                Text(
                  l10n.analyticsUptimeByMonitor,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: tokens.space3),
                uptimeAsync.when(
                  loading: () => const LinearProgressIndicator(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (stats) => UptimeBarChart(stats: stats),
                ),
                SizedBox(height: tokens.space5),
                Text(
                  l10n.analyticsIncidentFrequency,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: tokens.space3),
                frequencyAsync.when(
                  loading: () => const LinearProgressIndicator(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (buckets) => IncidentFrequencyChart(buckets: buckets),
                ),
                SizedBox(height: tokens.space5),
                Text(
                  l10n.analyticsSlowestMonitors,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: tokens.space2),
                slowestAsync.when(
                  loading: () => const LinearProgressIndicator(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (stats) {
                    if (stats.isEmpty) {
                      return Text(
                        l10n.noChecksYet,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      );
                    }
                    return Column(
                      children: [
                        for (final stat in stats)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(stat.monitorName),
                            trailing: Text(
                              stat.avgResponseMs != null
                                  ? l10n.msUnit(stat.avgResponseMs!)
                                  : '—',
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _rangeLabel(AppLocalizations l10n, String range) => switch (range) {
        '24h' => l10n.analyticsRange24h,
        '30d' => l10n.analyticsRange30d,
        _ => l10n.analyticsRange7d,
      };
}
