import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/time_utils.dart';

class CountdownRing extends StatelessWidget {
  final Duration remaining;
  final Duration total;

  /// Overrides the progress color (default primary). TrialStageCard uses it in
  /// warning states so a green ring doesn't signal "safe" beside a red warning.
  final Color? color;

  const CountdownRing({
    super.key,
    required this.remaining,
    required this.total,
    this.color,
  });

  /// Size and stroke at 1x text scale. The ring grows with the user's text
  /// size (see build) so the countdown number stays at its natural size
  /// instead of being shrunk by a FittedBox inside a fixed-size ring.
  static const double _baseSize = 220;
  static const double _baseStroke = 14;
  static const double _baseTextInset = 32;

  /// Growth is capped: past this the ring would dominate the screen, and the
  /// inner FittedBox takes over for the remainder.
  static const double _maxTextGrowth = 1.8;
  static const double _maxSize = 360;

  @override
  Widget build(BuildContext context) {
    final progress = total.inMilliseconds == 0
        ? 0.0
        : (remaining.inMilliseconds / total.inMilliseconds)
              .clamp(0, 1)
              .toDouble();
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final textScale = MediaQuery.textScalerOf(context).scale(1.0);

    final l10n = context.l10n;
    final formatted = TimeUtils.formatLocalizedCountdown(remaining, l10n);

    // Not a liveRegion: it ticks every second and would be re-announced
    // constantly; the label still updates for on-demand reading.
    //
    // The visual below is excluded so the Text and the indicator's own "NN%"
    // don't add overlapping announcements.
    return Semantics(
      label: l10n.homeTimeRemainingSemantics(formatted),
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final available = constraints.hasBoundedWidth
                ? constraints.maxWidth
                : _maxSize;
            final wanted =
                _baseSize * textScale.clamp(1.0, _maxTextGrowth).toDouble();
            // Never wider than the parent, so it can't overflow narrow cards.
            final size = math.min(math.min(wanted, _maxSize), available);
            final ratio = size / _baseSize;

            return SizedBox(
              width: size,
              height: size,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Transform.flip(
                    flipX: true,
                    child: SizedBox(
                      width: size,
                      height: size,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: progress),
                        duration: reducedMotion
                            ? Duration.zero
                            : const Duration(milliseconds: 400),
                        curve: Curves.easeOut,
                        builder: (context, value, _) =>
                            CircularProgressIndicator(
                              value: value,
                              strokeWidth: _baseStroke * ratio,
                              backgroundColor: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest,
                              valueColor: AlwaysStoppedAnimation(
                                color ?? Theme.of(context).colorScheme.primary,
                              ),
                            ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: _baseTextInset * ratio,
                    ),
                    child: MediaQuery.withClampedTextScaling(
                      minScaleFactor: 0.8,
                      maxScaleFactor: 2.0,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              formatted,
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.homeTimerRemaining,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
