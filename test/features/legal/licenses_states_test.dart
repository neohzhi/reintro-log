import 'dart:async';

import 'package:flutter/foundation.dart'
    show LicenseEntryCollector, LicenseEntryWithLineBreaks, LicenseRegistry;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/features/legal/licenses_screen.dart';
import 'package:reintro_log/l10n/app_localizations.dart';

import '../../l10n/test_l10n_app.dart';

/// Replaces every registered licence with [collector] for one test.
void _useLicenses(LicenseEntryCollector collector) {
  LicenseRegistry.reset();
  addTearDown(LicenseRegistry.reset);
  LicenseRegistry.addLicense(collector);
}

Future<void> _pump(WidgetTester tester, {bool reduceMotion = false}) =>
    tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        localizationsDelegates: kTestLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(disableAnimations: reduceMotion),
          child: child!,
        ),
        home: const LicensesScreen(),
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final l10n = lookupAppLocalizations(const Locale('en'));

  testWidgets('retry shows a labelled spinner, then the list', (tester) async {
    var loads = 0;
    final gate = Completer<void>();
    _useLicenses(() async* {
      loads++;
      if (loads == 1) throw StateError('unreadable');
      await gate.future;
      yield const LicenseEntryWithLineBreaks(<String>['alpha'], 'alpha text');
    });

    await _pump(tester);
    await tester.pump();
    expect(find.text(l10n.licensesLoadError), findsOneWidget);

    await tester.tap(find.text(l10n.commonTryAgain));
    await tester.pump();
    expect(tester.takeException(), isNull);
    // The old error must not stay up while the new load runs.
    expect(find.text(l10n.licensesLoadError), findsNothing);
    final spinner = tester.widget<CircularProgressIndicator>(
      find.byType(CircularProgressIndicator),
    );
    expect(spinner.semanticsLabel, l10n.commonLoading);

    gate.complete();
    await tester.pumpAndSettle();
    expect(find.text('alpha'), findsOneWidget);
  });

  testWidgets('an empty registry shows the error, not a blank page', (
    tester,
  ) async {
    _useLicenses(() async* {});

    await _pump(tester);
    await tester.pumpAndSettle();

    expect(find.text(l10n.licensesLoadError), findsOneWidget);
    expect(find.text(l10n.commonTryAgain), findsOneWidget);
  });

  for (final reduced in [true, false]) {
    testWidgets('licence page transition, reduced motion: $reduced', (
      tester,
    ) async {
      _useLicenses(() async* {
        yield const LicenseEntryWithLineBreaks(<String>['alpha'], 'alpha text');
      });

      await _pump(tester, reduceMotion: reduced);
      await tester.pumpAndSettle();
      await tester.tap(find.text('alpha'));
      await tester.pump();
      await tester.pump();

      final route = ModalRoute.of(tester.element(find.text('alpha text')))!;
      expect(route.transitionDuration == Duration.zero, reduced);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
