import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/env.dart';
import '../../../core/di/providers.dart';
import '../../../core/domain/enums.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/theme/uplert_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/user_settings.dart';
import 'auth_sign_out.dart';

final settingsProvider = FutureProvider.autoDispose<UserSettings>((ref) {
  return ref.watch(settingsRepositoryProvider).getSettings();
});

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final themeState = ref.watch(themeControllerProvider);
    final settingsAsync = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        children: [
          if (Env.useMockData)
            Material(
              color: Theme.of(context).colorScheme.secondaryContainer,
              child: Padding(
                padding: EdgeInsets.all(tokens.space3),
                child: Text(l10n.mockModeBanner),
              ),
            ),
          ListTile(
            title: Text(l10n.appearance),
            subtitle: Text(l10n.themeMode),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: tokens.space4),
            child: SegmentedButton<ThemePreference>(
              segments: [
                ButtonSegment(
                  value: ThemePreference.system,
                  label: Text(l10n.themeSystem),
                ),
                ButtonSegment(
                  value: ThemePreference.light,
                  label: Text(l10n.themeLight),
                ),
                ButtonSegment(
                  value: ThemePreference.dark,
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
          ),
          SwitchListTile(
            title: Text(l10n.amoledBlack),
            value: themeState.amoledBlack,
            onChanged: (v) {
              ref.read(themeControllerProvider.notifier).setAmoledBlack(v);
            },
          ),
          const Divider(),
          ListTile(
            title: Text(l10n.notifications),
            subtitle: Text(l10n.comingInLaterPhase),
          ),
          ListTile(
            title: Text(l10n.security),
            subtitle: Text(l10n.comingInLaterPhase),
          ),
          ListTile(
            title: Text(l10n.dataAndSync),
            subtitle: Text(l10n.comingInLaterPhase),
          ),
          ListTile(
            title: Text(l10n.integrations),
            subtitle: Text(l10n.comingInLaterPhase),
          ),
          const Divider(),
          settingsAsync.when(
            loading: () => const ListTile(title: LinearProgressIndicator()),
            error: (_, _) => const SizedBox.shrink(),
            data: (settings) => ListTile(
              title: Text(l10n.accountAndAbout),
              subtitle: Text(
                'Density: ${settings.listDensity.name} · Refresh: ${settings.foregroundRefreshSeconds}s',
              ),
            ),
          ),
          ListTile(
            title: Text(l10n.signOut),
            leading: const Icon(Icons.logout),
            onTap: () => signOut(ref),
          ),
          Padding(
            padding: EdgeInsets.all(tokens.space4),
            child: Text(
              'Uplert ${Env.appFlavor} · mock=${Env.useMockData}',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
        ],
      ),
    );
  }
}
