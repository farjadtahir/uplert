import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/providers.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../l10n/app_localizations.dart';
import '../../monitors/domain/monitor_repository.dart';
import 'widgets/dashboard_hero.dart';
import 'widgets/monitor_list_card.dart';

final dashboardSummaryProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(monitorRepositoryProvider).getDashboardSummary();
});

final dashboardMonitorsProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(monitorRepositoryProvider).listMonitors(
        const MonitorListQuery(pageSize: 100, sort: MonitorSort.status),
      );
});

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  DashboardFilter _filter = DashboardFilter.all;

  Future<void> _refresh() async {
    ref.invalidate(dashboardSummaryProvider);
    ref.invalidate(dashboardMonitorsProvider);
    await ref.read(dashboardMonitorsProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final summaryAsync = ref.watch(dashboardSummaryProvider);
    final monitorsAsync = ref.watch(dashboardMonitorsProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: RefreshIndicator(
        onRefresh: _refresh,
        edgeOffset: MediaQuery.paddingOf(context).top + tokens.space8,
        child: summaryAsync.when(
          loading: () => const _DashboardSkeleton(),
          error: (_, _) => ErrorState(
            title: l10n.errorGenericTitle,
            body: l10n.errorGenericBody,
            retryLabel: l10n.retry,
            onRetry: _refresh,
          ),
          data: (summary) {
            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverToBoxAdapter(
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        tokens.space4,
                        tokens.space2,
                        tokens.space2,
                        tokens.space2,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.navDashboard,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.search,
                            onPressed: () {},
                            icon: const Icon(Icons.search_rounded),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    tokens.space4,
                    0,
                    tokens.space4,
                    tokens.space3,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: DashboardHeroCard(summary: summary),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: tokens.space4),
                  sliver: SliverToBoxAdapter(
                    child: DashboardStatGrid(summary: summary),
                  ),
                ),
                if (summary.down > 0 || summary.degraded > 0)
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      tokens.space4,
                      tokens.space3,
                      tokens.space4,
                      0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: DashboardAlertBanner(
                        downCount: summary.down,
                        degradedCount: summary.degraded,
                      ),
                    ),
                  ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    tokens.space4,
                    tokens.space5,
                    tokens.space4,
                    tokens.space2,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Row(
                      children: [
                        Text(
                          l10n.monitorsSection,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Spacer(),
                        monitorsAsync.maybeWhen(
                          data: (page) => Text(
                            l10n.monitorsCount(page.total),
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          orElse: () => const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: tokens.space4),
                  sliver: SliverToBoxAdapter(
                    child: _FilterBar(
                      selected: _filter,
                      onChanged: (value) => setState(() => _filter = value),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: tokens.space3)),
                monitorsAsync.when(
                  loading: () => SliverPadding(
                    padding: EdgeInsets.all(tokens.space5),
                    sliver: const SliverToBoxAdapter(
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
                    final monitors =
                        applyDashboardFilter(page.items, _filter);
                    if (monitors.isEmpty) {
                      return SliverFillRemaining(
                        hasScrollBody: false,
                        child: EmptyState(
                          title: l10n.emptyMonitorsTitle,
                          body: l10n.emptyMonitorsBody,
                          actionLabel: l10n.emptyMonitorsAction,
                          onAction: () {},
                        ),
                      );
                    }
                    return SliverList.builder(
                      itemCount: monitors.length,
                      itemBuilder: (context, index) {
                        final monitor = monitors[index];
                        return MonitorListCard(
                          monitor: monitor,
                          onTap: () => context.push(
                            Routes.monitorDetailPath(monitor.id),
                          ),
                        );
                      },
                    );
                  },
                ),
                SliverToBoxAdapter(child: SizedBox(height: tokens.space6)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.selected,
    required this.onChanged,
  });

  final DashboardFilter selected;
  final ValueChanged<DashboardFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _FilterChip(
            label: l10n.filterAll,
            selected: selected == DashboardFilter.all,
            onTap: () => onChanged(DashboardFilter.all),
          ),
          _FilterChip(
            label: l10n.statusDown,
            selected: selected == DashboardFilter.down,
            onTap: () => onChanged(DashboardFilter.down),
          ),
          _FilterChip(
            label: l10n.statusDegraded,
            selected: selected == DashboardFilter.degraded,
            onTap: () => onChanged(DashboardFilter.degraded),
          ),
          _FilterChip(
            label: l10n.statusPaused,
            selected: selected == DashboardFilter.paused,
            onTap: () => onChanged(DashboardFilter.paused),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Padding(
      padding: EdgeInsets.only(right: tokens.space2),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        showCheckmark: false,
        labelStyle: TextStyle(
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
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
    final shimmer = Theme.of(context).colorScheme.surfaceContainerHighest;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.all(tokens.space4),
      children: [
        Container(
          height: 140,
          decoration: BoxDecoration(
            color: shimmer,
            borderRadius: BorderRadius.circular(tokens.radiusLg),
          ),
        ),
        SizedBox(height: tokens.space3),
        Row(
          children: List.generate(
            4,
            (_) => Expanded(
              child: Container(
                height: 84,
                margin: EdgeInsets.only(right: tokens.space2),
                decoration: BoxDecoration(
                  color: shimmer,
                  borderRadius: BorderRadius.circular(tokens.radiusMd),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: tokens.space5),
        ...List.generate(
          5,
          (_) => Padding(
            padding: EdgeInsets.only(bottom: tokens.space3),
            child: Container(
              height: tokens.listRowHeightComfortable + tokens.space4,
              decoration: BoxDecoration(
                color: shimmer,
                borderRadius: BorderRadius.circular(tokens.radiusMd),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
