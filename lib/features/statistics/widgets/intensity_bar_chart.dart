import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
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
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final label = localizedFoodStatus(entry.status, l10n);
    final (barColor, valueTextColor) = switch (entry.status) {
      FoodStatus.successful => (colorScheme.primary, colorScheme.primary),
      FoodStatus.needsReview => (
        AppTheme.warning,
        AppTheme.warningText(brightness, highContrast: highContrast),
      ),
      FoodStatus.untested => (
        colorScheme.onSurfaceVariant,
        colorScheme.onSurfaceVariant,
      ),
    };
    final hasData = entry.hasData;
    final sampleNote = hasData
        ? l10n.statisticsRatedCheckInsCount(entry.sampleSize)
        : l10n.statisticsNoRatingsLogged;
    final formattedAvg = hasData
        ? DisplayFormat.decimal(entry.average!, locale)
        : '—';
    // Muted color for an unrated outcome, distinct from a genuine low score
    // (one filled segment).
    final mutedColor = colorScheme.onSurfaceVariant.withValues(alpha: 0.5);
    final captionStyle = textTheme.labelSmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return Semantics(
      label: hasData
          ? l10n.statisticsIntensityRowSemantics(
              label,
              formattedAvg,
              sampleNote,
            )
          : l10n.statisticsIntensityEmptyRowSemantics(label, sampleNote),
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
                const SizedBox(width: 8),
                Text(
                  formattedAvg,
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
                Text(l10n.intensityLevel1, style: captionStyle),
                const Spacer(),
                Text(l10n.intensityLevel5, style: captionStyle),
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
