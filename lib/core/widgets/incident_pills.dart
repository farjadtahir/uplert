import 'package:flutter/material.dart';

import '../domain/enums.dart';
import '../../core/theme/uplert_tokens.dart';
import '../../features/incidents/domain/incident.dart';
import '../../l10n/app_localizations.dart';

class IncidentStatusPill extends StatelessWidget {
  const IncidentStatusPill({required this.status, super.key});

  final IncidentStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final (color, label, icon) = switch (status) {
      IncidentStatus.open => (
          tokens.statusDown,
          l10n.incidentStatusOpen,
          Icons.error_outline,
        ),
      IncidentStatus.acknowledged => (
          tokens.statusDegraded,
          l10n.incidentStatusAcknowledged,
          Icons.visibility,
        ),
      IncidentStatus.resolved => (
          tokens.statusUp,
          l10n.incidentStatusResolved,
          Icons.check_circle_outline,
        ),
    };

    return _Pill(color: color, label: label, icon: icon);
  }
}

class IncidentSeverityPill extends StatelessWidget {
  const IncidentSeverityPill({required this.severity, super.key});

  final IncidentSeverity severity;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final (color, label) = switch (severity) {
      IncidentSeverity.critical => (
          tokens.priorityCritical,
          l10n.priorityCritical,
        ),
      IncidentSeverity.high => (tokens.priorityHigh, l10n.priorityHigh),
      IncidentSeverity.normal => (tokens.priorityNormal, l10n.priorityNormal),
      IncidentSeverity.low => (tokens.priorityLow, l10n.priorityLow),
    };

    return _Pill(color: color, label: label, icon: Icons.flag_outlined);
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.color,
    required this.label,
    required this.icon,
  });

  final Color color;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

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
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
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

String formatIncidentDuration(AppLocalizations l10n, Incident incident) {
  final seconds = incident.durationSeconds ??
      DateTime.now().toUtc().difference(incident.startedAt).inSeconds;
  if (seconds < 60) return l10n.durationSeconds(seconds);
  if (seconds < 3600) return l10n.durationMinutes(seconds ~/ 60);
  return l10n.durationHours(seconds ~/ 3600);
}
