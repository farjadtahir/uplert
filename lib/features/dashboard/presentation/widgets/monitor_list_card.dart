import 'package:flutter/material.dart';

import '../../../../core/domain/enums.dart';
import '../../../../core/theme/uplert_tokens.dart';
import '../../../../core/widgets/status_pill.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../monitors/domain/monitor.dart';
import 'monitor_sparkline.dart';

Color priorityColor(UplertTokens tokens, MonitorPriority priority) =>
    switch (priority) {
      MonitorPriority.critical => tokens.priorityCritical,
      MonitorPriority.high => tokens.priorityHigh,
      MonitorPriority.normal => tokens.priorityNormal,
      MonitorPriority.low => tokens.priorityLow,
    };

String priorityLabel(AppLocalizations l10n, MonitorPriority priority) =>
    switch (priority) {
      MonitorPriority.critical => l10n.priorityCritical,
      MonitorPriority.high => l10n.priorityHigh,
      MonitorPriority.normal => l10n.priorityNormal,
      MonitorPriority.low => l10n.priorityLow,
    };

Color statusColor(UplertTokens tokens, MonitorStatus status) =>
    switch (status) {
      MonitorStatus.up => tokens.statusUp,
      MonitorStatus.down => tokens.statusDown,
      MonitorStatus.degraded => tokens.statusDegraded,
      MonitorStatus.paused => tokens.statusPaused,
      MonitorStatus.maintenance => tokens.statusMaintenance,
      MonitorStatus.unknown => tokens.statusUnknown,
    };

String relativeCheckedAt(AppLocalizations l10n, DateTime? checkedAt) {
  if (checkedAt == null) return '—';
  final diff = DateTime.now().difference(checkedAt.toLocal());
  if (diff.inSeconds < 60) return l10n.justNow;
  if (diff.inMinutes < 60) return l10n.minutesAgo(diff.inMinutes);
  if (diff.inHours < 24) return l10n.hoursAgo(diff.inHours);
  return l10n.daysAgo(diff.inDays);
}

class MonitorListCard extends StatelessWidget {
  const MonitorListCard({
    required this.monitor,
    required this.onTap,
    super.key,
  });

  final Monitor monitor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final host = Uri.tryParse(monitor.url)?.host ?? monitor.url;
    final accent = statusColor(tokens, monitor.currentStatus);
    final priority = priorityColor(tokens, monitor.priority);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        tokens.space4,
        0,
        tokens.space4,
        tokens.space3,
      ),
      child: Material(
        color: theme.colorScheme.surfaceContainerLow,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
          side: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(width: 4, color: accent),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(tokens.space3),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                monitor.name,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            StatusPill(status: monitor.currentStatus),
                          ],
                        ),
                        SizedBox(height: tokens.space1),
                        Row(
                          children: [
                            Icon(
                              Icons.language,
                              size: 14,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            SizedBox(width: tokens.space1),
                            Expanded(
                              child: Text(
                                host,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: tokens.space2,
                                vertical: tokens.space1 / 2,
                              ),
                              decoration: BoxDecoration(
                                color: priority.withValues(alpha: 0.12),
                                borderRadius:
                                    BorderRadius.circular(tokens.radiusSm),
                              ),
                              child: Text(
                                priorityLabel(l10n, monitor.priority),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: priority,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: tokens.space3),
                        Row(
                          children: [
                            MonitorSparkline(monitor: monitor),
                            SizedBox(width: tokens.space3),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.uptime24h(
                                      monitor.uptimePercent24h.toStringAsFixed(1),
                                    ),
                                    style: theme.textTheme.labelMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  if (monitor.lastResponseTimeMs != null)
                                    Text(
                                      l10n.msUnit(monitor.lastResponseTimeMs!),
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        color: theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  l10n.lastChecked,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                Text(
                                  relativeCheckedAt(l10n, monitor.lastCheckedAt),
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum DashboardFilter { all, down, degraded, paused }

List<Monitor> applyDashboardFilter(
  List<Monitor> monitors,
  DashboardFilter filter,
) {
  return switch (filter) {
    DashboardFilter.all => monitors,
    DashboardFilter.down => monitors
        .where((m) => m.currentStatus == MonitorStatus.down)
        .toList(),
    DashboardFilter.degraded => monitors
        .where((m) => m.currentStatus == MonitorStatus.degraded)
        .toList(),
    DashboardFilter.paused => monitors
        .where((m) => m.currentStatus == MonitorStatus.paused)
        .toList(),
  };
}
