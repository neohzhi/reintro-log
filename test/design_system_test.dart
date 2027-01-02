import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoPageTransitionsBuilder;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/status_pill.dart';
import 'package:reintro_log/domain/entities/food.dart';

import 'l10n/test_l10n_app.dart';

void main() {
  group('Design System & Theme Tests', () {
    test('Light and dark themes configure expected typography and colors', () {
      final lightTheme = AppTheme.light();
      final darkTheme = AppTheme.dark();

      expect(lightTheme.useMaterial3, isTrue);
      expect(darkTheme.useMaterial3, isTrue);
      expect(lightTheme.colorScheme.brightness, Brightness.light);
      expect(darkTheme.colorScheme.brightness, Brightness.dark);
      expect(lightTheme.colorScheme.error, AppTheme.destructive);
      expect(lightTheme.scaffoldBackgroundColor, Colors.transparent);
      expect(darkTheme.scaffoldBackgroundColor, Colors.transparent);
      expect(lightTheme.canvasColor, lightTheme.colorScheme.surface);
      expect(darkTheme.canvasColor, darkTheme.colorScheme.surface);
      expect(lightTheme.textTheme.titleLarge?.fontWeight, FontWeight.w700);
      expect(darkTheme.textTheme.titleLarge?.fontWeight, FontWeight.w700);
      expect(
        lightTheme.pageTransitionsTheme.builders[TargetPlatform.android],
        isA<PredictiveBackPageTransitionsBuilder>(),
      );
      expect(
        lightTheme.pageTransitionsTheme.builders[TargetPlatform.iOS],
        isA<CupertinoPageTransitionsBuilder>(),
      );
    });

    testWidgets('StatusPill renders with correct label and semantics', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      try {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: kTestLocalizationsDelegates,
            supportedLocales: kSupportedLocales,
            home: const Scaffold(
              body: Column(
                children: [
                  StatusPill(status: FoodStatus.successful),
                  StatusPill(status: FoodStatus.needsReview),
                  StatusPill(status: FoodStatus.untested),
                ],
              ),
            ),
          ),
        );

        expect(find.bySemanticsLabel('Status: Successful'), findsOneWidget);
        expect(find.bySemanticsLabel('Status: Needs Review'), findsOneWidget);
        expect(find.bySemanticsLabel('Status: Untested'), findsOneWidget);
      } finally {
        handle.dispose();
      }
    });

    testWidgets(
      'GlassCard applies theme surface, border, radius, and text color',
      (tester) async {
        final theme = AppTheme.light();
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: const Scaffold(body: GlassCard(child: Text('Card Content'))),
          ),
        );

        final box = tester.widget<DecoratedBox>(
          find.descendant(
            of: find.byType(GlassCard),
            matching: find.byType(DecoratedBox),
          ),
        );
        final decoration = box.decoration as BoxDecoration;
        expect(decoration.color, theme.cardTheme.color);
        expect(
          decoration.borderRadius,
          BorderRadius.circular(AppTheme.radiusCard),
        );
        expect(decoration.border, isNotNull);

        final text = tester.widget<Text>(find.text('Card Content'));
        final context = tester.element(find.text('Card Content'));
        expect(
          DefaultTextStyle.of(context).style.color,
          theme.colorScheme.onSurface,
        );
        expect(text.data, 'Card Content');
      },
    );

    testWidgets('GlassCard respects custom margin and borderRadius', (
      tester,
    ) async {
      const customMargin = EdgeInsets.all(24);
      final customRadius = BorderRadius.circular(8);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark(),
          home: Scaffold(
            body: GlassCard(
              margin: customMargin,
              borderRadius: customRadius,
              child: const Text('Custom'),
            ),
          ),
        ),
      );

      final padding = tester.widget<Padding>(
        find
            .descendant(
              of: find.byType(GlassCard),
              matching: find.byType(Padding),
            )
            .first,
      );
      expect(padding.padding, customMargin);

      final box = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byType(GlassCard),
          matching: find.byType(DecoratedBox),
        ),
      );
      expect((box.decoration as BoxDecoration).borderRadius, customRadius);
    });
  });
}
