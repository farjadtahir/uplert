import 'package:flutter/material.dart';

/// Design tokens exposed via [ThemeExtension].
///
/// Widget code must read colours / spacing / radii from here — never hardcode
/// hex values or magic numbers in feature widgets.
@immutable
class UplertTokens extends ThemeExtension<UplertTokens> {
  const UplertTokens({
    required this.statusUp,
    required this.statusDown,
    required this.statusDegraded,
    required this.statusPaused,
    required this.statusMaintenance,
    required this.statusUnknown,
    required this.priorityCritical,
    required this.priorityHigh,
    required this.priorityNormal,
    required this.priorityLow,
    required this.bannerBackground,
    required this.bannerForeground,
    required this.chartGrid,
    required this.chartFill,
    required this.sparkline,
    required this.offlineBannerBackground,
    required this.offlineBannerForeground,
    required this.space1,
    required this.space2,
    required this.space3,
    required this.space4,
    required this.space5,
    required this.space6,
    required this.space8,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.minTapTarget,
    required this.listRowHeightComfortable,
    required this.listRowHeightCompact,
  });

  // Status
  final Color statusUp;
  final Color statusDown;
  final Color statusDegraded;
  final Color statusPaused;
  final Color statusMaintenance;
  final Color statusUnknown;

  // Priority
  final Color priorityCritical;
  final Color priorityHigh;
  final Color priorityNormal;
  final Color priorityLow;

  // Surfaces
  final Color bannerBackground;
  final Color bannerForeground;
  final Color chartGrid;
  final Color chartFill;
  final Color sparkline;
  final Color offlineBannerBackground;
  final Color offlineBannerForeground;

  // Spacing (8pt scale)
  final double space1; // 4
  final double space2; // 8
  final double space3; // 12
  final double space4; // 16
  final double space5; // 24
  final double space6; // 32
  final double space8; // 48

  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double minTapTarget;
  final double listRowHeightComfortable;
  final double listRowHeightCompact;

  static const light = UplertTokens(
    statusUp: Color(0xFF1B7F4E),
    statusDown: Color(0xFFC62828),
    statusDegraded: Color(0xFFC77700),
    statusPaused: Color(0xFF5C6B7A),
    statusMaintenance: Color(0xFF1565C0),
    statusUnknown: Color(0xFF78909C),
    priorityCritical: Color(0xFFB71C1C),
    priorityHigh: Color(0xFFE65100),
    priorityNormal: Color(0xFF1565C0),
    priorityLow: Color(0xFF546E7A),
    bannerBackground: Color(0xFFFFEBEE),
    bannerForeground: Color(0xFFB71C1C),
    chartGrid: Color(0xFFE0E6ED),
    chartFill: Color(0x331B7F4E),
    sparkline: Color(0xFF1B7F4E),
    offlineBannerBackground: Color(0xFFFFF3E0),
    offlineBannerForeground: Color(0xFFE65100),
    space1: 4,
    space2: 8,
    space3: 12,
    space4: 16,
    space5: 24,
    space6: 32,
    space8: 48,
    radiusSm: 8,
    radiusMd: 12,
    radiusLg: 16,
    minTapTarget: 48,
    listRowHeightComfortable: 88,
    listRowHeightCompact: 64,
  );

  static const dark = UplertTokens(
    statusUp: Color(0xFF4CAF7A),
    statusDown: Color(0xFFEF5350),
    statusDegraded: Color(0xFFFFB74D),
    statusPaused: Color(0xFF90A4AE),
    statusMaintenance: Color(0xFF64B5F6),
    statusUnknown: Color(0xFFB0BEC5),
    priorityCritical: Color(0xFFEF9A9A),
    priorityHigh: Color(0xFFFFB74D),
    priorityNormal: Color(0xFF90CAF9),
    priorityLow: Color(0xFFB0BEC5),
    bannerBackground: Color(0xFF3E1F1F),
    bannerForeground: Color(0xFFFFCDD2),
    chartGrid: Color(0xFF2A3441),
    chartFill: Color(0x334CAF7A),
    sparkline: Color(0xFF4CAF7A),
    offlineBannerBackground: Color(0xFF3E2E1A),
    offlineBannerForeground: Color(0xFFFFCC80),
    space1: 4,
    space2: 8,
    space3: 12,
    space4: 16,
    space5: 24,
    space6: 32,
    space8: 48,
    radiusSm: 8,
    radiusMd: 12,
    radiusLg: 16,
    minTapTarget: 48,
    listRowHeightComfortable: 88,
    listRowHeightCompact: 64,
  );

  /// AMOLED: same semantic colours as dark, used with a pure-black scaffold.
  static const amoled = dark;

