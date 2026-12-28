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
            const SizedBox(height: 12),
            PressableScale(
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onLogCheckIn,
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(
                    l10n.homeLogCheckInCta,
                    textAlign: TextAlign.center,
                  ),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    textStyle: const TextStyle(fontWeight: FontWeight.w600),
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

class _InProgressIndicator extends StatefulWidget {
  const _InProgressIndicator();

  @override
  State<_InProgressIndicator> createState() => _InProgressIndicatorState();
}

class _InProgressIndicatorState extends State<_InProgressIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final onSurfaceVariant = Theme.of(context).colorScheme.onSurfaceVariant;
    final reducedMotion = MediaQuery.disableAnimationsOf(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        reducedMotion
            ? Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: onSurfaceVariant,
                ),
              )
            : FadeTransition(
                opacity: Tween<double>(begin: 0.25, end: 1).animate(
                  CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
                ),
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: onSurfaceVariant,
                  ),
                ),
              ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            context.l10n.homeTimerInProgress,
            style: textTheme.bodyMedium?.copyWith(color: onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}
