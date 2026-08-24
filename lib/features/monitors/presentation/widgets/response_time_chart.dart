import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/accessibility/chart_semantics.dart';
import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../monitors/domain/check_result.dart';

class ResponseTimeChart extends StatelessWidget {
  const ResponseTimeChart({
    required this.checks,
    super.key,
  });

  final List<CheckResult> checks;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    if (checks.isEmpty) {
      return SizedBox(
        height: 180,
        child: Center(
          child: Text(
            l10n.noChecksYet,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    final sorted = [...checks]
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
    final spots = <FlSpot>[];
    for (var i = 0; i < sorted.length; i++) {
      final ms = sorted[i].responseTimeMs;
      if (ms != null) {
        spots.add(FlSpot(i.toDouble(), ms.toDouble()));
      }
    }

    if (spots.isEmpty) {
      return SizedBox(
        height: 180,
        child: Center(child: Text(l10n.noChecksYet)),
      );
    }

    final maxY = spots.map((s) => s.y).reduce((a, b) => a > b ? a : b);

    return ChartSemantics(
      label: l10n.responseTimeChartSummary(
        checks.length,
        spots.isNotEmpty ? spots.last.y.toInt() : 0,
      ),
      child: SizedBox(
      height: 180,
      child: LineChart(
        LineChartData(
          minY: 0,
          maxY: maxY * 1.15,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: maxY / 4,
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
                reservedSize: 36,
                getTitlesWidget: (value, meta) => Text(
                  '${value.toInt()}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontSize: 10,
                  ),
                ),
              ),
            ),
            bottomTitles: const AxisTitles(),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: tokens.sparkline,
              barWidth: 2.5,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: tokens.chartFill,
              ),
            ),
          ],
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (spots) {
                return spots.map((spot) {
                  return LineTooltipItem(
                    l10n.msUnit(spot.y.toInt()),
                    theme.textTheme.labelMedium!,
                  );
                }).toList();
              },
            ),
          ),
        ),
      ),
    ),
    );
  }
}
