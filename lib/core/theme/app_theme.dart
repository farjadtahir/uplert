import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'uplert_tokens.dart';

/// Seed colour for Material 3 colour schemes. Accent can be overridden later
/// from settings without hardcoding hex in widgets.
const Color kDefaultSeedColour = Color(0xFF0F6E56);

abstract final class AppTheme {
  static ThemeData light({Color? seed, bool dynamic = false, ColorScheme? dynamicScheme}) {
    final scheme = dynamicScheme ??
        ColorScheme.fromSeed(
          seedColor: seed ?? kDefaultSeedColour,
          brightness: Brightness.light,
        );
    return _base(scheme: scheme, tokens: UplertTokens.light);
  }

  static ThemeData dark({
    Color? seed,
    bool amoled = false,
    ColorScheme? dynamicScheme,
  }) {
    final baseScheme = dynamicScheme ??
        ColorScheme.fromSeed(
          seedColor: seed ?? kDefaultSeedColour,
          brightness: Brightness.dark,
        );
    final scheme = amoled
        ? baseScheme.copyWith(
            surface: const Color(0xFF000000),
            surfaceContainerLowest: const Color(0xFF000000),
          )
        : baseScheme;
    return _base(
      scheme: scheme,
      tokens: amoled ? UplertTokens.amoled : UplertTokens.dark,
      amoled: amoled,
    );
  }

  static ThemeData _base({
    required ColorScheme scheme,
    required UplertTokens tokens,
    bool amoled = false,
  }) {
    final isDark = scheme.brightness == Brightness.dark;
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      brightness: scheme.brightness,
      scaffoldBackgroundColor: amoled ? Colors.black : scheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: amoled ? Colors.black : scheme.surface,
        foregroundColor: scheme.onSurface,
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
        ),
        color: scheme.surfaceContainerLow,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: tokens.space8 + tokens.space2,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        indicatorColor: scheme.secondaryContainer,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(tokens.radiusSm),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: tokens.space4,
          vertical: tokens.space3,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusSm),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusSm),
        ),
      ),
      extensions: <ThemeExtension<dynamic>>[tokens],
    );
  }
}
