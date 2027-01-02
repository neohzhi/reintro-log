import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/home/widgets/countdown_ring.dart';

class TrialStageCard extends StatelessWidget {
  final TrialStage stage;
  final Duration remaining;
  final Duration total;
  final bool stageComplete;
  final bool timerStarted;
  final VoidCallback onStartTimer;
  final VoidCallback onAdvance;
  final VoidCallback onLogCheckIn;

  final List<WellnessCheckIn> currentStageCheckIns;
  final List<TrialStage> earlierBadReactionStages;

  const TrialStageCard({
    super.key,
    required this.stage,
    required this.remaining,
    required this.total,
    required this.stageComplete,
    required this.timerStarted,
    required this.onStartTimer,
    required this.onAdvance,
    required this.onLogCheckIn,
    required this.currentStageCheckIns,
    this.earlierBadReactionStages = const [],
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    final hasTimer = total > Duration.zero;
    final inProgress = hasTimer && timerStarted && !stageComplete;
    final readyToAdvance = !hasTimer || (timerStarted && stageComplete);

    final hasBadKeptActive =
        readyToAdvance &&
        currentStageCheckIns.any(
          (c) => c.mood == CheckInMood.bad && !c.endedTrial,
        );
    final hasNotSure =
        readyToAdvance &&
        currentStageCheckIns.any((c) => c.mood == CheckInMood.notSure);
    final needsCaution = hasBadKeptActive || hasNotSure;

    // Felt Bad (kept active) is the warning tier (accessible destructive text);
    // Not Sure alone is softer (tertiary). Shared by the ring, warning box and
    // button so they agree.
    final accentColor = hasBadKeptActive
        ? AppTheme.destructiveText(
            Theme.of(context).brightness,
            highContrast: MediaQuery.highContrastOf(context),
          )
        : colorScheme.tertiary;

    final String buttonLabel;
    final VoidCallback? onPressed;
    final isFinalStage = stage.next == TrialStage.complete;
    if (!hasTimer) {
      buttonLabel = localizedStageButtonLabel(stage, l10n);
      onPressed = onAdvance;
    } else if (!timerStarted) {
      buttonLabel = localizedStageButtonLabel(stage, l10n);
      onPressed = onStartTimer;
    } else if (!stageComplete) {
      buttonLabel = '';
      onPressed = null;
    } else {
      buttonLabel = needsCaution
          ? l10n.homeProceedWithCaution
          : (isFinalStage ? l10n.homeFinishTrial : l10n.homeProceedToNextStage);
      onPressed = onAdvance;
    }

    return GlassCard(
      margin: const EdgeInsetsDirectional.all(16),
      borderRadius: BorderRadius.circular(AppTheme.radiusHero),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(24),
        child: Column(
          children: [
            SemanticHeading(
              child: Text(
                l10n.homeStageTimerHeader,
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            if (hasTimer)
              CountdownRing(
                // Before the timer starts, show the full duration at 0%
                // progress.
                remaining: timerStarted ? remaining : total,
                total: total,
                // Only Felt Bad moves the ring off green; Not Sure alone still
                // reads as an ordinary countdown.
                color: hasBadKeptActive ? accentColor : null,
              ),
            if (inProgress) ...[
              const SizedBox(height: 16),
              const _InProgressIndicator(),
            ],
            if (!inProgress && readyToAdvance && hasBadKeptActive) ...[
              const SizedBox(height: 16),
              _CautionWarning(accentColor: accentColor),
            ],
            if (earlierBadReactionStages.isNotEmpty) ...[
              SizedBox(
                height: (!inProgress && readyToAdvance && hasBadKeptActive)
                    ? 8
                    : 16,
              ),
              _EarlierReactionCaution(stages: earlierBadReactionStages),
            ],
            if (!inProgress) ...[
              const SizedBox(height: 24),
              PressableScale(
                enabled: onPressed != null,
                // Width only: the theme guarantees a 56dp minimum, and a fixed
                // 56 clipped labels that wrap at large text sizes.
                child: SizedBox(
                  width: double.infinity,
                  child: needsCaution
                      ? OutlinedButton(
                          onPressed: onPressed,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: accentColor,
                            side: BorderSide(color: accentColor, width: 1.5),
                            textStyle: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: Text(buttonLabel, textAlign: TextAlign.center),
                        )
                      : FilledButton(
                          onPressed: onPressed,
                          child: Text(buttonLabel, textAlign: TextAlign.center),
                        ),
                ),
              ),
            ],
            SizedBox(height: inProgress ? 24 : 12),
            PressableScale(
              child: SizedBox(
                width: double.infinity,
                child: inProgress
                    ? FilledButton.icon(
                        onPressed: onLogCheckIn,
                        icon: const Icon(Icons.add, size: 18),
                        label: Text(
                          l10n.homeLogCheckInCta,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : OutlinedButton.icon(
                        onPressed: onLogCheckIn,
                        icon: const Icon(Icons.add, size: 18),
                        label: Text(
                          l10n.homeLogCheckInCta,
                          textAlign: TextAlign.center,
                        ),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                          textStyle: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CautionWarning extends StatelessWidget {
  final Color accentColor;

  const _CautionWarning({required this.accentColor});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final backgroundColor = Color.alphaBlend(
      accentColor.withValues(alpha: 0.14),
      colorScheme.surface,
    );
    final textColor = Color.alphaBlend(
      accentColor.withValues(alpha: 0.1),
      colorScheme.onSurface,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusControl),
        border: Border.all(color: accentColor.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded, color: accentColor, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.l10n.homeFeltBadCautionWarning,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: textColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _EarlierReactionCaution extends StatelessWidget {
  final List<TrialStage> stages;

  const _EarlierReactionCaution({required this.stages});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = context.l10n;
    final accentColor = AppTheme.warningText(
      theme.brightness,
      highContrast: MediaQuery.highContrastOf(context),
    );
    final backgroundColor = Color.alphaBlend(
      accentColor.withValues(alpha: 0.08),
      colorScheme.surface,
    );
    final message = stages.length == 1
        ? l10n.homeEarlierReactionSingleStage(stages.single.ordinal)
        : l10n.homeEarlierReactionMultipleStages(
            stages.map((s) => '${s.ordinal}').join(l10n.commonListSeparator),
          );

    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusControl),
        border: Border.all(color: accentColor.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: accentColor, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InProgressIndicator extends StatelessWidget {
  const _InProgressIndicator();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final onSurfaceVariant = Theme.of(context).colorScheme.onSurfaceVariant;

    return Text(
      context.l10n.homeTimerInProgress,
      style: textTheme.bodyMedium?.copyWith(color: onSurfaceVariant),
      textAlign: TextAlign.center,
    );
  }
}
