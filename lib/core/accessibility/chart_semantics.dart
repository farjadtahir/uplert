import 'package:flutter/material.dart';

/// Wraps a chart with a screen-reader accessible text summary.
class ChartSemantics extends StatelessWidget {
  const ChartSemantics({
    required this.label,
    required this.child,
    super.key,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      container: true,
      child: ExcludeSemantics(
        child: child,
      ),
    );
  }
}
