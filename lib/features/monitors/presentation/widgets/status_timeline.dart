import 'package:flutter/material.dart';

import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/check_result.dart';

class StatusTimeline extends StatelessWidget {
  const StatusTimeline({required this.checks, super.key});

  final List<CheckResult> checks;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    if (checks.isEmpty) {
      return Text(
        l10n.noChecksYet,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    final sorted = [...checks]
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
    final recent = sorted.length > 48 ? sorted.sublist(sorted.length - 48) : sorted;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.statusTimeline,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: tokens.space2),
        ClipRRect(
          borderRadius: BorderRadius.circular(tokens.radiusSm),
          child: SizedBox(
            height: 14,
            child: Row(
              children: [
                for (final check in recent)
                  Expanded(
                    child: Container(
                      color: _colorForCheck(tokens, check),
                    ),
                  ),
              ],
            ),
          ),
        ),
        SizedBox(height: tokens.space2),
        Wrap(
          spacing: tokens.space3,
          children: [
            _LegendDot(color: tokens.statusUp, label: l10n.statusUp),
            _LegendDot(color: tokens.statusDegraded, label: l10n.statusDegraded),
            _LegendDot(color: tokens.statusDown, label: l10n.statusDown),
          ],
        ),
      ],
    );
  }

  Color _colorForCheck(UplertTokens tokens, CheckResult check) {
    if (!check.isUp) return tokens.statusDown;
    if (check.isDegraded) return tokens.statusDegraded;
    return tokens.statusUp;
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
