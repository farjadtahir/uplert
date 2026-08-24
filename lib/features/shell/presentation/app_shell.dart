import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/providers.dart';
import '../../../core/routing/routes.dart';
import 'widgets/uplert_bottom_nav.dart';

final unreadAlertsCountProvider = FutureProvider.autoDispose<int>((ref) async {
  final alerts = await ref.watch(alertRepositoryProvider).listAlertHistory(
        unreadOnly: true,
      );
  return alerts.length;
});

class AppShell extends ConsumerWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  int _indexForLocation(String location) {
    if (location.startsWith(Routes.incidents)) return 1;
    if (location.startsWith(Routes.analytics)) return 2;
    if (location.startsWith(Routes.alerts)) return 3;
    if (location.startsWith(Routes.settings)) return 4;
    return 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).uri.toString();
    final index = _indexForLocation(location);
    final unreadAsync = ref.watch(unreadAlertsCountProvider);

    return Scaffold(
      body: child,
      bottomNavigationBar: UplertBottomNav(
        selectedIndex: index,
        alertBadgeCount: unreadAsync.maybeWhen(data: (c) => c, orElse: () => 0),
        onSelected: (i) {
          switch (i) {
            case 0:
              context.go(Routes.dashboard);
            case 1:
              context.go(Routes.incidents);
            case 2:
              context.go(Routes.analytics);
            case 3:
              context.go(Routes.alerts);
            case 4:
              context.go(Routes.settings);
          }
        },
      ),
    );
  }
}
