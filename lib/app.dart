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

class _UplertAppState extends ConsumerState<UplertApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final bootstrap = ref.read(notificationBootstrapProvider);
      final router = ref.read(appRouterProvider);
      bootstrap.attachRouter(router);
      await bootstrap.initialize();
      await bootstrap.requestPermissionsIfNeeded();
    });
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
