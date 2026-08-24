import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/check_result.dart';

class RecentChecksList extends StatelessWidget {
  const RecentChecksList({required this.checks, super.key});

  final List<CheckResult> checks;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);

    if (checks.isEmpty) {
      return Text(
        l10n.noChecksYet,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    final recent = [...checks]
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.recentChecks,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: tokens.space2),
        ...recent.take(8).map(
              (check) => Padding(
                padding: EdgeInsets.only(bottom: tokens.space2),
                child: Row(
                  children: [
                    Icon(
                      check.isUp ? Icons.check_circle : Icons.cancel,
                      size: 16,
                      color: check.isUp
                          ? theme.colorScheme.primary
                          : theme.colorScheme.error,
                    ),
                    SizedBox(width: tokens.space2),
                    Expanded(
                      child: Text(
                        DateFormat.Hms().format(check.timestamp.toLocal()),
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                    Text(
                      check.statusCode?.toString() ?? '—',
                      style: theme.textTheme.labelMedium,
                    ),
                    SizedBox(width: tokens.space3),
                    Text(
                      check.responseTimeMs == null
                          ? '—'
                          : l10n.msUnit(check.responseTimeMs!),
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}
