import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/utils/debounced_search.dart';
import 'package:reintro_log/core/widgets/button_spinner.dart';
import 'package:reintro_log/core/widgets/dialog_dismiss_feedback.dart';
import 'package:reintro_log/core/widgets/dismiss_keyboard_on_tap.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  group('ButtonSpinner', () {
    testWidgets('is named for screen readers', (tester) async {
      final semantics = tester.ensureSemantics();
      try {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            home: const Scaffold(body: ButtonSpinner(semanticLabel: 'Saving')),
          ),
        );

        expect(find.bySemanticsLabel('Saving'), findsOneWidget);
      } finally {
        semantics.dispose();
      }
    });

    for (final entry in {
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
    }.entries) {
      testWidgets('stays visible on a disabled button (${entry.key})', (
        tester,
      ) async {
        final theme = entry.value;
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: const Scaffold(body: ButtonSpinner(semanticLabel: 'Saving')),
          ),
        );

        final spinner = tester.widget<CircularProgressIndicator>(
          find.byType(CircularProgressIndicator),
        );
        final disabledFill = theme.filledButtonTheme.style!.backgroundColor!
            .resolve({WidgetState.disabled})!;
        final behind = Color.alphaBlend(
          disabledFill,
          theme.colorScheme.surface,
        );

        // A disabled filled button is pale grey, so onPrimary would vanish.
        expect(spinner.color, theme.colorScheme.primary);
        expect(_contrast(spinner.color!, behind), greaterThanOrEqualTo(3));
      });
    }
  });

  group('DismissKeyboardOnTap', () {
    testWidgets('tapping empty space unfocuses the field', (tester) async {
      final focus = FocusNode();
      addTearDown(focus.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DismissKeyboardOnTap(
              behavior: HitTestBehavior.opaque,
              child: Column(
                children: [
                  TextField(focusNode: focus),
                  const Expanded(child: SizedBox.expand()),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.byType(TextField));
      await tester.pump();
      expect(focus.hasFocus, isTrue);

      await tester.tapAt(const Offset(200, 400));
      await tester.pump();
      expect(focus.hasFocus, isFalse);
    });

    testWidgets('does not add anything to the semantics tree', (tester) async {
      final semantics = tester.ensureSemantics();
      try {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(body: DismissKeyboardOnTap(child: Text('Hello'))),
          ),
        );

        expect(
          tester.getSemantics(find.text('Hello')),
          matchesSemantics(label: 'Hello'),
        );
      } finally {
        semantics.dispose();
      }
    });
  });

  group('Shake', () {
    Future<double> shakeOffset(
      WidgetTester tester, {
      required bool disableAnimations,
    }) async {
      final controller = ShakeController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(disableAnimations: disableAnimations),
            child: Scaffold(
              body: Shake(
                controller: controller,
                child: const SizedBox(key: Key('box'), width: 50, height: 50),
              ),
            ),
          ),
        ),
      );
      final rest = tester.getTopLeft(find.byKey(const Key('box'))).dx;

      controller.shake();
      await tester.pump(); // start ticker at t = 0
      await tester.pump(const Duration(milliseconds: 60));
      final moved = tester.getTopLeft(find.byKey(const Key('box'))).dx;
      await tester.pumpAndSettle();
      return moved - rest;
    }

    testWidgets('moves normally', (tester) async {
      expect(await shakeOffset(tester, disableAnimations: false), isNot(0));
    });

    testWidgets('does not move under Reduced Motion', (tester) async {
      expect(await shakeOffset(tester, disableAnimations: true), 0);
    });
  });

  group('DebouncedSearch', () {
    Future<void> pumpHost(WidgetTester tester) => tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: _SearchHost())),
    );

    testWidgets('raw text is immediate, the filter text is debounced', (
      tester,
    ) async {
      await pumpHost(tester);

      await tester.enterText(find.byType(TextField), '  rice ');
      await tester.pump();
      expect(find.text('raw:  rice '), findsOneWidget);
      expect(find.text('query:[]'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('query:[rice]'), findsOneWidget);
    });

    testWidgets('only the last keystroke in a burst is applied', (
      tester,
    ) async {
      await pumpHost(tester);

      await tester.enterText(find.byType(TextField), 'r');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(find.byType(TextField), 'ri');
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('query:[]'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 250));
      expect(find.text('query:[ri]'), findsOneWidget);
    });

    testWidgets('clearing resets both texts and the field', (tester) async {
      await pumpHost(tester);
      await tester.enterText(find.byType(TextField), 'rice');
      await tester.pump(const Duration(milliseconds: 300));

      await tester.tap(find.text('clear'));
      await tester.pump();

      expect(find.text('raw:'), findsOneWidget);
      expect(find.text('query:[]'), findsOneWidget);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty,
      );
    });

    testWidgets('leaving mid-debounce does not touch a disposed state', (
      tester,
    ) async {
      await pumpHost(tester);
      await tester.enterText(find.byType(TextField), 'rice');

      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pump(const Duration(seconds: 1));

      expect(tester.takeException(), isNull);
    });
  });
}

class _SearchHost extends StatefulWidget {
  const _SearchHost();

  @override
  State<_SearchHost> createState() => _SearchHostState();
}

class _SearchHostState extends State<_SearchHost>
    with DebouncedSearch<_SearchHost> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: searchController,
          focusNode: searchFocusNode,
          onChanged: onSearchChanged,
        ),
        Text('raw:$rawQuery'),
        Text('query:[$searchQuery]'),
        TextButton(onPressed: clearSearch, child: const Text('clear')),
      ],
    );
  }
}
