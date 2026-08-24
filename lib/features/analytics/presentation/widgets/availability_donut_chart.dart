import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/analytics_repository.dart';

class AvailabilityDonutChart extends StatelessWidget {
  const AvailabilityDonutChart({
    required this.summary,
    super.key,
  });

  final AnalyticsSummary summary;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    if (summary.total == 0) {
      return SizedBox(
        height: 180,
        child: Center(child: Text(l10n.noChecksYet)),
      );
    }

    final sections = <PieChartSectionData>[
      if (summary.up > 0)
        _section(
          summary.up.toDouble(),
          tokens.statusUp,
          l10n.statusUp,
        ),
      if (summary.down > 0)
        _section(
          summary.down.toDouble(),
          tokens.statusDown,
          l10n.statusDown,
        ),
      if (summary.degraded > 0)
        _section(
          summary.degraded.toDouble(),
          tokens.statusDegraded,
          l10n.statusDegraded,
        ),
      if (summary.paused > 0)
        _section(
          summary.paused.toDouble(),
          tokens.statusPaused,
          l10n.statusPaused,
        ),
    ];

    return SizedBox(
      height: 200,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 42,
                sections: sections,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${summary.availabilityPercent.toStringAsFixed(1)}%',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.availability,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: tokens.space3),
                _LegendRow(
                  color: tokens.statusUp,
                  label: l10n.statusUp,
                  value: summary.up,
                ),
                _LegendRow(
                  color: tokens.statusDown,
                  label: l10n.statusDown,
                  value: summary.down,
                ),
                _LegendRow(
                  color: tokens.statusDegraded,
                  label: l10n.statusDegraded,
                  value: summary.degraded,
                ),
                _LegendRow(
                  color: tokens.statusPaused,
                  label: l10n.statusPaused,
                  value: summary.paused,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PieChartSectionData _section(double value, Color color, String title) {
    return PieChartSectionData(
      value: value,
      color: color,
      title: value >= 1 ? value.toInt().toString() : '',
      radius: 52,
      titleStyle: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.color,
    required this.label,
    required this.value,
  });

  final Color color;
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Padding(
      padding: EdgeInsets.only(bottom: tokens.space1),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: tokens.space2),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          Text(
            '$value',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
