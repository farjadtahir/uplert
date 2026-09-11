import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uplert/core/theme/app_theme.dart';
import 'package:uplert/features/monitors/domain/monitor.dart';
import 'package:uplert/features/monitors/presentation/monitor_detail_screen.dart';
import 'package:uplert/l10n/app_localizations.dart';

void main() {
  testWidgets('detail screen keeps a back button when the monitor fails to load', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          monitorDetailProvider('missing').overrideWith(
            (ref) => Future<Monitor>.error(StateError('not found')),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const MonitorDetailScreen(monitorId: 'missing'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Something went wrong'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
  });
}
