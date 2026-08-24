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
import '../../monitors/domain/monitor.dart';
import '../../monitors/domain/monitor_repository.dart';

final dashboardSummaryProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(monitorRepositoryProvider).getDashboardSummary();
});

final dashboardMonitorsProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(monitorRepositoryProvider).listMonitors(
        const MonitorListQuery(pageSize: 100, sort: MonitorSort.status),
      );
});

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final summaryAsync = ref.watch(dashboardSummaryProvider);
    final monitorsAsync = ref.watch(dashboardMonitorsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: [
          IconButton(
            tooltip: l10n.search,
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(dashboardSummaryProvider);
          ref.invalidate(dashboardMonitorsProvider);
          await ref.read(dashboardMonitorsProvider.future);
        },
        child: summaryAsync.when(
          loading: () => const _DashboardSkeleton(),
          error: (_, _) => ErrorState(
            title: l10n.errorGenericTitle,
            body: l10n.errorGenericBody,
            retryLabel: l10n.retry,
            onRetry: () {
              ref.invalidate(dashboardSummaryProvider);
              ref.invalidate(dashboardMonitorsProvider);
            },
          ),
          data: (summary) {
            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      tokens.space4,
                      tokens.space2,
                      tokens.space4,
                      tokens.space2,
                    ),
                    child: _SummaryHeader(summary: summary),
                  ),
                ),
                if (summary.down > 0)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: tokens.space4),
                      child: _DownBanner(count: summary.down),
                    ),
                  ),
                monitorsAsync.when(
                  loading: () => const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  ),
                  error: (_, _) => SliverFillRemaining(
                    child: ErrorState(
                      title: l10n.errorGenericTitle,
                      body: l10n.errorGenericBody,
                      retryLabel: l10n.retry,
                      onRetry: () =>
                          ref.invalidate(dashboardMonitorsProvider),
                    ),
                  ),
                  data: (page) {
                    if (page.items.isEmpty) {
                      return SliverFillRemaining(
                        child: EmptyState(
                          title: l10n.emptyMonitorsTitle,
                          body: l10n.emptyMonitorsBody,
                          actionLabel: l10n.emptyMonitorsAction,
                          onAction: () {},
                        ),
                      );
                    }
                    return SliverList.builder(
                      itemCount: page.items.length,
                      itemBuilder: (context, index) {
                        final monitor = page.items[index];
                        return _MonitorRow(monitor: monitor);
                      },
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SummaryHeader extends StatelessWidget {
  const _SummaryHeader({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${summary.availabilityPercent.toStringAsFixed(2)}%',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          l10n.availability,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: tokens.space3),
        Wrap(
          spacing: tokens.space2,
          runSpacing: tokens.space2,
          children: [
            _StatChip(label: l10n.totalMonitors, value: '${summary.total}'),
            _StatChip(label: l10n.statusUp, value: '${summary.up}'),
            _StatChip(label: l10n.statusDown, value: '${summary.down}'),
            _StatChip(label: l10n.statusDegraded, value: '${summary.degraded}'),
            _StatChip(label: l10n.statusPaused, value: '${summary.paused}'),
          ],
        ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tokens.space3,
        vertical: tokens.space2,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(tokens.radiusSm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: Theme.of(context).textTheme.titleMedium),
          Text(label, style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
    );
  }
}

class _DownBanner extends StatelessWidget {
  const _DownBanner({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: tokens.space3),
      padding: EdgeInsets.all(tokens.space3),
      decoration: BoxDecoration(
        color: tokens.bannerBackground,
        borderRadius: BorderRadius.circular(tokens.radiusMd),
      ),
      child: Row(
        children: [
          Icon(Icons.error, color: tokens.bannerForeground),
          SizedBox(width: tokens.space2),
          Expanded(
            child: Text(
              l10n.monitorsDownBanner(count),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: tokens.bannerForeground,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonitorRow extends StatelessWidget {
  const _MonitorRow({required this.monitor});

  final Monitor monitor;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final host = Uri.tryParse(monitor.url)?.host ?? monitor.url;
    final relative = monitor.lastCheckedAt == null
        ? '—'
        : DateFormat.Hm().format(monitor.lastCheckedAt!.toLocal());

    return InkWell(
      onTap: () => context.push(Routes.monitorDetailPath(monitor.id)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: tokens.space4,
          vertical: tokens.space3,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    monitor.name,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: tokens.space1),
                  Text(
                    host,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: tokens.space2),
                  Row(
                    children: [
                      StatusPill(status: monitor.currentStatus),
                      SizedBox(width: tokens.space2),
                      Text(
                        relative,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      if (monitor.lastResponseTimeMs != null) ...[
                        SizedBox(width: tokens.space2),
                        Text(
                          l10n.msUnit(monitor.lastResponseTimeMs!),
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: Theme.of(context).colorScheme.outline,
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardSkeleton extends StatelessWidget {
  const _DashboardSkeleton();

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return ListView(
      padding: EdgeInsets.all(tokens.space4),
      children: [
        Container(
          height: 48,
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
        ),
        SizedBox(height: tokens.space4),
        ...List.generate(
          6,
          (_) => Padding(
            padding: EdgeInsets.only(bottom: tokens.space3),
            child: Container(
              height: tokens.listRowHeightComfortable,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(tokens.radiusMd),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
