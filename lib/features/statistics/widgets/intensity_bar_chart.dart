import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';

/// Segmented bars of average intensity (1–5) per outcome, e.g. "Needs Review
/// ~3.4, Successful ~1.8", from [IntensityByOutcome].
///
/// Five discrete segments, mirroring [IntensitySelector], make the 1–5 range
/// legible; a continuous bar has no visible ceiling.
class IntensityBarChart extends StatelessWidget {
  final List<IntensityByOutcome> data;

  const IntensityBarChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < data.length; i++) ...[
          if (i > 0) const SizedBox(height: 16),
          _IntensityBarRow(entry: data[i]),
        ],
      ],
    );
  }
}

class _IntensityBarRow extends StatelessWidget {
  final IntensityByOutcome entry;

  const _IntensityBarRow({required this.entry});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final brightness = Theme.of(context).brightness;
    final highContrast = MediaQuery.highContrastOf(context);
    final (label, barColor, valueTextColor) = switch (entry.status) {
      FoodStatus.successful => (
        'Successful',
        colorScheme.primary,
        colorScheme.primary,
      ),
      FoodStatus.needsReview => (
        'Needs Review',
        // Keep AppTheme.warning for bar segments (>=3:1 graphical contrast);
        // use warningText for readable numeric text (>=4.5:1).
        AppTheme.warning,
        AppTheme.warningText(brightness, highContrast: highContrast),
      ),
      FoodStatus.untested => (
        'Untested',
        colorScheme.onSurfaceVariant,
        colorScheme.onSurfaceVariant,
      ),
    };
    final hasData = entry.hasData;
    final sampleNote = hasData
        ? '${entry.sampleSize} rated check-in${entry.sampleSize == 1 ? '' : 's'}'
        : 'No ratings logged yet';
    // Muted color for an unrated outcome, distinct from a genuine low score
    // (one filled segment).
    final mutedColor = colorScheme.onSurfaceVariant.withValues(alpha: 0.5);
    final captionStyle = textTheme.labelSmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return Semantics(
      label: hasData
          ? '$label, average intensity ${entry.average!.toStringAsFixed(1)} of 5, from $sampleNote'
          : '$label, $sampleNote',
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  hasData ? entry.average!.toStringAsFixed(1) : '—',
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: hasData ? valueTextColor : mutedColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                for (var level = 1; level <= 5; level++) ...[
                  if (level > 1) const SizedBox(width: 4),
                  Expanded(
                    child: _IntensitySegment(
                      // Fill of this segment: 1.0 below the average, a partial
                      // fraction where it falls, 0.0 above. E.g. 3.4 gives
                      // segments 1–3 full, 4 at 40%, 5 empty.
                      fraction: hasData
                          ? (entry.average! - (level - 1)).clamp(0.0, 1.0)
                          : 0.0,
                      color: barColor,
                      trackColor: colorScheme.outlineVariant.withValues(
                        alpha: 0.3,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 3),
            Row(
              children: [
                Text('Mild', style: captionStyle),
                const Spacer(),
                Text('Intense', style: captionStyle),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              sampleNote,
              style: textTheme.bodySmall?.copyWith(
                color: hasData
                    ? colorScheme.onSurfaceVariant
                    : colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                fontStyle: hasData ? FontStyle.normal : FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntensitySegment extends StatelessWidget {
  final double fraction;
  final Color color;
  final Color trackColor;

  const _IntensitySegment({
    required this.fraction,
    required this.color,
    required this.trackColor,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: fraction),
        duration: AppMotion.resolve(context, AppMotion.chartReveal),
        curve: AppMotion.entranceCurve,
        builder: (context, value, _) => Stack(
          children: [
            Container(height: 10, color: trackColor),
            FractionallySizedBox(
              widthFactor: value,
              child: Container(height: 10, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
