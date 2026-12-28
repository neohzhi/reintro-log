import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';

class DayProgressTimeline extends StatelessWidget {
  final Duration remaining;
  final Duration total;

  /// Optional precomputed integer elapsed day count (0..5) so callers watching
  /// a 1-second timer can `.select(...)` only the discrete day change.
  final int? elapsedDaysOverride;

  const DayProgressTimeline({
    super.key,
    required this.remaining,
    required this.total,
    this.elapsedDaysOverride,
  });

  static int elapsedDaysFor({
    required Duration remaining,
    required Duration total,
  }) {
    final elapsedFraction = total.inMilliseconds == 0
        ? 1.0
        : (1 - (remaining.inMilliseconds / total.inMilliseconds).clamp(0, 1))
              .toDouble();
    return (elapsedFraction * 5).floor().clamp(0, 5);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final elapsedDays =
        elapsedDaysOverride ??
        elapsedDaysFor(remaining: remaining, total: total);
    // 1-based current day, capped at 5 so a finished window reads "Day 5 of 5".
    final currentDay = (elapsedDays + 1).clamp(1, 5);
    final remainingDays = (5 - elapsedDays).clamp(0, 5);
    final windowFinished = elapsedDays >= 5;

    final l10n = context.l10n;
    return GlassCard(
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 4,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  windowFinished
                      ? l10n.dayProgressCompleteTitle
                      : l10n.dayProgressTitle(currentDay, 5),
                  style: textTheme.labelLarge,
                ),
                Text(
                  windowFinished
                      ? l10n.dayProgressAllObserved
                      : l10n.dayProgressRemaining(remainingDays),
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Semantics(
              label: windowFinished
                  ? l10n.dayProgressCompleteSemantics
                  : l10n.dayProgressSemantics(currentDay, 5),
              child: Row(
                children: List.generate(5, (i) {
                  final dayNumber = i + 1;
                  final completed = dayNumber <= elapsedDays;
                  final isToday = !windowFinished && dayNumber == currentDay;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(end: i == 4 ? 0 : 8),
                      child: _DayDot(completed: completed, isToday: isToday),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DayDot extends StatelessWidget {
  final bool completed;
  final bool isToday;

  const _DayDot({required this.completed, required this.isToday});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final duration = AppMotion.resolve(context, AppMotion.normal);

    final decoration = completed
        ? BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(8),
          )
        : BoxDecoration(
            color: isToday
                ? colorScheme.primary.withValues(alpha: 0.16)
                : colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
            border: isToday
                ? Border.all(color: colorScheme.primary, width: 1.5)
                : null,
          );

    // The fill animates, then the checkmark scales in so it never shows over an
    // empty dot.
    return AnimatedContainer(
      duration: duration,
      curve: Curves.easeOut,
      height: 28,
      decoration: decoration,
      alignment: Alignment.center,
      child: AnimatedScale(
        scale: completed ? 1.0 : 0.0,
        duration: duration,
        curve: completed ? Curves.easeOutBack : Curves.easeIn,
        child: Icon(Icons.check, size: 16, color: colorScheme.onPrimary),
      ),
    );
  }
}
