import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/di/providers.dart';
import '../../../core/domain/enums.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../domain/device_token.dart';
import '../domain/user_settings.dart';
import 'settings_screen.dart';
import 'widgets/settings_widgets.dart';

final sessionsProvider = FutureProvider.autoDispose<List<DeviceToken>>((ref) {
  return ref.watch(settingsRepositoryProvider).listSessions();
});

class SecuritySettingsScreen extends ConsumerStatefulWidget {
  const SecuritySettingsScreen({super.key});

  @override
  ConsumerState<SecuritySettingsScreen> createState() =>
      _SecuritySettingsScreenState();
}

class _SecuritySettingsScreenState extends ConsumerState<SecuritySettingsScreen> {
  bool? _biometricsAvailable;

  @override
  void initState() {
    super.initState();
    _checkBiometrics();
  }

  Future<void> _checkBiometrics() async {
    final available = await ref.read(biometricServiceProvider).isAvailable();
    if (mounted) setState(() => _biometricsAvailable = available);
  }

  Future<void> _updateSettings(UserSettings settings) async {
    await ref.read(settingsRepositoryProvider).updateSettings(settings);
    ref.invalidate(settingsProvider);
  }

  String _autoLockLabel(AppLocalizations l10n, AutoLockTiming timing) =>
      switch (timing) {
        AutoLockTiming.immediately => l10n.autoLockImmediately,
        AutoLockTiming.oneMinute => l10n.autoLockOneMinute,
        AutoLockTiming.fiveMinutes => l10n.autoLockFiveMinutes,
        AutoLockTiming.fifteenMinutes => l10n.autoLockFifteenMinutes,
        AutoLockTiming.never => l10n.autoLockNever,
      };

  Future<void> _confirmSignOut() async {
    final l10n = AppLocalizations.of(context);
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
      await ref.read(authControllerProvider).signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final settingsAsync = ref.watch(settingsProvider);
    final auth = ref.watch(authControllerProvider);
    final sessionsAsync = ref.watch(sessionsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.security)),
      body: settingsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(child: Text(l10n.errorGenericBody)),
        data: (settings) {
          return ListView(
            padding: EdgeInsets.all(tokens.space4),
            children: [
              SettingsSectionCard(
                title: l10n.passcodeSection,
                children: [
                  SettingsNavTile(
                    icon: Icons.pin_outlined,
                    title: l10n.changePasscode,
                    subtitle: l10n.passcodeLengthLabel(auth.passcodeLength),
                    onTap: auth.needsPasscodeSetup
                        ? null
                        : () => context.push(Routes.changePasscode),
                  ),
                ],
              ),
              SizedBox(height: tokens.space4),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: tokens.space1),
                child: Text(
                  l10n.passcodeLength,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              SizedBox(height: tokens.space2),
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 4, label: Text('4')),
                  ButtonSegment(value: 6, label: Text('6')),
                ],
                selected: {settings.passcodeLength},
                onSelectionChanged: auth.needsPasscodeSetup
                    ? (_) {}
                    : (value) {
                        if (value.first == auth.passcodeLength) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.changePasscodeToUpdateLength),
                          ),
                        );
                        context.push(Routes.changePasscode);
                      },
              ),
              SizedBox(height: tokens.space5),
              SettingsSectionCard(
                title: l10n.biometricsSection,
                children: [
                  SettingsSwitchTile(
                    icon: Icons.fingerprint,
                    title: l10n.biometricUnlock,
                    subtitle: _biometricsAvailable == true
                        ? l10n.biometricUnlockSubtitle
                        : l10n.biometricUnavailable,
                    value: settings.biometricUnlockEnabled,
                    onChanged: _biometricsAvailable == true &&
                            !auth.needsPasscodeSetup
                        ? (value) => _updateSettings(
                              settings.copyWith(biometricUnlockEnabled: value),
                            )
                        : (_) {},
                  ),
                ],
              ),
              SizedBox(height: tokens.space5),
              SettingsSectionCard(
                title: l10n.autoLock,
                children: [
                  Padding(
                    padding: EdgeInsets.all(tokens.space4),
                    child: SegmentedButton<AutoLockTiming>(
                      segments: AutoLockTiming.values
                          .map(
                            (t) => ButtonSegment(
                              value: t,
                              label: Text(
                                _autoLockLabel(l10n, t),
                                style: const TextStyle(fontSize: 11),
                              ),
                            ),
                          )
                          .toList(),
                      selected: {settings.autoLockTiming},
                      onSelectionChanged: (value) => _updateSettings(
                        settings.copyWith(autoLockTiming: value.first),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: tokens.space5),
              SettingsSectionCard(
                title: l10n.privacySection,
                children: [
                  SettingsSwitchTile(
                    icon: Icons.visibility_off_outlined,
                    title: l10n.obscureAppSwitcher,
                    subtitle: l10n.obscureAppSwitcherSubtitle,
                    value: settings.obscureAppSwitcher,
                    onChanged: (value) => _updateSettings(
                      settings.copyWith(obscureAppSwitcher: value),
                    ),
                  ),
                  if (!kIsWeb && Platform.isAndroid)
                    SettingsSwitchTile(
                      icon: Icons.screenshot_monitor_outlined,
                      title: l10n.blockScreenshots,
                      subtitle: l10n.blockScreenshotsSubtitle,
                      value: settings.blockScreenshotsAndroid,
                      onChanged: (value) => _updateSettings(
                        settings.copyWith(blockScreenshotsAndroid: value),
                      ),
                    ),
                  SettingsSwitchTile(
                    icon: Icons.delete_forever_outlined,
                    title: l10n.wipeAfterTenFailures,
                    subtitle: l10n.wipeAfterTenFailuresSubtitle,
                    value: settings.wipeAfterTenFailedAttempts,
                    onChanged: (value) => _updateSettings(
                      settings.copyWith(wipeAfterTenFailedAttempts: value),
                    ),
                  ),
                  SettingsSwitchTile(
                    icon: Icons.verified_user_outlined,
                    title: l10n.certificatePinning,
                    subtitle: l10n.certificatePinningSubtitle,
                    value: settings.certificatePinningEnabled,
                    onChanged: (value) => _updateSettings(
                      settings.copyWith(certificatePinningEnabled: value),
                    ),
                  ),
                ],
              ),
              SizedBox(height: tokens.space5),
              sessionsAsync.when(
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
                data: (sessions) {
                  if (sessions.isEmpty) return const SizedBox.shrink();
                  return SettingsSectionCard(
                    title: l10n.activeSessions,
                    children: [
                      for (final session in sessions)
                        SettingsNavTile(
                          icon: Icons.devices,
                          title: session.deviceName ?? session.platform,
                          subtitle: DateFormat.yMMMd().add_Hm().format(
                                session.registeredAt.toLocal(),
                              ),
                          trailing: IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () async {
                              await ref
                                  .read(settingsRepositoryProvider)
                                  .revokeSession(session.id);
                              ref.invalidate(sessionsProvider);
                            },
                          ),
                        ),
                      SettingsNavTile(
                        icon: Icons.logout,
                        title: l10n.signOutEverywhere,
                        subtitle: l10n.signOutEverywhereSubtitle,
                        onTap: () async {
                          await ref
                              .read(authRepositoryProvider)
                              .signOut(everywhere: true);
                          ref.invalidate(sessionsProvider);
                          await ref.read(authControllerProvider).signOut();
                        },
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: tokens.space5),
              OutlinedButton.icon(
                onPressed: _confirmSignOut,
                icon: const Icon(Icons.logout),
                label: Text(l10n.signOut),
              ),
            ],
          );
        },
      ),
    );
  }
}
