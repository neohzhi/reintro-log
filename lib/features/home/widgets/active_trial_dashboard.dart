import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/home/application/timer_provider.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/current_stage_checkins_sheet.dart';
import 'package:reintro_log/features/home/widgets/day_progress_timeline.dart';
import 'package:reintro_log/features/home/widgets/trial_complete_card.dart';
import 'package:reintro_log/features/home/widgets/trial_stage_card.dart';
import 'package:reintro_log/features/home/widgets/trial_progress_header_card.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';

const double kDashboardBottomSpacing = 16;

class ActiveTrialDashboard extends StatelessWidget {
  final ActiveTrial trial;
  final String foodName;
  final bool isBusy;
  final VoidCallback onStartTimer;
  final VoidCallback onAdvanceStage;
  final VoidCallback onMarkSuccessful;
  final VoidCallback onNeedsReview;
  final VoidCallback onLogCheckIn;

  const ActiveTrialDashboard({
    super.key,
    required this.trial,
    required this.foodName,
    this.isBusy = false,
    required this.onStartTimer,
    required this.onAdvanceStage,
    required this.onMarkSuccessful,
    required this.onNeedsReview,
    required this.onLogCheckIn,
  });

  @override
  Widget build(BuildContext context) {
    // The countdown is watched only in the two small Consumers below, so the
    // rest doesn't rebuild every tick.
    final isComplete = trial.stage == TrialStage.complete;
    final activeChildKey = isComplete
        ? const ValueKey('complete')
        : ValueKey('stage-${trial.stage}');

    return ListView(
      padding: EdgeInsets.only(
        bottom:
            32 + kDashboardBottomSpacing + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        // One header for both in-progress and complete states; sections below
        // enter with an increasing stagger.
        EntranceFade(
          delay: AppMotion.staggerFor(0),
          child: TrialProgressHeaderCard(
            foodName: foodName,
            stage: trial.stage,
            isComplete: isComplete,
          ),
        ),
        // The primary-action card changes shape when a stage finishes; animate
        // the swap to avoid a hard cut.
        EntranceFade(
          delay: AppMotion.staggerFor(1),
          child: AnimatedSwitcher(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 220),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) => IgnorePointer(
              // Prevent taps on the outgoing stage card during fade-out from
              // double-advancing the newly entered stage.
              ignoring: child.key != activeChildKey,
              child: FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween(begin: 0.98, end: 1.0).animate(animation),
                  child: child,
                ),
              ),
            ),
            child: isComplete
                ? TrialCompleteCard(
                    key: activeChildKey,
                    isBusy: isBusy,
                    onMarkSuccessful: onMarkSuccessful,
                    onNeedsReview: onNeedsReview,
                  )
                : Consumer(
                    key: activeChildKey,
                    builder: (context, ref, _) => TrialStageCard(
                      stage: trial.stage,
                      remaining: ref.watch(trialCountdownProvider),
                      total: trial.stageDuration,
                      stageComplete: trial.stageComplete,
                      timerStarted: trial.timerStarted,
                      onStartTimer: onStartTimer,
                      onAdvance: onAdvanceStage,
                      onLogCheckIn: onLogCheckIn,
                      currentStageCheckIns: trial.currentStageCheckIns,
                    ),
                  ),
          ),
        ),
        if (trial.fiveDayWindowStartedAt != null)
          EntranceFade(
            delay: AppMotion.staggerFor(2),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Consumer(
                builder: (context, ref, _) {
                  final observing =
                      trial.stage == TrialStage.fiveDayObservation;
                  final elapsedDays = observing
                      ? ref.watch(
                          trialCountdownProvider.select(
                            (rem) => DayProgressTimeline.elapsedDaysFor(
                              remaining: rem,
                              total: trial.stageDuration,
                            ),
                          ),
                        )
                      : 5;
                  return DayProgressTimeline(
                    remaining: Duration.zero,
                    total: observing
                        ? trial.stageDuration
                        : const Duration(days: 5),
                    elapsedDaysOverride: elapsedDays,
                  );
                },
              ),
            ),
          ),
        if (!isComplete)
          EntranceFade(
            delay: AppMotion.staggerFor(3),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: _StageCheckInsSection(
                checkIns: trial.currentStageCheckIns,
                onTap: () => CurrentStageCheckInsSheet.show(
                  context,
                  foodId: trial.foodId,
                  foodName: foodName,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _StageCheckInsSection extends StatelessWidget {
  final List<WellnessCheckIn> checkIns;
  final VoidCallback onTap;

  const _StageCheckInsSection({required this.checkIns, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return GlassCard(
      child: MergeSemantics(
        child: InkWell(
          onTap: checkIns.isEmpty ? null : onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusControl),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Stage check-ins',
                        style: textTheme.labelLarge,
                      ),
                    ),
                    Text(
                      '${checkIns.length} logged',
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    if (checkIns.isNotEmpty) ...[
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right, size: 20),
                    ],
                  ],
                ),
                if (checkIns.isEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    'No check-ins for this stage yet.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: 10),
                  Text(_summary(checkIns.first), style: textTheme.bodyLarge),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _summary(WellnessCheckIn checkIn) {
    final moodLabel = DisplayFormat.moodLabel(
      checkIn.mood,
      endedTrial: checkIn.endedTrial,
    );
    final ts = checkIn.timestamp.toLocal();
    final now = DateTime.now();
    final isToday =
        ts.year == now.year && ts.month == now.month && ts.day == now.day;
    final when = isToday
        ? _formatTime(ts)
        : '${DisplayFormat.date(ts)}, ${_formatTime(ts)}';
    return '$moodLabel — $when';
  }
}

String _formatTime(DateTime d) {
  final hour12 = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final period = d.hour >= 12 ? 'PM' : 'AM';
  final minute = d.minute.toString().padLeft(2, '0');
  return '$hour12:$minute $period';
}
