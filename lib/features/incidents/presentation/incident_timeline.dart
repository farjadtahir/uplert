import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/uplert_tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/incident.dart';

enum IncidentFilter { all, open, acknowledged, resolved }

String? incidentFilterToStatus(IncidentFilter filter) {
  return switch (filter) {
    IncidentFilter.all => null,
    IncidentFilter.open => 'open',
    IncidentFilter.acknowledged => 'acknowledged',
    IncidentFilter.resolved => 'resolved',
  };
}

class IncidentTimeline extends StatelessWidget {
  const IncidentTimeline({required this.incident, super.key});

  final Incident incident;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);

    final events = <_Event>[
      _Event(l10n.incidentStarted, incident.startedAt, Icons.play_circle_outline),
      if (incident.acknowledgedAt != null)
        _Event(
          l10n.incidentAcknowledged,
          incident.acknowledgedAt!,
          Icons.visibility_outlined,
        ),
      if (incident.resolvedAt != null)
        _Event(
          l10n.incidentResolved,
          incident.resolvedAt!,
          Icons.check_circle_outline,
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.incidentTimeline,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: tokens.space3),
        for (var i = 0; i < events.length; i++) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Icon(events[i].icon, size: 18, color: theme.colorScheme.primary),
                  if (i < events.length - 1)
                    Container(
                      width: 2,
                      height: 28,
                      color: theme.colorScheme.outlineVariant,
                    ),
                ],
              ),
              SizedBox(width: tokens.space3),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: tokens.space3),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        events[i].label,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        DateFormat.yMMMd().add_Hm().format(
                              events[i].at.toLocal(),
                            ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Event {
  const _Event(this.label, this.at, this.icon);

  final String label;
  final DateTime at;
  final IconData icon;
}
