import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/notifications/notification_delivery.dart';
import '../../../core/notifications/notification_permission_service.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../alerts/presentation/alerts_screen.dart';
import '../../shell/presentation/app_shell.dart';
import '../domain/user_settings.dart';
import 'settings_screen.dart';
import 'widgets/settings_widgets.dart';

class NotificationsSettingsScreen extends ConsumerStatefulWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  ConsumerState<NotificationsSettingsScreen> createState() =>
      _NotificationsSettingsScreenState();
}

class _NotificationsSettingsScreenState
    extends ConsumerState<NotificationsSettingsScreen> {
  NotificationPermissionStatus? _permissionStatus;
  bool _sendingTest = false;

  @override
  void initState() {
    super.initState();
    _loadPermissionStatus();
  }

  Future<void> _loadPermissionStatus() async {
    final status =
        await ref.read(notificationPermissionServiceProvider).checkStatus();
    if (mounted) setState(() => _permissionStatus = status);
  }

  Future<void> _requestPermission() async {
    final status =
        await ref.read(notificationPermissionServiceProvider).request();
    if (mounted) setState(() => _permissionStatus = status);
  }

  Future<void> _sendTestNotification() async {
    setState(() => _sendingTest = true);
    try {
      await ref.read(pushTransportProvider).sendSampleDownAlert();
      ref.invalidate(alertsProvider);
      ref.invalidate(unreadAlertsCountProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).testNotificationSent),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _sendingTest = false);
    }
  }

  String _permissionLabel(AppLocalizations l10n) => switch (_permissionStatus) {
        NotificationPermissionStatus.granted => l10n.permissionGranted,
        NotificationPermissionStatus.denied => l10n.permissionDenied,
        NotificationPermissionStatus.provisional => l10n.permissionProvisional,
        _ => l10n.permissionUnknown,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final settingsAsync = ref.watch(settingsProvider);
    final deliveryMode = ref.watch(notificationDeliveryModeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.notifications)),
      body: settingsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(child: Text(l10n.errorGenericBody)),
        data: (settings) {
          return ListView(
            padding: EdgeInsets.all(tokens.space4),
            children: [
              SettingsSectionCard(
                title: l10n.notificationDelivery,
                children: [
                  SettingsNavTile(
                    icon: deliveryMode == NotificationDeliveryMode.fcm
                        ? Icons.cloud_outlined
                        : Icons.notifications_active_outlined,
                    title: deliveryMode == NotificationDeliveryMode.fcm
                        ? l10n.notificationDeliveryFcm
                        : l10n.notificationDeliveryLocal,
                    subtitle: deliveryMode == NotificationDeliveryMode.fcm
                        ? l10n.notificationDeliveryFcmSubtitle
                        : l10n.notificationDeliveryLocalSubtitle,
                    trailing: const SizedBox.shrink(),
                    onTap: () {},
                  ),
                ],
              ),
              SizedBox(height: tokens.space5),
              SettingsSectionCard(
                title: l10n.notificationPermissions,
                children: [
                  SettingsNavTile(
                    icon: Icons.security,
                    title: l10n.systemPermission,
                    subtitle: _permissionLabel(l10n),
                    trailing: _permissionStatus ==
                            NotificationPermissionStatus.granted
                        ? Icon(
                            Icons.check_circle,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : null,
                    onTap: _requestPermission,
                  ),
                ],
              ),
              SizedBox(height: tokens.space5),
              SettingsSectionCard(
                title: l10n.notifications,
                children: [
                  SettingsSwitchTile(
                    icon: Icons.notifications_off_outlined,
                    title: l10n.masterMute,
                    subtitle: l10n.masterMuteSubtitle,
                    value: settings.masterMute,
                    onChanged: (value) async {
                      await ref
                          .read(settingsRepositoryProvider)
                          .updateSettings(
                            settings.copyWith(masterMute: value),
                          );
                      ref.invalidate(settingsProvider);
                    },
                  ),
                  SettingsSwitchTile(
                    icon: Icons.nightlight_outlined,
                    title: l10n.quietHours,
                    subtitle: l10n.quietHoursSubtitle,
                    value: settings.quietHours?.enabled ?? false,
                    onChanged: (value) async {
                      final quiet = settings.quietHours ??
                          const QuietHours();
                      await ref.read(settingsRepositoryProvider).updateSettings(
                            settings.copyWith(
                              quietHours: quiet.copyWith(enabled: value),
                            ),
                          );
                      ref.invalidate(settingsProvider);
                    },
                  ),
                ],
              ),
              SizedBox(height: tokens.space5),
              FilledButton.icon(
                onPressed: _sendingTest ? null : _sendTestNotification,
                icon: _sendingTest
                    ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      )
                    : const Icon(Icons.notifications_active_outlined),
                label: Text(l10n.testNotification),
              ),
              SizedBox(height: tokens.space3),
              Text(
                deliveryMode == NotificationDeliveryMode.fcm
                    ? l10n.testNotificationHintFcm
                    : l10n.testNotificationHintLocal,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          );
        },
      ),
    );
  }
}
