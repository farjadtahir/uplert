import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/theme/app_theme.dart';
import 'package:uplert/core/widgets/empty_error_state.dart';
import 'package:uplert/core/widgets/status_pill.dart';
import 'package:uplert/core/domain/enums.dart';
import 'package:uplert/l10n/app_localizations.dart';

Widget _wrap(Widget child, {required ThemeData theme}) {
  return MaterialApp(
    theme: theme,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('golden widgets', () {
    testWidgets('empty state light', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const EmptyState(
            title: 'No monitors yet',
            body: 'Add your first monitor to start tracking uptime.',
          ),
          theme: AppTheme.light(),
        ),
      );
      await expectLater(
        find.byType(EmptyState),
        matchesGoldenFile('goldens/empty_state_light.png'),
      );
    });

    testWidgets('empty state dark', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const EmptyState(
            title: 'No monitors yet',
            body: 'Add your first monitor to start tracking uptime.',
          ),
          theme: AppTheme.dark(),
        ),
      );
      await expectLater(
        find.byType(EmptyState),
        matchesGoldenFile('goldens/empty_state_dark.png'),
      );
    });

    testWidgets('status pill light', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const StatusPill(status: MonitorStatus.down),
          theme: AppTheme.light(),
        ),
      );
      await expectLater(
        find.byType(StatusPill),
        matchesGoldenFile('goldens/status_pill_down_light.png'),
      );
    });

    testWidgets('status pill amoled', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const StatusPill(status: MonitorStatus.up),
          theme: AppTheme.dark(amoled: true),
        ),
      );
      await expectLater(
        find.byType(StatusPill),
        matchesGoldenFile('goldens/status_pill_up_amoled.png'),
      );
    });
  });
}
