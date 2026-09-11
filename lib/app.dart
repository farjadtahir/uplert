import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/config/app_info.dart';
import 'core/di/providers.dart';
import 'core/routing/app_router.dart';
import 'core/security/app_lifecycle_lock.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'l10n/app_localizations.dart';

class UplertApp extends ConsumerStatefulWidget {
  const UplertApp({super.key});

  @override
  ConsumerState<UplertApp> createState() => _UplertAppState();
}

class _UplertAppState extends ConsumerState<UplertApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final bootstrap = ref.read(notificationBootstrapProvider);
      final router = ref.read(appRouterProvider);
      bootstrap.attachRouter(router);
      await bootstrap.initialize();
      await bootstrap.requestPermissionsIfNeeded();
      ref.read(checkSchedulerProvider).start();

      final settings = await ref.read(settingsRepositoryProvider).getSettings();
      await ref.read(screenSecurityServiceProvider).apply(
            blockScreenshots: settings.blockScreenshotsAndroid,
            obscureAppSwitcher: settings.obscureAppSwitcher,
          );
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Timers do not fire once the app is backgrounded, so stop cleanly and
    // pick the due monitors back up on resume.
    final scheduler = ref.read(checkSchedulerProvider);
    if (state == AppLifecycleState.resumed) {
      scheduler.start();
    } else if (state == AppLifecycleState.paused) {
      scheduler.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    final themeState = ref.watch(themeControllerProvider);

    return AppLifecycleLock(
      child: MaterialApp.router(
        title: AppInfo.displayName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(amoled: themeState.amoledBlack),
        themeMode: themeState.themeMode,
        routerConfig: router,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
  }
}
