import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/core/search/text_search.dart';

/// Text with the parts matching [query] highlighted, using the same matching
/// rules as the search itself (ignores case, accents and punctuation, and
/// highlights each typed word wherever it starts a word).
class HighlightedText extends StatelessWidget {
  final String text;
  final String? query;
  final TextStyle? style;

  const HighlightedText({
    super.key,
    required this.text,
    this.query,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    final ranges = searchHighlightRanges(text, query ?? '');
    if (ranges.isEmpty) {
      return Text(text, style: style);
    }

    final primary = Theme.of(context).colorScheme.primary;
    final highlightStyle = (style ?? const TextStyle()).copyWith(
      color: primary,
      fontWeight: FontWeight.w700,
    );

    final spans = <TextSpan>[];
    var cursor = 0;
    for (final range in ranges) {
      if (range.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, range.start)));
      }
      spans.add(
        TextSpan(
          text: text.substring(range.start, range.end),
          style: highlightStyle,
        ),
      );
      cursor = range.end;
    }
    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }

    return Text.rich(TextSpan(style: style, children: spans));
  }
}
