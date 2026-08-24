import 'package:flutter/material.dart';

import '../../../core/config/app_info.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../l10n/app_localizations.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    const brand = Color(0xFF0F6E56);

    return Scaffold(
      backgroundColor: brand,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/branding/splash_logo.png',
                width: 96,
                height: 96,
                errorBuilder: (_, _, _) => Icon(
                  Icons.monitor_heart_outlined,
                  size: 72,
                  color: theme.colorScheme.onPrimary,
                ),
              ),
              SizedBox(height: context.tokens.space4),
              Text(
                l10n.appName,
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(height: context.tokens.space1),
              Text(
                l10n.welcomeSubtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.88),
                ),
              ),
              SizedBox(height: context.tokens.space6),
              const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: context.tokens.space3),
              Text(
                AppInfo.displayName,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: Colors.white.withValues(alpha: 0.72),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