  @override
  UplertTokens copyWith({
    Color? statusUp,
    Color? statusDown,
    Color? statusDegraded,
    Color? statusPaused,
    Color? statusMaintenance,
    Color? statusUnknown,
    Color? priorityCritical,
    Color? priorityHigh,
    Color? priorityNormal,
    Color? priorityLow,
    Color? bannerBackground,
    Color? bannerForeground,
    Color? chartGrid,
    Color? chartFill,
    Color? sparkline,
    Color? offlineBannerBackground,
    Color? offlineBannerForeground,
    double? space1,
    double? space2,
    double? space3,
    double? space4,
    double? space5,
    double? space6,
    double? space8,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? minTapTarget,
    double? listRowHeightComfortable,
    double? listRowHeightCompact,
  }) {
    return UplertTokens(
      statusUp: statusUp ?? this.statusUp,
      statusDown: statusDown ?? this.statusDown,
      statusDegraded: statusDegraded ?? this.statusDegraded,
      statusPaused: statusPaused ?? this.statusPaused,
      statusMaintenance: statusMaintenance ?? this.statusMaintenance,
      statusUnknown: statusUnknown ?? this.statusUnknown,
      priorityCritical: priorityCritical ?? this.priorityCritical,
      priorityHigh: priorityHigh ?? this.priorityHigh,
      priorityNormal: priorityNormal ?? this.priorityNormal,
      priorityLow: priorityLow ?? this.priorityLow,
      bannerBackground: bannerBackground ?? this.bannerBackground,
      bannerForeground: bannerForeground ?? this.bannerForeground,
      chartGrid: chartGrid ?? this.chartGrid,
      chartFill: chartFill ?? this.chartFill,
      sparkline: sparkline ?? this.sparkline,
      offlineBannerBackground:
          offlineBannerBackground ?? this.offlineBannerBackground,
      offlineBannerForeground:
          offlineBannerForeground ?? this.offlineBannerForeground,
      space1: space1 ?? this.space1,
      space2: space2 ?? this.space2,
      space3: space3 ?? this.space3,
      space4: space4 ?? this.space4,
      space5: space5 ?? this.space5,
      space6: space6 ?? this.space6,
      space8: space8 ?? this.space8,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      minTapTarget: minTapTarget ?? this.minTapTarget,
      listRowHeightComfortable:
          listRowHeightComfortable ?? this.listRowHeightComfortable,
      listRowHeightCompact: listRowHeightCompact ?? this.listRowHeightCompact,
    );
  }

  @override
  UplertTokens lerp(ThemeExtension<UplertTokens>? other, double t) {
    if (other is! UplertTokens) return this;
    return UplertTokens(
      statusUp: Color.lerp(statusUp, other.statusUp, t)!,
      statusDown: Color.lerp(statusDown, other.statusDown, t)!,
      statusDegraded: Color.lerp(statusDegraded, other.statusDegraded, t)!,
      statusPaused: Color.lerp(statusPaused, other.statusPaused, t)!,
      statusMaintenance:
          Color.lerp(statusMaintenance, other.statusMaintenance, t)!,
      statusUnknown: Color.lerp(statusUnknown, other.statusUnknown, t)!,
      priorityCritical:
          Color.lerp(priorityCritical, other.priorityCritical, t)!,
      priorityHigh: Color.lerp(priorityHigh, other.priorityHigh, t)!,
      priorityNormal: Color.lerp(priorityNormal, other.priorityNormal, t)!,
      priorityLow: Color.lerp(priorityLow, other.priorityLow, t)!,
      bannerBackground:
          Color.lerp(bannerBackground, other.bannerBackground, t)!,
      bannerForeground:
          Color.lerp(bannerForeground, other.bannerForeground, t)!,
      chartGrid: Color.lerp(chartGrid, other.chartGrid, t)!,
      chartFill: Color.lerp(chartFill, other.chartFill, t)!,
      sparkline: Color.lerp(sparkline, other.sparkline, t)!,
      offlineBannerBackground: Color.lerp(
        offlineBannerBackground,
        other.offlineBannerBackground,
        t,
      )!,
      offlineBannerForeground: Color.lerp(
        offlineBannerForeground,
        other.offlineBannerForeground,
        t,
      )!,
      space1: lerpDouble(space1, other.space1, t)!,
      space2: lerpDouble(space2, other.space2, t)!,
      space3: lerpDouble(space3, other.space3, t)!,
      space4: lerpDouble(space4, other.space4, t)!,
      space5: lerpDouble(space5, other.space5, t)!,
      space6: lerpDouble(space6, other.space6, t)!,
      space8: lerpDouble(space8, other.space8, t)!,
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t)!,
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t)!,
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t)!,
      minTapTarget: lerpDouble(minTapTarget, other.minTapTarget, t)!,
      listRowHeightComfortable: lerpDouble(
        listRowHeightComfortable,
        other.listRowHeightComfortable,
        t,
      )!,
      listRowHeightCompact: lerpDouble(
        listRowHeightCompact,
        other.listRowHeightCompact,
        t,
      )!,
    );
  }
}

double? lerpDouble(double a, double b, double t) => a + (b - a) * t;

extension UplertTokensX on BuildContext {
  UplertTokens get tokens => Theme.of(this).extension<UplertTokens>()!;
}
