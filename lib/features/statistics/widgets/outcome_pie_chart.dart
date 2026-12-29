import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';

(String, Color) _statusLabelAndColor(BuildContext context, FoodStatus status) {
  final colorScheme = Theme.of(context).colorScheme;
  final label = localizedFoodStatus(status, context.l10n);
  return switch (status) {
    FoodStatus.successful => (label, colorScheme.primary),
    FoodStatus.needsReview => (label, AppTheme.warning),
    FoodStatus.untested => (label, colorScheme.onSurfaceVariant),
  };
}

/// Pie chart of completed-trial outcomes with a labeled-count legend. No center
/// label: the "Total Trials" card above already shows the total. Painted with
/// [CustomPainter] since the app has no chart dependency and a pie is simple
/// geometry.
class OutcomePieChart extends StatelessWidget {
  final List<OutcomeSlice> slices;
  final int total;

  const OutcomePieChart({super.key, required this.slices, required this.total});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final sliceColors = [
      for (final slice in slices)
        _statusLabelAndColor(context, slice.status).$2,
    ];

    // Screen readers get the legend's numbers as one sentence instead of
    // painted geometry.
    final semanticSummary = slices
        .map(
          (s) => l10n.statisticsOutcomeSliceSemantics(
            _statusLabelAndColor(context, s.status).$1,
            DisplayFormat.integer(s.count, locale),
          ),
        )
        .join(l10n.commonListSeparator);

    return Semantics(
      label: l10n.statisticsOutcomeDistributionSemantics(
        total,
        semanticSummary,
      ),
      child: ExcludeSemantics(
        child: SizedBox(
          // Forces the column to the card's full width so the pie and legend
          // center instead of hugging the left edge.
          width: double.infinity,
          child: Column(
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: AppMotion.resolve(context, AppMotion.chartReveal),
                curve: AppMotion.entranceCurve,
                builder: (context, progress, _) => CustomPaint(
                  size: const Size(180, 180),
                  painter: _PieChartPainter(
                    slices: slices,
                    sliceColors: sliceColors,
                    total: total,
                    progress: progress,
                    trackColor: colorScheme.outlineVariant.withValues(
                      alpha: 0.3,
                    ),
                    outlineColor: colorScheme.outline,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  for (final slice in slices)
                    _LegendEntry(
                      label: _statusLabelAndColor(context, slice.status).$1,
                      color: _statusLabelAndColor(context, slice.status).$2,
                      count: slice.count,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LegendEntry extends StatelessWidget {
  final String label;
  final Color color;
  final int count;

  const _LegendEntry({
    required this.label,
    required this.color,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            context.l10n.statisticsLegendEntry(
              label,
              DisplayFormat.integer(count, Localizations.localeOf(context)),
            ),
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _PieChartPainter extends CustomPainter {
  final List<OutcomeSlice> slices;
  final List<Color> sliceColors;
  final int total;
  final double progress;
  final Color trackColor;
  final Color outlineColor;

  static const _startAngle = -math.pi / 2; // 12 o'clock
  // Thin outline, as on the Reaction Timing donut, so slices stay defined
  // against the card whatever their fill.
  static const _outlineWidth = 1.5;

  _PieChartPainter({
    required this.slices,
    required this.sliceColors,
    required this.total,
    required this.progress,
    required this.trackColor,
    required this.outlineColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final outlinePaint = Paint()
      ..color = outlineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = _outlineWidth;

    if (total == 0) {
      // No trials: a filled neutral circle reads as "nothing logged" rather
      // than a missing chart.
      final emptyPaint = Paint()
        ..color = trackColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, radius, emptyPaint);
      canvas.drawCircle(center, radius, outlinePaint);
      return;
    }

    var angle = _startAngle;
    const gap = 0.0;
    const halfGap = gap / 2;

    // Painted in reverse legend order: the first wedge starts at 12 o'clock and
    // sweeps clockwise, so this puts the small "Needs Review" wedge in the
    // upper right, matching the legend's left-to-right order.
    for (var i = slices.length - 1; i >= 0; i--) {
      final slice = slices[i];
      final sweep = (slice.count / total) * 2 * math.pi * progress;
      final paint = Paint()
        ..color = sliceColors[i]
        ..style = PaintingStyle.fill;
      final drawSweep = math.max(0.0, sweep - gap);
      if (drawSweep > 0) {
        // A full-circle sweep (a single outcome, e.g. a first trial) is common:
        // Path.arcTo can't draw a true 360° arc (start and end coincide, so
        // Skia draws nothing and the pie renders blank). drawCircle avoids
        // that.
        if (drawSweep >= 2 * math.pi - 1e-6) {
          canvas.drawCircle(center, radius, paint);
        } else {
          final path = Path()
            ..moveTo(center.dx, center.dy)
            ..arcTo(rect, angle + halfGap, drawSweep, false)
            ..close();
          canvas.drawPath(path, paint);
        }
      }
      angle += sweep;
    }

    canvas.drawCircle(center, radius, outlinePaint);
  }

  @override
  bool shouldRepaint(covariant _PieChartPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.slices != slices ||
      oldDelegate.total != total ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.outlineColor != outlineColor ||
      !listEquals(oldDelegate.sliceColors, sliceColors);
}
