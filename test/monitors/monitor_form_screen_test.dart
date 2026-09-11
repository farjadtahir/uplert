import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/di/providers.dart';
import 'package:uplert/core/theme/app_theme.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/monitors/presentation/monitor_form_screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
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

  testWidgets('form groups its fields and shows one primary action', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          mockSeedProvider.overrideWithValue(MockSeed(monitorCount: 0)),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const MonitorFormScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // The step name is stated once, in the progress header.
    expect(find.text('Step 1 of 4'), findsOneWidget);
    expect(find.text('Basics'), findsOneWidget);

    // Fields are grouped under headings rather than listed flat.
    expect(find.text('What to monitor'), findsOneWidget);
    expect(find.text('Monitor type'), findsOneWidget);
    expect(find.text('Organisation'), findsOneWidget);

    // Exactly one filled button, so the action that advances is unambiguous.
    expect(find.byType(FilledButton), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
