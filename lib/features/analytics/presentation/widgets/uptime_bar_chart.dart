import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/analytics_repository.dart';

class UptimeBarChart extends StatelessWidget {
  const UptimeBarChart({
    required this.stats,
    super.key,
  });

  final List<MonitorUptimeStat> stats;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    if (stats.isEmpty) {
      return SizedBox(
        height: 160,
        child: Center(child: Text(l10n.noChecksYet)),
      );
    }

    final maxY = 100.0;

    return SizedBox(
      height: (stats.length * 36.0).clamp(120, 280),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: maxY,
          minY: 0,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 25,
            getDrawingHorizontalLine: (value) => FlLine(
              color: tokens.chartGrid,
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 88,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= stats.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Text(
                      stats[index].monitorName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(fontSize: 10),
                    ),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 24,
                getTitlesWidget: (value, meta) {
                  if (value % 25 != 0) return const SizedBox.shrink();
                  return Text(
                    '${value.toInt()}',
                    style: theme.textTheme.labelSmall?.copyWith(fontSize: 10),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          barGroups: [
            for (var i = 0; i < stats.length; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: stats[i].uptimePercent,
                    color: _barColor(tokens, stats[i].uptimePercent),
                    width: 14,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
          ],
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final stat = stats[group.x.toInt()];
                return BarTooltipItem(
                  '${stat.monitorName}\n${stat.uptimePercent.toStringAsFixed(1)}%',
                  theme.textTheme.labelMedium!,
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Color _barColor(UplertTokens tokens, double uptime) {
    if (uptime >= 99.5) return tokens.statusUp;
    if (uptime >= 95) return tokens.statusDegraded;
    return tokens.statusDown;
  }
}
