import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/analytics_repository.dart';

class IncidentFrequencyChart extends StatelessWidget {
  const IncidentFrequencyChart({
    required this.buckets,
    super.key,
  });

  final List<IncidentFrequencyBucket> buckets;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    if (buckets.isEmpty) {
      return SizedBox(
        height: 160,
        child: Center(child: Text(l10n.noIncidentsTitle)),
      );
    }

    final maxCount = buckets.map((b) => b.count).fold(0, (a, b) => a > b ? a : b);
    final maxY = (maxCount + 1).toDouble();

    return SizedBox(
      height: 180,
      child: BarChart(
        BarChartData(
          maxY: maxY,
          minY: 0,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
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
                reservedSize: 24,
                getTitlesWidget: (value, meta) => Text(
                  value.toInt().toString(),
                  style: theme.textTheme.labelSmall?.copyWith(fontSize: 10),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= buckets.length) {
                    return const SizedBox.shrink();
                  }
                  if (buckets.length > 14 && index.isOdd) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      DateFormat.Md().format(buckets[index].date.toLocal()),
                      style: theme.textTheme.labelSmall?.copyWith(fontSize: 9),
                    ),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          barGroups: [
            for (var i = 0; i < buckets.length; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: buckets[i].count.toDouble(),
                    color: tokens.statusDown,
                    width: buckets.length > 14 ? 8 : 14,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ],
              ),
          ],
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final bucket = buckets[group.x.toInt()];
                return BarTooltipItem(
                  '${DateFormat.yMMMd().format(bucket.date.toLocal())}\n${bucket.count}',
                  theme.textTheme.labelMedium!,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
