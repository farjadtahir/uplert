abstract final class Routes {
  static const splash = '/';
  static const unlock = '/unlock';

  static const dashboard = '/app/dashboard';
  static const incidents = '/app/incidents';
  static const analytics = '/app/analytics';
  static const alerts = '/app/alerts';
  static const settings = '/app/settings';
  static const notificationsSettings = '/app/settings/notifications';

  static const monitorDetail = '/app/monitors/:id';
  static String monitorDetailPath(String id) => '/app/monitors/$id';

  static const addMonitor = '/app/monitors/new';
  static const editMonitor = '/app/monitors/:id/edit';
  static String editMonitorPath(String id) => '/app/monitors/$id/edit';

  static const incidentDetail = '/app/incidents/:id';
  static String incidentDetailPath(String id) => '/app/incidents/$id';

  /// Deep link from notification tap.
  static String fromAlert({
    required String monitorId,
    String? incidentId,
  }) {
    if (incidentId != null) return incidentDetailPath(incidentId);
    return monitorDetailPath(monitorId);
  }
}
