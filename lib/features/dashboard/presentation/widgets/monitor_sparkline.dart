import 'dart:math';

import 'package:flutter/material.dart';

import '../../../../core/domain/enums.dart';
import '../../../../core/theme/uplert_tokens.dart';
import '../../../monitors/domain/monitor.dart';

/// Lightweight 24-point sparkline derived from monitor state for list previews.
class MonitorSparkline extends StatelessWidget {
  const MonitorSparkline({
    required this.monitor,
    super.key,
  });

  final Monitor monitor;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final values = _valuesFor(monitor);
    final color = switch (monitor.currentStatus) {
      MonitorStatus.down => tokens.statusDown,
      MonitorStatus.degraded => tokens.statusDegraded,
      MonitorStatus.paused => tokens.statusPaused,
      MonitorStatus.maintenance => tokens.statusMaintenance,
      _ => tokens.sparkline,
    };

    return CustomPaint(
      size: const Size(72, 28),
      painter: _SparklinePainter(values: values, color: color),
    );
  }

  static List<double> _valuesFor(Monitor monitor) {
    final random = Random(monitor.id.hashCode);
    final base = (monitor.lastResponseTimeMs ?? 120).toDouble();
    return List<double>.generate(24, (index) {
      if (monitor.currentStatus == MonitorStatus.down && index >= 18) {
        return 0;
      }
      if (monitor.currentStatus == MonitorStatus.degraded && index >= 16) {
        return base * 1.8 + random.nextInt(80);
      }
      return max(8, base + random.nextInt(50) - 25);
    });
  }
}

class _SparklinePainter extends CustomPainter {
  _SparklinePainter({required this.values, required this.color});

  final List<double> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

    final maxVal = values.reduce(max).clamp(1, double.infinity);
    final minVal = values.reduce(min);
    final range = (maxVal - minVal).clamp(1, double.infinity);

    final fillPath = Path();
    final linePath = Path();

    for (var i = 0; i < values.length; i++) {
      final x = i / (values.length - 1) * size.width;
      final normalized = (values[i] - minVal) / range;
      final y = size.height - (normalized * (size.height - 4)) - 2;

      if (i == 0) {
        linePath.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        linePath.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..color = color.withValues(alpha: 0.12)
        ..style = PaintingStyle.fill,
    );

    canvas.drawPath(
      linePath,
      Paint()
        ..color = color
        ..strokeWidth = 1.8
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) {
    return oldDelegate.values != values || oldDelegate.color != color;
  }
}
