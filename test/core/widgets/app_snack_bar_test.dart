import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';

Widget _host(
  void Function(BuildContext context) onTap, {
  ThemeData? theme,
  double textScale = 1,
}) => MaterialApp(
  theme: theme ?? AppTheme.light(),
  builder: (context, child) => MediaQuery(
    data: MediaQuery.of(context)
        .copyWith(textScaler: TextScaler.linear(textScale)),
    child: child!,
  ),
  home: Scaffold(
    body: Builder(
      builder: (context) => Center(
        child: FilledButton(
          onPressed: () => onTap(context),
          child: const Text('go'),
        ),
      ),
    ),
  ),
);

Future<void> _show(WidgetTester tester) async {
  await tester.tap(find.text('go'));
  await tester.pump(); // build the bar
  await tester.pump(const Duration(milliseconds: 400)); // finish entering
}

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  testWidgets('success: message, check icon, and a spoken "Done"', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    try {
      await tester.pumpWidget(_host((c) => AppSnackBar.success(c, 'Saved.')));
      await _show(tester);

      expect(find.text('Saved.'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
      // SnackBar merges its content semantics, so 'Done' is combined with 'Saved.'.
      expect(find.bySemanticsLabel(RegExp('Done')), findsOneWidget);
      // A completed action needs no dismiss control.
      expect(find.byIcon(Icons.close), findsNothing);
    } finally {
      semantics.dispose();
    }
  });

  testWidgets('error: icon, close control, and it outlasts an info notice', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host((c) => AppSnackBar.error(c, 'Export failed. Please try again.')),
    );
    await _show(tester);

    expect(find.text('Export failed. Please try again.'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
    expect(find.byIcon(Icons.close), findsOneWidget);

    // Still up after the 4s an info notice lasts; gone after its 6s.
    await tester.pump(const Duration(seconds: 4));
    expect(find.text('Export failed. Please try again.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Export failed. Please try again.'), findsNothing);
  });

  testWidgets('error can be dismissed with the close control', (tester) async {
    await tester.pumpWidget(_host((c) => AppSnackBar.error(c, 'Failed.')));
    await _show(tester);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    expect(find.text('Failed.'), findsNothing);
  });

  testWidgets('info: neutral icon, no close control, gone after 4s', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host((c) => AppSnackBar.show(c, 'End that trial first.')),
    );
    await _show(tester);

    expect(find.byIcon(Icons.info_outline), findsOneWidget);
    expect(find.byIcon(Icons.close), findsNothing);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.text('End that trial first.'), findsNothing);
  });

  testWidgets('an action is shown and runs, and the bar stays longer', (
    tester,
  ) async {
    var undone = false;
    await tester.pumpWidget(
      _host(
        (c) => AppSnackBar.success(
          c,
          'Added Rice to your Food Vault.',
          action: SnackBarAction(label: 'Undo', onPressed: () => undone = true),
        ),
      ),
    );
    await _show(tester);

    // Still visible after the 3s a plain success lasts.
    await tester.pump(const Duration(seconds: 4));
    expect(find.text('Added Rice to your Food Vault.'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(undone, isTrue);
  });

  testWidgets('a new notice replaces the current one', (tester) async {
    var n = 0;
    await tester.pumpWidget(_host((c) => AppSnackBar.show(c, 'Notice ${++n}')));
    await _show(tester);
    expect(find.text('Notice 1'), findsOneWidget);

    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();

    expect(find.text('Notice 1'), findsNothing);
    expect(find.text('Notice 2'), findsOneWidget);
  });

  testWidgets('long text at 2x scale wraps without overflowing', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _host(
        (c) => AppSnackBar.error(
          c,
          'This food has an active trial running — end or discard that '
          'trial first.',
        ),
        textScale: 2,
      ),
    );
    await _show(tester);

    expect(find.textContaining('active trial running'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('icon accents are at least 4.5:1 on the bar', () {
    for (final entry in {
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
      'light high contrast': AppTheme.light(highContrast: true),
      'dark high contrast': AppTheme.dark(highContrast: true),
    }.entries) {
      for (final kind in [AppSnackBarKind.success, AppSnackBarKind.error]) {
        testWidgets('${entry.key}: ${kind.name}', (tester) async {
          await tester.pumpWidget(
            _host(
              (c) => AppSnackBar.show(c, 'Message', kind: kind),
              theme: entry.value,
            ),
          );
          await _show(tester);

          final icon = tester.widget<Icon>(
            find.byIcon(
              kind == AppSnackBarKind.success
                  ? Icons.check_circle_outline
                  : Icons.error_outline,
            ),
          );
          final bar = entry.value.snackBarTheme.backgroundColor!;
          expect(_contrast(icon.color!, bar), greaterThanOrEqualTo(4.5));
        });
      }
    }
  });
}
