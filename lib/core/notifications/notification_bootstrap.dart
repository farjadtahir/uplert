import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import 'local_notification_service.dart';
import 'notification_coordinator.dart';
import 'notification_permission_service.dart';
import 'push_transport.dart';

/// Initializes local notifications and wires tap → navigation.
class NotificationBootstrap {
  NotificationBootstrap({
    required LocalNotificationService localNotifications,
    required NotificationCoordinator coordinator,
    required NotificationPermissionService permissionService,
    required PushTransport pushTransport,
  })  : _local = localNotifications,
        _coordinator = coordinator,
        _permissions = permissionService,
        _pushTransport = pushTransport;

  final LocalNotificationService _local;
  final NotificationCoordinator _coordinator;
  final NotificationPermissionService _permissions;
  final PushTransport _pushTransport;
  GoRouter? _router;

  void attachRouter(GoRouter router) {
    _router = router;
  }

  Future<void> initialize() async {
    if (kIsWeb) return;

    await _local.initialize(
      onTap: (payload) {
        final route = _coordinator.routeForTap(payload);
        if (route != null) {
          _router?.push(route);
        }
      },
    );

    await _pushTransport.initialize();
  }

  Future<void> requestPermissionsIfNeeded() async {
    if (kIsWeb) return;
    final status = await _permissions.checkStatus();
    if (status != NotificationPermissionStatus.granted) {
      await _permissions.request();
    }
  }

  void handleDeepLinkUri(Uri? uri) {
    if (uri == null) return;
    final route = _coordinator.routeForTap(
      null,
      deepLink: uri.toString(),
    );
    if (route != null) {
      _router?.push(route);
    }
  }
}
