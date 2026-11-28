import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/constants/observation_tags.dart';
import '../../../core/constants/ui_copy.dart';
import '../../../core/utils/display_format_utils.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/labeled_stat_bar_row.dart';
import '../../../core/widgets/selectable_pill.dart';
import '../../../core/widgets/status_pill.dart';
import '../../../domain/entities/food.dart';
import '../../../domain/entities/trial_stage.dart';
import '../../../domain/entities/wellness_checkin.dart';
import '../../home/widgets/trial_progress_header_card.dart';
import '../../wellness_checkin/widgets/mood_option_button.dart';
import '../../wellness_checkin/widgets/mood_presentation.dart';

/// Frame for the tour's sample screens. They are built from the app's real
/// widgets with made-up data (never the person's own), so they follow the
/// theme and can't go stale like screenshots. Non-interactive and hidden from
/// assistive tech; [label] is the one description they get.
class OnboardingPreview extends StatelessWidget {
  const OnboardingPreview({
    super.key,
    required this.label,
    required this.child,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      label: label,
      image: true,
      child: ExcludeSemantics(
        child: ExcludeFocus(
          child: IgnorePointer(
            // Decoration, so it stays compact when the OS text size is large;
            // the slide's own title and body still scale fully.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.3,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SizedBox(width: double.infinity, child: child),
                    PositionedDirectional(
                      top: 6,
                      end: 28,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: colorScheme.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          child: Text(
                            UiCopy.tourSampleBadge,
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: colorScheme.onPrimary,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.8,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const _cardMargin = EdgeInsets.fromLTRB(16, 16, 16, 8);

void _noop(Object? _) {}

/// Guided Trials: the stage stepper and the next-check-in timer.
class GuidedTrialsPreview extends StatelessWidget {
  const GuidedTrialsPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const TrialProgressHeaderCard(
          foodName: 'Oats',
          stage: TrialStage.oneTeaspoon,
        ),
        GlassCard(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.timer_outlined,
                    size: 22, color: colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Next check-in in',
                    style: textTheme.bodyMedium
                        ?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ),
                Text(
                  '12:40',
                  style: textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Wellness Check-Ins: the mood row and a few observation tags.
class WellnessCheckInsPreview extends StatelessWidget {
  const WellnessCheckInsPreview({super.key});

  static const _mood = CheckInMood.notSure;
  static const _selectedTag = 'Low Energy';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tags = ObservationTags.primaryFor(_mood).take(3);

    return GlassCard(
      margin: _cardMargin,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                for (final (i, option) in CheckInMood.values.indexed) ...[
                  if (i > 0) const SizedBox(width: 12),
                  Expanded(
                    child: MoodOptionButton(
                      icon: option.icon,
                      label: DisplayFormat.moodLabel(option),
                      selected: option == _mood,
                      selectedColor: AppTheme.moodColor(colorScheme, option),
                      onTap: () {},
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 14),
            Text(
              'OBSERVATIONS',
              style: textTheme.labelMedium
                  ?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final tag in tags)
                  SelectablePill(
                    label: tag,
                    selected: tag == _selectedTag,
                    onSelected: _noop,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    visualDensity: VisualDensity.comfortable,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Discover Patterns: outcome counts and the most-logged observations.
class DiscoverPatternsPreview extends StatelessWidget {
  const DiscoverPatternsPreview({super.key});

  static const _observations = <(String, int)>[
    ('Low Energy', 4),
    ('Brain Fog', 2),
    ('Mood Change', 1),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final maxCount = _observations.first.$2;

    Widget outcome(FoodStatus status, int count) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            StatusPill(status: status),
            const SizedBox(width: 8),
            Text(
              '$count',
              style:
                  textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        );

    return GlassCard(
      margin: _cardMargin,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: 16,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                outcome(FoodStatus.successful, 5),
                outcome(FoodStatus.needsReview, 2),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'TOP OBSERVATIONS',
              style: textTheme.labelMedium
                  ?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 10),
            for (final (i, (tag, count)) in _observations.indexed) ...[
              if (i > 0) const SizedBox(height: 12),
              LabeledStatBarRow(
                label: tag,
                labelWidth: 120,
                fraction: count / maxCount,
                barColor: AppTheme.warning,
                trailing: '$count',
                trailingWidth: 20,
                semanticsLabel: '$tag, logged $count times',
              ),
            ],
          ],
        ),
      ),
    );
  }
}
