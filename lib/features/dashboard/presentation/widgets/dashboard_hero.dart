import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../monitors/domain/monitor_repository.dart';

Color availabilityColor(UplertTokens tokens, double percent) {
  if (percent >= 99.5) return tokens.statusUp;
  if (percent >= 98) return tokens.statusDegraded;
  return tokens.statusDown;
}

class DashboardHeroCard extends StatelessWidget {
  const DashboardHeroCard({
    required this.summary,
    super.key,
  });

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final hasIssues = summary.down > 0 || summary.degraded > 0;
    final metricColor = availabilityColor(tokens, summary.availabilityPercent);
    final message = hasIssues
        ? l10n.needsAttention(summary.down + summary.degraded)
        : l10n.allSystemsOperational;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(tokens.space4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(tokens.radiusLg),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.dashboardOverview,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              letterSpacing: 0.3,
            ),
          ),
          SizedBox(height: tokens.space3),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                summary.availabilityPercent.toStringAsFixed(1),
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1,
                  letterSpacing: -1,
                  color: metricColor,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: tokens.space1,
                  bottom: tokens.space1,
                ),
                child: Text(
                  '%',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: metricColor.withValues(alpha: 0.75),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: tokens.space1),
          Text(
            l10n.availability24h,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: tokens.space3),
          ClipRRect(
            borderRadius: BorderRadius.circular(tokens.radiusSm),
            child: LinearProgressIndicator(
              value: (summary.availabilityPercent / 100).clamp(0, 1),
              minHeight: 4,
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
              color: metricColor,
            ),
          ),
          SizedBox(height: tokens.space4),
          Divider(
            height: 1,
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35),
          ),
          SizedBox(height: tokens.space3),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                hasIssues
                    ? Icons.warning_amber_rounded
                    : Icons.check_circle_outline,
                size: 18,
                color: hasIssues ? tokens.statusDegraded : tokens.statusUp,
              ),
              SizedBox(width: tokens.space2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      message,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                    SizedBox(height: tokens.space1),
                    Text(
                      '${l10n.monitorsCount(summary.total)} · ${l10n.lastUpdated(DateFormat.jm().format(summary.generatedAt.toLocal()))}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DashboardStatGrid extends StatelessWidget {
  const DashboardStatGrid({required this.summary, super.key});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;

    final stats = [
      _StatData(l10n.statusUp, summary.up, tokens.statusUp, Icons.check_circle_outline),
      _StatData(l10n.statusDown, summary.down, tokens.statusDown, Icons.error_outline),
      _StatData(
        l10n.statusDegraded,
        summary.degraded,
        tokens.statusDegraded,
        Icons.trending_down,
      ),
      _StatData(
        l10n.statusPaused,
        summary.paused,
        tokens.statusPaused,
        Icons.pause_circle_outline,
      ),
    ];

    return Row(
      children: [
        for (var i = 0; i < stats.length; i++) ...[
          if (i > 0) SizedBox(width: tokens.space2),
          Expanded(child: _StatTile(data: stats[i])),
        ],
      ],
    );
  }
}

class _StatData {
  const _StatData(this.label, this.value, this.color, this.icon);

  final String label;
  final int value;
  final Color color;
  final IconData icon;
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.data});

  final _StatData data;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tokens.space2,
        vertical: tokens.space3,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(tokens.radiusMd),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        children: [
          Icon(data.icon, size: 18, color: data.color),
          SizedBox(height: tokens.space1),
          Text(
            '${data.value}',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            data.label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class DashboardAlertBanner extends StatelessWidget {
  const DashboardAlertBanner({
    required this.downCount,
    required this.degradedCount,
    super.key,
  });

  final int downCount;
  final int degradedCount;

  @override
  Widget build(BuildContext context) {
    if (downCount == 0 && degradedCount == 0) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final isCritical = downCount > 0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(tokens.space3),
      decoration: BoxDecoration(
        color: isCritical
            ? tokens.bannerBackground
            : tokens.offlineBannerBackground,
        borderRadius: BorderRadius.circular(tokens.radiusMd),
        border: Border.all(
          color: (isCritical
                  ? tokens.bannerForeground
                  : tokens.offlineBannerForeground)
              .withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isCritical ? Icons.warning_amber_rounded : Icons.info_outline,
            color: isCritical
                ? tokens.bannerForeground
                : tokens.offlineBannerForeground,
          ),
          SizedBox(width: tokens.space3),
          Expanded(
            child: Text(
              downCount > 0
                  ? l10n.monitorsDownBanner(downCount)
                  : l10n.monitorsDegradedBanner(degradedCount),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isCritical
                    ? tokens.bannerForeground
                    : tokens.offlineBannerForeground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
