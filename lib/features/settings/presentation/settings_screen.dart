import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_info.dart';
import '../../../core/config/env.dart';
import '../../../core/di/providers.dart';
import '../../../core/routing/routes.dart';
import '../../../core/domain/enums.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../core/widgets/brand_logo.dart';
import '../../../core/widgets/empty_error_state.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../dashboard/presentation/dashboard_list_controller.dart';
import '../../dashboard/presentation/dashboard_screen.dart';
import '../../monitors/data/mock_monitor_repository.dart';
import '../domain/user_settings.dart';
import 'auth_sign_out.dart';
import 'widgets/settings_profile_card.dart';
import 'widgets/settings_widgets.dart';

final settingsProvider = FutureProvider.autoDispose<UserSettings>((ref) {
  return ref.watch(settingsRepositoryProvider).getSettings();
});

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final themeState = ref.watch(themeControllerProvider);
    final settingsAsync = ref.watch(settingsProvider);
    final session = ref.watch(authControllerProvider).session;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: settingsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => ErrorState(
          title: l10n.errorGenericTitle,
          body: l10n.errorGenericBody,
          retryLabel: l10n.retry,
          onRetry: () => ref.invalidate(settingsProvider),
        ),
        data: (settings) {
          return ListView(
            padding: EdgeInsets.only(bottom: tokens.space6),
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    tokens.space4,
                    tokens.space2,
                    tokens.space4,
                    tokens.space3,
                  ),
                  child: Text(
                    l10n.settingsTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              if (Env.useMockData)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    tokens.space4,
                    0,
                    tokens.space4,
                    tokens.space3,
                  ),
                  child: _InfoBanner(
                    icon: Icons.science_outlined,
                    message: l10n.mockModeBanner,
                    color: theme.colorScheme.secondaryContainer,
                    foreground: theme.colorScheme.onSecondaryContainer,
                  ),
                ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: tokens.space4),
                child: SettingsProfileCard(session: session),
              ),
              SizedBox(height: tokens.space5),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: tokens.space4),
                child: SettingsSectionCard(
                  title: l10n.appearance,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        tokens.space4,
                        tokens.space3,
                        tokens.space4,
                        tokens.space2,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.themeMode,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: tokens.space2),
                          SegmentedButton<ThemePreference>(
                            segments: [
                              ButtonSegment(
                                value: ThemePreference.system,
                                icon: const Icon(Icons.brightness_auto, size: 18),
                                label: Text(l10n.themeSystem),
                              ),
                              ButtonSegment(
                                value: ThemePreference.light,
                                icon: const Icon(Icons.light_mode_outlined, size: 18),
                                label: Text(l10n.themeLight),
                              ),
                              ButtonSegment(
                                value: ThemePreference.dark,
                                icon: const Icon(Icons.dark_mode_outlined, size: 18),
                                label: Text(l10n.themeDark),
                              ),
                            ],
                            selected: {themeState.preference},
                            onSelectionChanged: (value) {
                              ref
                                  .read(themeControllerProvider.notifier)
                                  .setPreference(value.first);
                            },
                          ),
                        ],
                      ),
                    ),
                    SettingsSwitchTile(
                      icon: Icons.contrast,
                      title: l10n.amoledBlack,
                      subtitle: l10n.amoledBlackSubtitle,
                      value: themeState.amoledBlack,
                      onChanged: (value) {
                        ref
                            .read(themeControllerProvider.notifier)
                            .setAmoledBlack(value);
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        tokens.space4,
                        tokens.space2,
                        tokens.space4,
                        tokens.space3,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.listDensity,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: tokens.space2),
                          SegmentedButton<ListDensity>(
                            segments: [
                              ButtonSegment(
                                value: ListDensity.compact,
                                label: Text(l10n.densityCompact),
                              ),
                              ButtonSegment(
                                value: ListDensity.comfortable,
                                label: Text(l10n.densityComfortable),
                              ),
                            ],
                            selected: {settings.listDensity},
                            onSelectionChanged: (value) async {
                              final density = value.first;
                              final repo = ref.read(settingsRepositoryProvider);
                              await repo.updateSettings(
                                settings.copyWith(listDensity: density),
                              );
                              ref.invalidate(settingsProvider);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: tokens.space5),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: tokens.space4),
                child: SettingsSectionCard(
                  title: l10n.settingsGeneral,
                  children: [
                    SettingsNavTile(
                      icon: Icons.notifications_outlined,
                      title: l10n.notifications,
                      subtitle: l10n.notificationSettingsSubtitle,
                      onTap: () => context.push(Routes.notificationsSettings),
                    ),
                    SettingsNavTile(
                      icon: Icons.lock_outline,
                      title: l10n.security,
                      subtitle: l10n.securitySettingsSubtitle,
                      onTap: () => context.push(Routes.securitySettings),
                    ),
                    SettingsNavTile(
                      icon: Icons.sync_outlined,
                      title: l10n.dataAndSync,
                      subtitle: l10n.refreshInterval(
                        settings.foregroundRefreshSeconds,
                      ),
                      trailing: SettingsSoonBadge(label: l10n.comingSoon),
                      onTap: () {},
                    ),
                    SettingsNavTile(
                      icon: Icons.delete_forever_outlined,
                      title: l10n.clearAllData,
                      subtitle: l10n.clearAllDataSubtitle,
                      iconColor: theme.colorScheme.error,
                      onTap: () => _confirmClearAll(context, ref, l10n),
                    ),
                    SettingsNavTile(
                      icon: Icons.hub_outlined,
                      title: l10n.integrations,
                      subtitle: l10n.comingInLaterPhase,
                      trailing: SettingsSoonBadge(label: l10n.comingSoon),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              SizedBox(height: tokens.space5),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: tokens.space4),
                child: SettingsSectionCard(
                  title: l10n.accountAndAbout,
                  children: [
                    SettingsNavTile(
                      icon: Icons.info_outline,
                      title: l10n.appName,
                      subtitle: l10n.versionLabel(AppInfo.versionLabel),
                      leading: const BrandLogo(size: 36),
                      trailing: const SizedBox.shrink(),
                      onTap: () {},
                    ),
                    SettingsNavTile(
                      icon: Icons.developer_mode_outlined,
                      title: l10n.buildEnvironment,
                      subtitle: l10n.buildEnvironmentValue(Env.appFlavor),
                      trailing: const SizedBox.shrink(),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              SizedBox(height: tokens.space5),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: tokens.space4),
                child: OutlinedButton.icon(
                  onPressed: () => _confirmSignOut(context, ref, l10n),
                  icon: Icon(
                    Icons.logout_rounded,
                    color: theme.colorScheme.error,
                  ),
                  label: Text(
                    l10n.signOut,
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size.fromHeight(tokens.minTapTarget),
                    side: BorderSide(
                      color: theme.colorScheme.error.withValues(alpha: 0.4),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirmSignOut(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.signOut),
        content: Text(l10n.signOutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.signOut),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await signOut(ref);
    }
  }

  Future<void> _confirmClearAll(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.clearAllData),
        content: Text(l10n.clearAllDataConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.clearAll),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    await ref.read(settingsRepositoryProvider).resetAll();
    final monitors = ref.read(monitorRepositoryProvider);
    if (monitors is MockMonitorRepository) {
      monitors.notifySeedChanged();
    }
    await ref.read(authControllerProvider).resetDisplayName();
    await ref.read(themeControllerProvider.notifier).resetToDefaults();

    ref.invalidate(settingsProvider);
    ref.invalidate(dashboardListControllerProvider);
    ref.invalidate(dashboardSummaryProvider);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.clearAllDataDone)),
      );
    }
  }
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner({
    required this.icon,
    required this.message,
    required this.color,
    required this.foreground,
  });

  final IconData icon;
  final String message;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Container(
      padding: EdgeInsets.all(tokens.space3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(tokens.radiusMd),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: foreground),
          SizedBox(width: tokens.space2),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: foreground,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
