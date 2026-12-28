import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/features/onboarding/widgets/onboarding_previews.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';

class _TourFeature {
  final IconData icon;
  final String title;
  final String body;

  const _TourFeature({
    required this.icon,
    required this.title,
    required this.body,
  });
}

/// Single-screen overview between the consent gate and the starter-kit step.
class OnboardingTourScreen extends StatelessWidget {
  const OnboardingTourScreen({super.key, this.replay = false});

  final bool replay;

  void _finish(BuildContext context) {
    if (!replay) {
      context.go('/onboarding/starter-kit');
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final features = [
      _TourFeature(
        icon: Icons.timer_outlined,
        title: l10n.tourFeatureGuidedTrialsTitle,
        body: l10n.tourFeatureGuidedTrialsBody,
      ),
      _TourFeature(
        icon: Icons.edit_note_outlined,
        title: l10n.tourFeatureCheckInsTitle,
        body: l10n.tourFeatureCheckInsBody,
      ),
      _TourFeature(
        icon: Icons.insights_outlined,
        title: l10n.tourFeaturePatternsTitle,
        body: l10n.tourFeaturePatternsBody,
      ),
    ];

    return PopScope(
      canPop: replay,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8, top: 4),
                  child: TextButton(
                    onPressed: () => _finish(context),
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.onSurfaceVariant,
                    ),
                    child: Text(l10n.commonSkip),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 20, 16),
                  child: EntranceFade(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SemanticHeading(
                          child: Text(
                            l10n.tourTitle,
                            style: textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: OnboardingPreview(
                            label: l10n.tourPreviewSemantics,
                            child: const GuidedTrialsPreview(),
                          ),
                        ),
                        const SizedBox(height: 20),
                        GlassCard(
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsetsDirectional.all(16),
                            child: Column(
                              children: [
                                for (final (i, feature)
                                    in features.indexed) ...[
                                  if (i > 0) const SizedBox(height: 14),
                                  _FeatureRow(feature: feature),
                                ],
                              ],
                            ),
                          ),
                        ),
                        if (replay) const _ReplayConsentNote(),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(24, 8, 24, 24),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => _finish(context),
                    child: Text(
                      replay ? l10n.commonDone : l10n.onboardingGetStartedCta,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final _TourFeature feature;

  const _FeatureRow({required this.feature});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(top: 2),
          child: Icon(feature.icon, size: 22, color: colorScheme.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                feature.title,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                feature.body,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Replay only: shows what was agreed instead of asking again.
class _ReplayConsentNote extends ConsumerWidget {
  const _ReplayConsentNote();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final settings = ref.watch(settingsProvider).value;
    final millis = settings?.legalTermsAcceptedAtMillis;
    if (settings == null || !settings.hasAcceptedLegalTerms) {
      return const SizedBox.shrink();
    }
    final text = millis == null
        ? l10n.tourReplayConsentNote
        : l10n.tourReplayConsentNoteDated(
            DisplayFormat.date(
              DateTime.fromMillisecondsSinceEpoch(
                millis,
                isUtc: true,
              ).toLocal(),
              locale,
            ),
          );
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 2),
            child: Icon(
              Icons.verified_outlined,
              size: 20,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
