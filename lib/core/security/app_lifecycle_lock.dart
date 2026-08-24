import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/security/app_lock_policy.dart';
import '../../features/auth/presentation/auth_controller.dart';

/// Locks the app when returning from background past the auto-lock threshold.
class AppLifecycleLock extends ConsumerStatefulWidget {
  const AppLifecycleLock({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<AppLifecycleLock> createState() => _AppLifecycleLockState();
}

class _AppLifecycleLockState extends ConsumerState<AppLifecycleLock>
    with WidgetsBindingObserver {
  DateTime? _pausedAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _pausedAt ??= DateTime.now().toUtc();
      return;
    }

    if (state == AppLifecycleState.resumed) {
      _maybeLockOnResume();
      _pausedAt = null;
    }
  }

  Future<void> _maybeLockOnResume() async {
    final pausedAt = _pausedAt;
    if (pausedAt == null) return;

    final auth = ref.read(authControllerProvider);
    if (!auth.isAuthenticated) return;

    final settings = await ref.read(settingsRepositoryProvider).getSettings();
    if (!settings.passcodeEnabled) return;

    final resumedAt = DateTime.now().toUtc();
    if (AppLockPolicy.shouldLock(
      timing: settings.autoLockTiming,
      pausedAt: pausedAt,
      resumedAt: resumedAt,
    )) {
      await ref.read(authControllerProvider).lock();
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
