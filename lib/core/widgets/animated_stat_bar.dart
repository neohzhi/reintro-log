import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/core/animation/motion.dart';

/// A horizontal bar that animates its fill from 0 to [fraction] once, shared by
/// the Statistics bar charts (see [AppMotion.chartReveal]).
class AnimatedStatBar extends StatelessWidget {
  final double fraction;
  final Color color;
  final double minHeight;
  final Color? trackColor;

  const AnimatedStatBar({
    super.key,
    required this.fraction,
    required this.color,
    this.minHeight = 10,
    this.trackColor,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedTrackColor =
        trackColor ??
        Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.3);

    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: fraction),
        duration: AppMotion.resolve(context, AppMotion.chartReveal),
        curve: AppMotion.entranceCurve,
        builder: (context, value, _) => LinearProgressIndicator(
          value: value,
          minHeight: minHeight,
          backgroundColor: resolvedTrackColor,
          valueColor: AlwaysStoppedAnimation(color),
        ),
      ),
    );
  }
}
