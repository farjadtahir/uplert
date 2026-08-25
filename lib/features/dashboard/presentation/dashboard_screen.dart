import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/connectivity/connectivity_status_provider.dart';
import '../../../core/di/providers.dart';
import '../../../core/domain/enums.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/offline_banner.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../../l10n/app_localizations.dart';
import '../../monitors/domain/monitor_repository.dart';
import '../../settings/presentation/settings_screen.dart';
import 'dashboard_list_controller.dart';
import 'widgets/dashboard_hero.dart';
import 'widgets/monitor_list_card.dart';

final dashboardSummaryProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(monitorRepositoryProvider).getDashboardSummary();
});

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();
  Timer? _debounce;
  bool _showSearch = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final max = _scrollController.position.maxScrollExtent;
    if (_scrollController.position.pixels >= max - 200) {
      ref.read(dashboardListControllerProvider.notifier).loadMore();
    }
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      ref.read(dashboardListControllerProvider.notifier).setSearch(value);
    });
  }

  Future<void> _refresh() async {
    ref.invalidate(dashboardSummaryProvider);
    await ref.read(dashboardListControllerProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final summaryAsync = ref.watch(dashboardSummaryProvider);
    final listState = ref.watch(dashboardListControllerProvider);
    final listController = ref.read(dashboardListControllerProvider.notifier);
    final compact = ref.watch(settingsProvider).maybeWhen(
          data: (s) => s.listDensity == ListDensity.compact,
          orElse: () => false,
        );
    final offline = ref.watch(isOfflineProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: Column(
        children: [
          if (offline) const OfflineBanner(),
          Expanded(
            child: RefreshIndicator(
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
              controller: _scrollController,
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
                            onPressed: () =>
                                setState(() => _showSearch = !_showSearch),
                            icon: Icon(
                              _showSearch
                                  ? Icons.close_rounded
                                  : Icons.search_rounded,
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.emptyMonitorsAction,
                            onPressed: () => context.push(Routes.addMonitor),
                            icon: const Icon(Icons.add_rounded),
                          ),
                          PopupMenuButton<MonitorSort>(
                            tooltip: l10n.sortBy,
                            icon: const Icon(Icons.sort_rounded),
                            onSelected: listController.setSort,
                            itemBuilder: (context) => [
                              _sortItem(l10n, MonitorSort.status, l10n.sortStatus),
                              _sortItem(l10n, MonitorSort.name, l10n.sortName),
                              _sortItem(
                                l10n,
                                MonitorSort.responseTime,
                                l10n.sortResponseTime,
                              ),
                              _sortItem(l10n, MonitorSort.uptime, l10n.sortUptime),
                              _sortItem(
                                l10n,
                                MonitorSort.priority,
                                l10n.sortPriority,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (_showSearch)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        tokens.space4,
                        0,
                        tokens.space4,
                        tokens.space3,
                      ),
                      child: SearchBar(
                        controller: _searchController,
                        hintText: l10n.searchMonitors,
                        leading: const Icon(Icons.search),
                        onChanged: _onSearchChanged,
                        padding: WidgetStatePropertyAll(
                          EdgeInsets.symmetric(horizontal: tokens.space3),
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
                        Text(
                          l10n.monitorsCount(listState.total),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: tokens.space4),
                  sliver: SliverToBoxAdapter(
                    child: _FilterBar(
                      selected: listState.filter,
                      onChanged: listController.setFilter,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: tokens.space3)),
                if (listState.isLoading)
                  SliverPadding(
                    padding: EdgeInsets.all(tokens.space5),
                    sliver: const SliverToBoxAdapter(
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  )
                else if (listState.error != null)
                  SliverFillRemaining(
                    child: ErrorState(
                      title: l10n.errorGenericTitle,
                      body: l10n.errorGenericBody,
                      retryLabel: l10n.retry,
                      onRetry: _refresh,
                    ),
                  )
                else if (listState.monitors.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyState(
                      title: l10n.emptyMonitorsTitle,
                      body: l10n.emptyMonitorsBody,
                      actionLabel: l10n.emptyMonitorsAction,
                      onAction: () => context.push(Routes.addMonitor),
                    ),
                  )
                else
                  SliverList.builder(
                    itemCount: listState.monitors.length +
                        (listState.isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= listState.monitors.length) {
                        return Padding(
                          padding: EdgeInsets.all(tokens.space4),
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }
                      final monitor = listState.monitors[index];
                      return MonitorListCard(
                        monitor: monitor,
                        compact: compact,
                        onTap: () => context.push(
                          Routes.monitorDetailPath(monitor.id),
                        ),
                        onCheckNow: () async {
                          await listController.checkNow(monitor.id);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.checkNow)),
                            );
                          }
                        },
                        onPause: () => listController.pauseMonitor(
                          monitor.id,
                          paused: !monitor.isPaused,
                        ),
                        onMute: () async {
                          await listController.muteMonitor(monitor.id);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.muteOneHour)),
                            );
                          }
                        },
                        onDelete: () => _confirmDeleteMonitor(
                          context,
                          l10n,
                          monitor.name,
                          () async {
                            await listController.deleteMonitor(monitor.id);
                            ref.invalidate(dashboardSummaryProvider);
                          },
                        ),
                      );
                    },
                  ),
                SliverToBoxAdapter(child: SizedBox(height: tokens.space6)),
              ],
            );
          },
        ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDeleteMonitor(
    BuildContext context,
    AppLocalizations l10n,
    String monitorName,
    Future<void> Function() onConfirm,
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
    await onConfirm();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.monitorDeleted)),
      );
    }
  }

  PopupMenuItem<MonitorSort> _sortItem(
    AppLocalizations l10n,
    MonitorSort sort,
    String label,
  ) {
    final selected = ref.read(dashboardListControllerProvider).query.sort;
    return PopupMenuItem(
      value: sort,
      child: Row(
        children: [
          if (selected == sort) const Icon(Icons.check, size: 18),
          if (selected == sort) const SizedBox(width: 8),
          Text(label),
        ],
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
          for (final filter in DashboardFilter.values)
            Padding(
              padding: EdgeInsets.only(right: context.tokens.space2),
              child: FilterChip(
                label: Text(_label(l10n, filter)),
                selected: selected == filter,
                onSelected: (_) => onChanged(filter),
                showCheckmark: false,
              ),
            ),
        ],
      ),
    );
  }

  String _label(AppLocalizations l10n, DashboardFilter filter) =>
      switch (filter) {
        DashboardFilter.all => l10n.filterAll,
        DashboardFilter.down => l10n.statusDown,
        DashboardFilter.degraded => l10n.statusDegraded,
        DashboardFilter.paused => l10n.statusPaused,
      };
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
