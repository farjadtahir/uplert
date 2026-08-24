import 'package:flutter/material.dart';

/// Returns true when the platform reduce-motion setting is enabled.
bool isReducedMotionEnabled(BuildContext context) {
  return MediaQuery.disableAnimationsOf(context);
}

/// Animation duration respecting reduce-motion (instant when disabled).
Duration motionDuration(BuildContext context, {Duration normal = const Duration(milliseconds: 200)}) {
  return isReducedMotionEnabled(context) ? Duration.zero : normal;
}

/// Curved animation respecting reduce-motion.
Curve motionCurve(BuildContext context, {Curve normal = Curves.easeOut}) {
  return isReducedMotionEnabled(context) ? Curves.linear : normal;
}
