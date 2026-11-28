import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/highlighted_text.dart';
import 'package:reintro_log/core/widgets/status_pill.dart';
import 'package:reintro_log/domain/entities/food.dart';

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
    });

    testWidgets('StatusPill renders with correct label and semantics',
        (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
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

      expect(
        find.bySemanticsLabel('Status: Successful'),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel('Status: Needs Review'),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel('Status: Untested'),
        findsOneWidget,
      );
      handle.dispose();
    });

    testWidgets('HighlightedText highlights query substring', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const Scaffold(
            body: HighlightedText(
              text: 'White Rice',
              query: 'Rice',
            ),
          ),
        ),
      );

      final textFinder = find.byType(HighlightedText);
      expect(textFinder, findsOneWidget);

      final richTextFinder = find.descendant(
        of: textFinder,
        matching: find.byType(RichText),
      );
      expect(richTextFinder, findsOneWidget);

      final richText = tester.widget<RichText>(richTextFinder);
      final textSpan = richText.text as TextSpan;
      // In Text.rich, children is either direct or wrapped in parent style TextSpan
      final effectiveChildren = textSpan.children?.length == 1 &&
              textSpan.children!.first is TextSpan &&
              (textSpan.children!.first as TextSpan).children != null
          ? (textSpan.children!.first as TextSpan).children!
          : textSpan.children!;

      expect(effectiveChildren.length, 2);
      expect((effectiveChildren[0] as TextSpan).text, 'White ');
      expect((effectiveChildren[1] as TextSpan).text, 'Rice');
    });

    testWidgets('GlassCard renders child with legibility defaults',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: const Scaffold(
            body: GlassCard(
              child: Text('Card Content'),
            ),
          ),
        ),
      );

      expect(find.text('Card Content'), findsOneWidget);
    });
  });
}
