import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/alerts/presentation/alerts_screen.dart';
import '../../features/analytics/presentation/analytics_screen.dart';
import '../../features/auth/presentation/auth_controller.dart';
import '../../features/auth/presentation/passcode_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/incidents/presentation/incident_detail_screen.dart';
import '../../features/incidents/presentation/incidents_screen.dart';
import '../../features/monitors/presentation/monitor_detail_screen.dart';
import '../../features/monitors/presentation/monitor_form_screen.dart';
import '../../features/settings/presentation/change_passcode_screen.dart';
import '../../features/settings/presentation/notifications_settings_screen.dart';
import '../../features/settings/presentation/security_settings_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/shell/presentation/app_shell.dart';
import 'routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

final appRouterProvider = Provider<GoRouter>((ref) {
  // Auth changes refresh redirects without replacing the navigation stack.
  final auth = ref.read(authControllerProvider);

  final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: Routes.splash,
    refreshListenable: auth,
    redirect: (context, state) {
      final location = state.matchedLocation;

      if (auth.isLoading) {
        return location == Routes.splash ? null : Routes.splash;
      }

      final onAuthFlow =
          location == Routes.unlock || location == Routes.splash;

      if (!auth.isAuthenticated) {
        return onAuthFlow && location != Routes.splash ? null : Routes.unlock;
      }

      if (onAuthFlow) {
        return Routes.dashboard;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.unlock,
        builder: (context, state) => const PasscodeScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: Routes.dashboard,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: DashboardScreen(),
            ),
          ),
          GoRoute(
            path: Routes.incidents,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: IncidentsScreen(),
            ),
          ),
          GoRoute(
            path: Routes.analytics,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AnalyticsScreen(),
            ),
          ),
          GoRoute(
            path: Routes.alerts,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AlertsScreen(),
            ),
          ),
          GoRoute(
            path: Routes.settings,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SettingsScreen(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: Routes.addMonitor,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MonitorFormScreen(),
      ),
      GoRoute(
        path: Routes.editMonitor,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => MonitorFormScreen(
          monitorId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        path: Routes.monitorDetail,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => MonitorDetailScreen(
          monitorId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: Routes.incidentDetail,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => IncidentDetailScreen(
          incidentId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: Routes.notificationsSettings,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const NotificationsSettingsScreen(),
      ),
      GoRoute(
        path: Routes.securitySettings,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SecuritySettingsScreen(),
      ),
      GoRoute(
        path: Routes.changePasscode,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ChangePasscodeScreen(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
