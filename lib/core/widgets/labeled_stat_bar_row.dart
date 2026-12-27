import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/core/widgets/animated_stat_bar.dart';

/// A "label, animated bar, trailing value" row, shared by Reaction Timing and
/// Top Reported Observations.
class LabeledStatBarRow extends StatelessWidget {
  final String label;
  final double labelWidth;
  final double fraction;
  final Color barColor;
  final String trailing;
  final double trailingWidth;
  final String semanticsLabel;

  const LabeledStatBarRow({
    super.key,
    required this.label,
    required this.labelWidth,
    required this.fraction,
    required this.barColor,
    required this.trailing,
    required this.trailingWidth,
    required this.semanticsLabel,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: semanticsLabel,
      child: ExcludeSemantics(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: labelWidth,
              child: Text(
                label,
                // No text-scale threshold: Text measures and wraps each label
                // itself ("Headache" may never wrap; "Digestive Discomfort"
                // may).
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: AnimatedStatBar(fraction: fraction, color: barColor),
            ),
            const SizedBox(width: 10),
            // Minimum width for alignment that can grow; a fixed width would
            // truncate at large text scales.
            ConstrainedBox(
              constraints: BoxConstraints(minWidth: trailingWidth),
              child: Text(
                trailing,
                textAlign: TextAlign.right,
                softWrap: false,
                overflow: TextOverflow.visible,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
