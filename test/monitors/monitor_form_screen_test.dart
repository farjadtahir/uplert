import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/di/providers.dart';
import 'package:uplert/core/theme/app_theme.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/monitors/presentation/monitor_form_screen.dart';
import 'package:uplert/l10n/app_localizations.dart';

void main() {
  testWidgets('new monitor form opens with an empty production seed', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          mockSeedProvider.overrideWithValue(MockSeed(monitorCount: 0)),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const MonitorFormScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(TextFormField), findsWidgets);
  });
}
