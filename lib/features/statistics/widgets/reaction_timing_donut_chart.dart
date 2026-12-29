import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';

/// Donut showing when after eating "Needs Review" reactions were logged.
///
/// Buckets stay chronological, but donut slices have no inherent order, so each
/// is a shade of the warning amber: lightest earliest, full [AppTheme.warning]
/// latest. The legend keeps the same order.
class ReactionTimingDonutChart extends StatelessWidget {
  final List<ReactionTimingBucket> data;

  const ReactionTimingDonutChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    if (data.isEmpty) {
      return Text(
        l10n.statisticsReactionTimingEmpty,
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
      );
    }

    final colorScheme = Theme.of(context).colorScheme;
    final shades = _chronologicalShades(data.length);

    final semanticSummary = [
      for (var i = 0; i < data.length; i++)
        l10n.statisticsReactionTimingEntrySemantics(
          localizedTimeAfterEatingChip(data[i].bucket, l10n),
          (data[i].fraction * 100).round(),
        ),
    ].join(l10n.commonListSeparator);

    return Semantics(
      label: l10n.statisticsReactionTimingSemantics(semanticSummary),
      child: ExcludeSemantics(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: AppMotion.resolve(context, AppMotion.chartReveal),
                curve: AppMotion.entranceCurve,
                builder: (context, progress, _) => CustomPaint(
                  size: const Size(180, 180),
                  painter: _DonutChartPainter(
                    data: data,
                    colors: shades,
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
                  for (var i = 0; i < data.length; i++)
                    _LegendEntry(
                      label: localizedTimeAfterEatingChip(data[i].bucket, l10n),
                      color: shades[i],
                      percentText: DisplayFormat.percent(
                        (data[i].fraction * 100).round(),
                        locale,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// One shade per bucket in chronological order: lightest earliest, ending at
  /// exactly [AppTheme.warning].
  ///
  /// The lightest stop is capped: this hue's contrast collapses against a white
  /// card (0.86 lightness is about 1.2:1, 0.45 about 2.4:1, versus the 3:1
  /// floor for graphics), and [AppTheme.warning] itself is only about 3.3:1.
  /// 0.70 is a compromise, not a compliant value; [_DonutChartPainter]'s darker
  /// ring outline compensates.
  static List<Color> _chronologicalShades(int count) {
    if (count <= 1) return [AppTheme.warning];
    final hsl = HSLColor.fromColor(AppTheme.warning);
    const earliestLightness = 0.70;
    return List.generate(count, (i) {
      final t = i / (count - 1); // 0 (earliest) -> 1 (latest)
      final lightness =
          earliestLightness + (hsl.lightness - earliestLightness) * t;
      return hsl.withLightness(lightness.clamp(0.0, 1.0)).toColor();
    });
  }
}

class _LegendEntry extends StatelessWidget {
  final String label;
  final Color color;
  final String percentText;

  const _LegendEntry({
    required this.label,
    required this.color,
    required this.percentText,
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
            context.l10n.statisticsLegendEntry(label, percentText),
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  final List<ReactionTimingBucket> data;
  final List<Color> colors;
  final double progress;
  final Color trackColor;
  final Color outlineColor;

  static const _startAngle = -math.pi / 2; // 12 o'clock
  static const _strokeWidth = 28.0;
  // Thin edge on the outer and inner rim: the lightest slice can't reach 3:1
  // contrast on fill alone, so the outline keeps it defined.
  static const _outlineWidth = 1.5;

  _DonutChartPainter({
    required this.data,
    required this.colors,
    required this.progress,
    required this.trackColor,
    required this.outlineColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - _strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = _strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (data.isEmpty) return;

    var angle = _startAngle;
    for (var i = 0; i < data.length; i++) {
      final sweep = data[i].fraction * 2 * math.pi * progress;
      if (sweep <= 0) continue;
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = _strokeWidth
        ..strokeCap = StrokeCap.butt;
      // Full-circle guard, as in the pie painter. drawArc doesn't actually
      // degenerate at 2π, but a single bucket at 100% is the ordinary case that
      // broke the pie, so it's kept explicit.
      if (sweep >= 2 * math.pi - 1e-6) {
        canvas.drawCircle(center, radius, paint);
      } else {
        canvas.drawArc(rect, angle, sweep, false, paint);
      }
      angle += sweep;
    }

    final outlinePaint = Paint()
      ..color = outlineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = _outlineWidth;
    canvas.drawCircle(center, radius + _strokeWidth / 2, outlinePaint);
    canvas.drawCircle(center, radius - _strokeWidth / 2, outlinePaint);
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.data != data ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.outlineColor != outlineColor ||
      !listEquals(oldDelegate.colors, colors);
}
