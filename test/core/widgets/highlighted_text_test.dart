import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/widgets/highlighted_text.dart';

Future<List<({String text, bool highlighted})>> _segments(
  WidgetTester tester, {
  required String text,
  String? query,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(
        body: HighlightedText(text: text, query: query),
      ),
    ),
  );

  final richText = tester.widget<RichText>(
    find.descendant(
      of: find.byType(HighlightedText),
      matching: find.byType(RichText),
    ),
  );

  final segments = <({String text, bool highlighted})>[];
  void walk(InlineSpan span) {
    if (span is TextSpan) {
      final t = span.text;
      if (t != null && t.isNotEmpty) {
        segments.add((
          text: t,
          highlighted: span.style?.fontWeight == FontWeight.w700,
        ));
      }
      span.children?.forEach(walk);
    }
  }

  walk(richText.text);
  return segments;
}

void main() {
  testWidgets('no query renders the text unhighlighted', (tester) async {
    final segments = await _segments(tester, text: 'White Rice');
    expect(segments, [(text: 'White Rice', highlighted: false)]);
  });

  testWidgets('highlights each typed word, in any order', (tester) async {
    final segments = await _segments(
      tester,
      text: 'Peanut Butter',
      query: 'butter pea',
    );
    expect(segments, [
      (text: 'Pea', highlighted: true),
      (text: 'nut ', highlighted: false),
      (text: 'Butter', highlighted: true),
    ]);
  });

  testWidgets('ignores accents and punctuation when highlighting', (
    tester,
  ) async {
    final accents = await _segments(
      tester,
      text: 'Jalapeño Poppers',
      query: 'jalapeno',
    );
    expect(accents.first, (text: 'Jalapeño', highlighted: true));

    final spacing = await _segments(tester, text: 'PFI 1', query: 'pfi1');
    expect(spacing, [(text: 'PFI 1', highlighted: true)]);
  });

  testWidgets('a query that does not match leaves the text plain', (
    tester,
  ) async {
    final segments = await _segments(tester, text: 'Dairy', query: 'xyz');
    expect(segments, [(text: 'Dairy', highlighted: false)]);
  });
}
