import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/widgets/app_select_field.dart';

import '../../l10n/test_l10n_app.dart';

const _months = [
  AppSelectOption(value: 1, label: 'January'),
  AppSelectOption(value: 2, label: 'February'),
  AppSelectOption(value: 3, label: 'March'),
  AppSelectOption(value: 4, label: 'April'),
  AppSelectOption(value: 5, label: 'May'),
  AppSelectOption(value: 6, label: 'June'),
];

Widget _wrap(
  Widget child, {
  ThemeData? theme,
  double textScale = 1.0,
  bool highContrast = false,
  bool disableAnimations = false,
}) {
  return MaterialApp(
    theme: theme ?? AppTheme.light(highContrast: highContrast),
    localizationsDelegates: kTestLocalizationsDelegates,
    supportedLocales: kSupportedLocales,
    builder: (context, inner) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(textScale),
        highContrast: highContrast,
        disableAnimations: disableAnimations,
      ),
      child: inner!,
    ),
    home: Scaffold(
      body: Padding(padding: const EdgeInsets.all(16), child: child),
    ),
  );
}

void main() {
  testWidgets(
    'exposes button semantics, opens opaque lazy dialog, and selects/cancels',
    (tester) async {
      int? selected = 2;
      final handle = tester.ensureSemantics();
      try {
        await tester.pumpWidget(
          StatefulBuilder(
            builder: (context, setState) => _wrap(
              AppSelectField<int>(
                labelText: 'Birth month',
                hintText: 'Not selected',
                value: selected,
                options: _months,
                onChanged: (v) => setState(() => selected = v),
              ),
            ),
          ),
        );

        expect(
          tester.getSemantics(find.bySemanticsLabel('Birth month')),
          matchesSemantics(
            label: 'Birth month',
            value: 'February',
            isButton: true,
            hasTapAction: true,
            hasEnabledState: true,
            isEnabled: true,
          ),
        );

        await tester.tap(find.byType(AppSelectField<int>));
        await tester.pumpAndSettle();

        final dialog = tester.widget<Dialog>(find.byType(Dialog));
        expect(dialog.backgroundColor, isNotNull);
        expect(dialog.backgroundColor!.a, 1.0);

        final list = tester.widget<SliverList>(find.byType(SliverList));
        expect(list.delegate, isA<SliverChildBuilderDelegate>());
        expect(find.byIcon(Icons.check), findsOneWidget);

        // Cancel preserves current selection.
        await tester.tap(find.text(enL10n.commonCancel));
        await tester.pumpAndSettle();
        expect(selected, 2);

        // Reopen and pick a new option.
        await tester.tap(find.byType(AppSelectField<int>));
        await tester.pumpAndSettle();
        await tester.tap(find.text('May'));
        await tester.pumpAndSettle();
        expect(selected, 5);
        expect(find.text('May'), findsOneWidget);
      } finally {
        handle.dispose();
      }
    },
  );

  for (final brightness in Brightness.values) {
    testWidgets('respects High Contrast border in ${brightness.name} mode', (
      tester,
    ) async {
      final theme = brightness == Brightness.dark
          ? AppTheme.dark(highContrast: true)
          : AppTheme.light(highContrast: true);
      await tester.pumpWidget(
        _wrap(
          AppSelectField<int>(
            labelText: 'Month',
            value: null,
            options: _months,
            onChanged: (_) {},
          ),
          theme: theme,
          highContrast: true,
        ),
      );

      await tester.tap(find.byType(AppSelectField<int>));
      await tester.pumpAndSettle();

      final dialog = tester.widget<Dialog>(find.byType(Dialog));
      final shape = dialog.shape as RoundedRectangleBorder;
      expect(shape.side.width, 1.5);
      expect(shape.side.color, theme.colorScheme.outline);
    });
  }

  testWidgets('respects Reduced Motion by opening without fade transition', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        AppSelectField<int>(
          labelText: 'Month',
          value: null,
          options: _months,
          onChanged: (_) {},
        ),
        disableAnimations: true,
      ),
    );

    await tester.tap(find.byType(AppSelectField<int>));
    await tester.pump();

    expect(find.byType(Dialog), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ModalBarrier),
        matching: find.byType(FadeTransition),
      ),
      findsNothing,
    );
    expect(find.text('January'), findsOneWidget);
  });

  testWidgets('renders cleanly at 3.0x text scale in short landscape', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(640, 320);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _wrap(
        AppSelectField<int>(
          labelText: 'Birth month',
          hintText: 'Not selected',
          value: 1,
          options: _months,
          onChanged: (_) {},
        ),
        textScale: 3.0,
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.byType(AppSelectField<int>));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(Dialog), findsOneWidget);
  });

  testWidgets('unfocuses active TextField before opening dialog', (
    tester,
  ) async {
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(
      _wrap(
        Column(
          children: [
            TextField(focusNode: focusNode),
            const SizedBox(height: 12),
            AppSelectField<int>(
              labelText: 'Birth month',
              value: null,
              options: _months,
              onChanged: (_) {},
            ),
          ],
        ),
      ),
    );

    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(focusNode.hasFocus, isTrue);

    await tester.tap(find.byType(AppSelectField<int>));
    await tester.pumpAndSettle();
    expect(focusNode.hasFocus, isFalse);
    expect(find.byType(Dialog), findsOneWidget);
  });
}
