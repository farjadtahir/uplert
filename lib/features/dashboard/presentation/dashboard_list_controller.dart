import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../monitors/domain/monitor.dart';
import '../../monitors/domain/monitor_repository.dart';
import '../domain/dashboard_list_query.dart';

final dashboardListControllerProvider = AutoDisposeNotifierProvider<
    DashboardListController, DashboardListState>(DashboardListController.new);

class DashboardListState {
  const DashboardListState({
    this.query = const DashboardListQuery(),
    this.filter = DashboardFilter.all,
    this.monitors = const [],
    this.total = 0,
    this.hasMore = false,
    this.isLoading = true,
    this.isLoadingMore = false,
    this.error,
  });

  final DashboardListQuery query;
  final DashboardFilter filter;
  final List<Monitor> monitors;
  final int total;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;

  DashboardListState copyWith({
    DashboardListQuery? query,
    DashboardFilter? filter,
    List<Monitor>? monitors,
    int? total,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    bool clearError = false,
  }) {
    return DashboardListState(
      query: query ?? this.query,
      filter: filter ?? this.filter,
      monitors: monitors ?? this.monitors,
      total: total ?? this.total,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class DashboardListController extends AutoDisposeNotifier<DashboardListState> {
  @override
  DashboardListState build() {
    Future.microtask(_loadInitial);
    return const DashboardListState();
  }

  Future<void> _loadInitial() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final page = await ref
          .read(monitorRepositoryProvider)
          .listMonitors(state.query.toRepositoryQuery());
      state = state.copyWith(
        monitors: page.items,
        total: page.total,
        hasMore: page.hasMore,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> refresh() => _loadInitial();

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true);
    try {
      final nextQuery = state.query.copyWith(page: state.query.page + 1);
      final page = await ref
          .read(monitorRepositoryProvider)
          .listMonitors(nextQuery.toRepositoryQuery());
      state = state.copyWith(
        query: nextQuery,
        monitors: [...state.monitors, ...page.items],
        total: page.total,
        hasMore: page.hasMore,
        isLoadingMore: false,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    }
  }

  Future<void> setSearch(String search) async {
    state = state.copyWith(
      query: state.query.copyWith(search: search, page: 1),
    );
    await _loadInitial();
  }

  Future<void> setSort(MonitorSort sort) async {
    state = state.copyWith(
      query: state.query.copyWith(sort: sort, page: 1),
    );
    await _loadInitial();
  }

  Future<void> setFilter(DashboardFilter filter) async {
    state = state.copyWith(
      filter: filter,
      query: state.query.copyWith(
        page: 1,
        statusFilter: dashboardFilterToStatus(filter),
        clearStatusFilter: filter == DashboardFilter.all,
      ),
    );
    await _loadInitial();
  }

  Future<void> pauseMonitor(String id, {required bool paused}) async {
    await ref.read(monitorRepositoryProvider).pauseMonitor(id, paused: paused);
    await _loadInitial();
  }

  Future<void> checkNow(String id) async {
    await ref.read(monitorRepositoryProvider).checkNow(id);
    await _loadInitial();
  }

  Future<void> muteMonitor(String id) async {
    await ref
        .read(monitorRepositoryProvider)
        .muteMonitor(id, duration: const Duration(hours: 1));
  }
}
