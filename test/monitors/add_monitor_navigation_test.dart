import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uplert/core/di/providers.dart';
import 'package:uplert/core/routing/app_router.dart';
import 'package:uplert/core/routing/routes.dart';
import 'package:uplert/core/security/failed_attempt_service.dart';
import 'package:uplert/core/security/passcode_service.dart';
import 'package:uplert/core/theme/app_theme.dart';
import 'package:uplert/core/theme/theme_controller.dart';
import 'package:uplert/features/auth/data/mock_auth_repository.dart';
import 'package:uplert/features/auth/domain/auth_session.dart';
import 'package:uplert/features/monitors/data/mock_seed.dart';
import 'package:uplert/features/monitors/presentation/monitor_form_screen.dart';
import 'package:uplert/l10n/app_localizations.dart';

class SignedInRepository extends MockAuthRepository {
  SignedInRepository(this.seed)
    : super(seed, PasscodeService(store: InMemorySecureKeyStore()));
  final MockSeed seed;
  @override
  Future<AuthSession?> restoreSession() async => seed.session;
}

void main() {
  for (final usePlus in [false, true]) {
    testWidgets(
      'opens and saves from ${usePlus ? 'plus icon' : 'Add Monitor button'}',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        final prefs = await SharedPreferences.getInstance();
        final seed = MockSeed(monitorCount: 0);
        final container = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            mockSeedProvider.overrideWithValue(seed),
            authRepositoryProvider.overrideWithValue(SignedInRepository(seed)),
            failedAttemptServiceProvider.overrideWithValue(
              FailedAttemptService(store: InMemorySecureKeyStore()),
            ),
          ],
        );
        addTearDown(container.dispose);
        final router = container.read(appRouterProvider);
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp.router(
              theme: AppTheme.light(),
              routerConfig: router,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpAndSettle();
        if (usePlus) {
          await tester.tap(find.byIcon(Icons.add_rounded));
        } else {
          await tester.ensureVisible(
            find.widgetWithText(FilledButton, 'Add monitor'),
          );
          await tester.pumpAndSettle();
          await tester.tap(find.widgetWithText(FilledButton, 'Add monitor'));
        }
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(MonitorFormScreen), findsOneWidget);
        await tester.enterText(find.byType(TextFormField).at(0), 'Example');
        await tester.enterText(
          find.byType(TextFormField).at(1),
          'https://example.com',
        );
        await tester.tap(find.widgetWithText(TextButton, 'Save'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(seed.monitors.single.name, 'Example');
        expect(find.byType(MonitorFormScreen), findsNothing);
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpAndSettle();
        router.push(Routes.addMonitor);
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextFormField).at(0), 'Unsaved');
        await tester.pump();
        await tester.pageBack();
        await tester.pumpAndSettle();
        expect(find.byType(AlertDialog), findsOneWidget);
        await tester.tap(find.widgetWithText(FilledButton, 'Discard'));
        await tester.pumpAndSettle();
        expect(find.byType(MonitorFormScreen), findsNothing);
        expect(seed.monitors.length, 1);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }
}
