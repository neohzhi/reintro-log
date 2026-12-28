import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/features/home/widgets/trial_progress_header_card.dart';

/// Frame for the tour's sample screens. Built from the app's real widgets with
/// localized sample copy.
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
                          padding: const EdgeInsetsDirectional.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          child: Text(
                            context.l10n.tourSampleBadge,
                            style: Theme.of(context).textTheme.labelSmall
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

class GuidedTrialsPreview extends StatelessWidget {
  const GuidedTrialsPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TrialProgressHeaderCard(
          foodName: l10n.tourSampleFoodName,
          stage: TrialStage.oneTeaspoon,
        ),
        GlassCard(
          margin: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.timer_outlined,
                  size: 22,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.tourNextCheckInIn,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Text(
                  '12:40',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
