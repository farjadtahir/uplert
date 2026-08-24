import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/domain/auth_session.dart';
import '../../../auth/presentation/auth_controller.dart';

class SettingsProfileCard extends ConsumerWidget {
  const SettingsProfileCard({
    required this.session,
    super.key,
  });

  final AuthSession? session;

  Future<void> _editDisplayName(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final current =
        session?.user.name?.trim().isNotEmpty == true
            ? session!.user.name!.trim()
            : l10n.localOperator;
    final controller = TextEditingController(text: current);

    final result = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.editDisplayName),
          content: TextField(
            controller: controller,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              labelText: l10n.displayName,
              hintText: l10n.displayNameHint,
            ),
            onSubmitted: (value) => Navigator.pop(context, value),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, controller.text),
              child: Text(l10n.save),
            ),
          ],
        );
      },
    );

    controller.dispose();
    if (result == null || !context.mounted) return;

    final trimmed = result.trim();
    if (trimmed.isEmpty || trimmed == current) return;

    final ok = await ref.read(authControllerProvider).updateDisplayName(trimmed);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? l10n.displayNameUpdated : (ref.read(authControllerProvider).error ??
              l10n.errorGenericBody),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final user = session?.user;
    final name = (user?.name?.trim().isNotEmpty ?? false)
        ? user!.name!.trim()
        : l10n.localOperator;
    final initials = _initials(name);

    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(tokens.radiusLg),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _editDisplayName(context, ref),
        child: Padding(
          padding: EdgeInsets.all(tokens.space4),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Text(
                  initials,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(width: tokens.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: tokens.space1),
                    Text(
                      l10n.tapToEditDisplayName,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    if (user?.plan != null) ...[
                      SizedBox(height: tokens.space2),
                      Wrap(
                        spacing: tokens.space2,
                        runSpacing: tokens.space1,
                        children: [
                          _ProfileChip(
                            label: user!.plan!.toUpperCase(),
                            color: theme.colorScheme.primary,
                          ),
                          if (user.monitorUsage != null &&
                              user.monitorLimit != null)
                            _ProfileChip(
                              label: l10n.monitorUsage(
                                user.monitorUsage!,
                                user.monitorLimit!,
                              ),
                              color: theme.colorScheme.tertiary,
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.edit_outlined,
                color: theme.colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) {
      final part = parts.first;
      return (part.length >= 2 ? part.substring(0, 2) : part).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}

class _ProfileChip extends StatelessWidget {
  const _ProfileChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tokens.space2,
        vertical: tokens.space1 / 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(tokens.radiusSm),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
