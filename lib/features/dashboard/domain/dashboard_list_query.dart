import '../../monitors/domain/monitor_repository.dart';

class DashboardListQuery {
  const DashboardListQuery({
    this.search = '',
    this.sort = MonitorSort.status,
    this.statusFilter,
    this.page = 1,
    this.pageSize = 25,
  });

  final String search;
  final MonitorSort sort;
  final String? statusFilter;
  final int page;
  final int pageSize;

  MonitorListQuery toRepositoryQuery() {
    return MonitorListQuery(
      search: search.isEmpty ? null : search,
      sort: sort,
      statuses: statusFilter == null ? null : {statusFilter!},
      page: page,
      pageSize: pageSize,
    );
  }

  DashboardListQuery copyWith({
    String? search,
    MonitorSort? sort,
    String? statusFilter,
    bool clearStatusFilter = false,
    int? page,
    int? pageSize,
  }) {
    return DashboardListQuery(
      search: search ?? this.search,
      sort: sort ?? this.sort,
      statusFilter:
          clearStatusFilter ? null : (statusFilter ?? this.statusFilter),
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
    );
  }
}

String? dashboardFilterToStatus(DashboardFilter filter) {
  return switch (filter) {
    DashboardFilter.all => null,
    DashboardFilter.down => 'down',
    DashboardFilter.degraded => 'degraded',
    DashboardFilter.paused => 'paused',
  };
}

enum DashboardFilter { all, down, degraded, paused }
