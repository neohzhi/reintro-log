import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/title_trailing.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';

class TrialProgressHeaderCard extends StatelessWidget {
  final String foodName;
  final TrialStage stage;

  /// Whether all stages are finished. The header stays mounted in the complete
  /// state so "which food, how far along" has one home.
  final bool isComplete;

  static const _stages = [
    TrialStage.halfTeaspoon,
    TrialStage.oneTeaspoon,
    TrialStage.oneAndHalfTeaspoon,
    TrialStage.fiveDayObservation,
  ];

  const TrialProgressHeaderCard({
    super.key,
    required this.foodName,
    required this.stage,
    this.isComplete = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    // [TrialStage.complete] has no stepper dot; once reached, every dot renders
    // as done rather than falling through to "current".
    final currentIndex = isComplete
        ? _stages.length - 1
        : _stages.indexOf(stage).clamp(0, _stages.length - 1);

    final l10n = context.l10n;
    return GlassCard(
      margin: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 8),
      borderRadius: BorderRadius.circular(AppTheme.radiusHero),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TitleTrailing(
              label: Text(
                l10n.homeCurrentFoodTrialLabel,
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              trailing: Container(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  isComplete
                      ? l10n.homeCompleteBadge
                      : l10n.homeStageProgressBadge(
                          currentIndex + 1,
                          _stages.length,
                        ),
                  textAlign: TextAlign.center,
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              foodName,
              style: textTheme.headlineMedium?.copyWith(
                color: glassCardTextColor(context),
              ),
            ),
            const SizedBox(height: 20),
            // The visual below is excluded so each stage dot's number isn't
            // read as a separate stop after this label.
            Semantics(
              label: isComplete
                  ? l10n.homeAllStagesCompleteSemantics(_stages.length)
                  : l10n.homeStageProgressSemantics(
                      currentIndex + 1,
                      _stages.length,
                      localizedStageShortLabel(_stages[currentIndex], l10n),
                    ),
              child: ExcludeSemantics(
                child: Row(
                  children: [
                    for (var i = 0; i < _stages.length; i++) ...[
                      if (i > 0)
                        Expanded(
                          child: _Connector(
                            filled: isComplete || i <= currentIndex,
                          ),
                        ),
                      _StageDot(
                        number: i + 1,
                        state: isComplete
                            ? _DotState.done
                            : i < currentIndex
                            ? _DotState.done
                            : i == currentIndex
                            ? _DotState.current
                            : _DotState.upcoming,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (!isComplete) ...[
              const SizedBox(height: 16),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      localizedStagePrompt(stage, l10n),
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.homeStageReferenceNote,
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

enum _DotState { done, current, upcoming }

class _StageDot extends StatelessWidget {
  final int number;
  final _DotState state;

  const _StageDot({required this.number, required this.state});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final filled = state != _DotState.upcoming;
    final background = filled
        ? colorScheme.primary
        : colorScheme.surfaceContainerHighest;
    final foreground = filled
        ? colorScheme.onPrimary
        : colorScheme.onSurfaceVariant;
    final duration = AppMotion.resolve(context, AppMotion.normal);
    final dotSize = MediaQuery.textScalerOf(context)
        .scale(28)
        .clamp(28.0, 44.0);

    return AnimatedContainer(
      duration: duration,
      curve: Curves.easeOut,
      width: dotSize,
      height: dotSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: background,
        border: state == _DotState.current
            ? Border.all(color: colorScheme.primary, width: 2)
            : null,
      ),
      alignment: Alignment.center,
      // Crossfades number to checkmark. Keyed on `state` only so it doesn't
      // replay on every timer tick.
      child: AnimatedSwitcher(
        duration: duration,
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: animation, child: child),
        ),
        child: state == _DotState.done
            ? Icon(
                Icons.check,
                key: const ValueKey('done'),
                size: 16,
                color: foreground,
              )
            : FittedBox(
                key: ValueKey('num-$number'),
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Text(
                    '$number',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: foreground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

class _Connector extends StatelessWidget {
  final bool filled;

  const _Connector({required this.filled});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: AppMotion.resolve(context, AppMotion.normal),
      curve: Curves.easeOut,
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: filled
          ? colorScheme.primary.withValues(alpha: 0.6)
          : colorScheme.outlineVariant.withValues(alpha: 0.5),
    );
  }
}
