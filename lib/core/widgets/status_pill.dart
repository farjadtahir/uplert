import 'package:flutter/material.dart';

import '../domain/enums.dart';
import '../../core/theme/uplert_tokens.dart';
import '../../l10n/app_localizations.dart';

class StatusPill extends StatelessWidget {
  const StatusPill({required this.status, super.key});

  final MonitorStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final (color, label, icon) = switch (status) {
      MonitorStatus.up => (tokens.statusUp, l10n.statusUp, Icons.check_circle),
      MonitorStatus.down => (tokens.statusDown, l10n.statusDown, Icons.cancel),
      MonitorStatus.degraded => (
          tokens.statusDegraded,
          l10n.statusDegraded,
          Icons.trending_down
        ),
      MonitorStatus.paused => (
          tokens.statusPaused,
          l10n.statusPaused,
          Icons.pause_circle
        ),
      MonitorStatus.maintenance => (
          tokens.statusMaintenance,
          l10n.statusMaintenance,
          Icons.build_circle
        ),
      MonitorStatus.unknown => (
          tokens.statusUnknown,
          l10n.statusUnknown,
          Icons.help
        ),
    };

    return Semantics(
      label: label,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: tokens.space2,
          vertical: tokens.space1,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(tokens.radiusSm),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            SizedBox(width: tokens.space1),
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
