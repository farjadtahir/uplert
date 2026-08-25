import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../../core/domain/enums.dart';
import '../../../../core/theme/uplert_tokens.dart';
import '../../../../core/widgets/status_pill.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../monitors/domain/monitor.dart';
import 'monitor_sparkline.dart';

export '../../domain/dashboard_list_query.dart';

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

String statusLabel(AppLocalizations l10n, MonitorStatus status) =>
    switch (status) {
      MonitorStatus.up => l10n.statusUp,
      MonitorStatus.down => l10n.statusDown,
      MonitorStatus.degraded => l10n.statusDegraded,
      MonitorStatus.paused => l10n.statusPaused,
      MonitorStatus.maintenance => l10n.statusMaintenance,
      MonitorStatus.unknown => l10n.statusUnknown,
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
    this.onPause,
    this.onCheckNow,
    this.onMute,
    this.onDelete,
    this.compact = false,
    super.key,
  });

  final Monitor monitor;
  final VoidCallback onTap;
  final VoidCallback? onPause;
  final VoidCallback? onCheckNow;
  final VoidCallback? onMute;
  final VoidCallback? onDelete;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        tokens.space4,
        0,
        tokens.space4,
        tokens.space3,
      ),
      child: Slidable(
        key: ValueKey(monitor.id),
        startActionPane: onDelete == null
            ? null
            : ActionPane(
                motion: const DrawerMotion(),
                extentRatio: 0.28,
                children: [
                  SlidableAction(
                    onPressed: (_) => onDelete?.call(),
                    backgroundColor: Theme.of(context).colorScheme.error,
                    foregroundColor: Theme.of(context).colorScheme.onError,
                    icon: Icons.delete_outline_rounded,
                    label: l10n.delete,
                  ),
                ],
              ),
        endActionPane: ActionPane(
          motion: const DrawerMotion(),
          extentRatio: 0.55,
          children: [
            SlidableAction(
              onPressed: (_) => onCheckNow?.call(),
              backgroundColor: tokens.statusUp,
              foregroundColor: Colors.white,
              icon: Icons.refresh_rounded,
              label: l10n.checkNow,
            ),
            SlidableAction(
              onPressed: (_) => onPause?.call(),
              backgroundColor: tokens.statusPaused,
              foregroundColor: Colors.white,
              icon: monitor.isPaused
                  ? Icons.play_arrow_rounded
                  : Icons.pause_rounded,
              label: monitor.isPaused ? l10n.resume : l10n.pause,
            ),
            SlidableAction(
              onPressed: (_) => onMute?.call(),
              backgroundColor: tokens.statusDegraded,
              foregroundColor: Colors.white,
              icon: Icons.notifications_off_outlined,
              label: l10n.muteOneHour,
            ),
          ],
        ),
        child: _MonitorCardBody(
          monitor: monitor,
          onTap: onTap,
          compact: compact,
        ),
      ),
    );
  }
}

class _MonitorCardBody extends StatelessWidget {
  const _MonitorCardBody({
    required this.monitor,
    required this.onTap,
    required this.compact,
  });

  final Monitor monitor;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final host = Uri.tryParse(monitor.url)?.host ?? monitor.url;
    final accent = statusColor(tokens, monitor.currentStatus);
    final priority = priorityColor(tokens, monitor.priority);

    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(tokens.radiusMd),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Semantics(
        button: true,
        label: '${monitor.name}, ${statusLabel(l10n, monitor.currentStatus)}',
        child: InkWell(
        onTap: onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 4, color: accent),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(compact ? tokens.space2 : tokens.space3),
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
                          if (!compact)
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
                      if (!compact) ...[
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
                                      monitor.uptimePercent24h
                                          .toStringAsFixed(1),
                                    ),
                                    style:
                                        theme.textTheme.labelMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  if (monitor.lastResponseTimeMs != null)
                                    Text(
                                      l10n.msUnit(monitor.lastResponseTimeMs!),
                                      style:
                                          theme.textTheme.labelSmall?.copyWith(
                                        color: theme
                                            .colorScheme.onSurfaceVariant,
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
                                    color:
                                        theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                Text(
                                  relativeCheckedAt(
                                    l10n,
                                    monitor.lastCheckedAt,
                                  ),
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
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
