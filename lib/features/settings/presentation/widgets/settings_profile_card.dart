import 'package:flutter/material.dart';

import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/domain/auth_session.dart';

class SettingsProfileCard extends StatelessWidget {
  const SettingsProfileCard({
    required this.session,
    super.key,
  });

  final AuthSession? session;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final user = session?.user;
    final name = user?.name ?? l10n.localOperator;
    final initials = _initials(name);

    return Container(
      padding: EdgeInsets.all(tokens.space4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(tokens.radiusLg),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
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
                  l10n.localInstance,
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
                      if (user.monitorUsage != null && user.monitorLimit != null)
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
            Icons.shield_outlined,
            color: theme.colorScheme.primary,
          ),
        ],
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
