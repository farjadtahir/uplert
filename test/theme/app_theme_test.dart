import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/theme/app_theme.dart';
import 'package:uplert/core/theme/uplert_tokens.dart';

void main() {
  test('light and dark themes expose UplertTokens', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();
    final amoled = AppTheme.dark(amoled: true);

    expect(light.extension<UplertTokens>(), isNotNull);
    expect(dark.extension<UplertTokens>(), isNotNull);
    expect(amoled.scaffoldBackgroundColor, Colors.black);
    expect(light.extension<UplertTokens>()!.space4, 16);
    expect(light.extension<UplertTokens>()!.minTapTarget, 48);
  });
}
