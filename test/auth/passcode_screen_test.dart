import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uplert/core/di/providers.dart';
import 'package:uplert/core/security/failed_attempt_service.dart';
import 'package:uplert/core/security/passcode_service.dart';
import 'package:uplert/core/theme/app_theme.dart';
import 'package:uplert/core/theme/theme_controller.dart';
import 'package:uplert/features/auth/data/mock_auth_repository.dart';
import 'package:uplert/features/auth/presentation/passcode_screen.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/l10n/app_localizations.dart';

Future<ProviderContainer> _container() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final seed = MockSeed(monitorCount: 0);
  return ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      mockSeedProvider.overrideWithValue(seed),
      authRepositoryProvider.overrideWithValue(
        MockAuthRepository(
          seed,
          PasscodeService(store: InMemorySecureKeyStore()),
        ),
      ),
      failedAttemptServiceProvider.overrideWithValue(
        FailedAttemptService(store: InMemorySecureKeyStore()),
      ),
    ],
  );
}

Widget _app(ProviderContainer container, {ThemeData? theme}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      theme: theme ?? AppTheme.light(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const PasscodeScreen(),
    ),
  );
}

void main() {
  testWidgets('first-run setup asks for exactly 4 digits', (tester) async {
    final container = await _container();
    addTearDown(container.dispose);
    await tester.pumpWidget(_app(container));
    await tester.pumpAndSettle();

    expect(find.text('Create passcode'), findsOneWidget);
    expect(find.text('Step 1 of 2'), findsOneWidget);
    expect(
      find.text('Choose a 4-digit passcode to unlock Uplert on this device.'),
      findsOneWidget,
    );

    expect(find.bySemanticsLabel('Digit empty'), findsNWidgets(4));

    for (final digit in ['1', '2', '3', '4']) {
      await tester.tap(find.bySemanticsLabel('Digit $digit'));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    // Four digits is a complete passcode, so setup moves to confirmation.
    expect(find.text('Confirm passcode'), findsOneWidget);
    expect(find.text('Step 2 of 2'), findsOneWidget);
    expect(find.bySemanticsLabel('Digit empty'), findsNWidgets(4));
  });

  testWidgets('confirm step can start over', (tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    final container = await _container();
    addTearDown(container.dispose);
    await tester.pumpWidget(_app(container));
    await tester.pumpAndSettle();

    for (final digit in ['1', '2', '3', '4']) {
      await tester.tap(find.bySemanticsLabel('Digit $digit'));
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(find.text('Confirm passcode'), findsOneWidget);

    await tester.ensureVisible(find.text('Start over'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start over'));
    await tester.pumpAndSettle();
    expect(find.text('Create passcode'), findsOneWidget);
  });

  testWidgets('setup screen renders without overflow on a small screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320 * 3, 568 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    final container = await _container();
    addTearDown(container.dispose);
    await tester.pumpWidget(_app(container));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('passcode setup golden', (tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    final container = await _container();
    addTearDown(container.dispose);
    await tester.pumpWidget(_app(container));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(PasscodeScreen),
      matchesGoldenFile('goldens/passcode_setup_light.png'),
    );
  });
}
