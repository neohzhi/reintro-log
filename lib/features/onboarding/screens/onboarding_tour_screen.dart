import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';
import 'package:reintro_log/features/onboarding/widgets/onboarding_previews.dart';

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

const _features = [
  _TourFeature(
    icon: Icons.timer_outlined,
    title: 'Guided Trials',
    body:
        'Reintroduce one food at a time in staged portions, with timers '
        'that prompt your next check-in.',
  ),
  _TourFeature(
    icon: Icons.edit_note_outlined,
    title: 'Wellness Check-Ins',
    body:
        'Log how you feel in seconds: mood, observations, intensity and '
        'timing, all optional.',
  ),
  _TourFeature(
    icon: Icons.insights_outlined,
    title: 'Discover Patterns',
    body:
        'Statistics turn completed trials into outcomes and average '
        'intensity.',
  ),
];

/// Single-screen overview between the consent gate and the starter-kit step,
/// giving the whole picture (trials, check-ins, statistics) before asking the
/// person to add a food.
///
/// [replay] is used from Settings > Replay Intro: consent is not asked again,
/// the agreed state is shown, and Done / Skip / Back simply return to Settings.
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
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return PopScope(
      canPop: replay,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 8, top: 4),
                  child: TextButton(
                    onPressed: () => _finish(context),
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.onSurfaceVariant,
                    ),
                    child: const Text(UiCopy.tourSkipCta),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                  child: EntranceFade(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SemanticHeading(
                          child: Text(
                            'How Reintro Log works',
                            style: textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Center(
                          child: OnboardingPreview(
                            label:
                                'Sample of a trial in progress: the food, its '
                                'stage out of four, and a countdown to the '
                                'next check-in',
                            child: GuidedTrialsPreview(),
                          ),
                        ),
                        const SizedBox(height: 20),
                        GlassCard(
                          margin: EdgeInsets.zero,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                for (final (i, feature)
                                    in _features.indexed) ...[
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
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => _finish(context),
                    child: Text(
                      replay ? UiCopy.tourDoneCta : UiCopy.tourGetStartedCta,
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
          padding: const EdgeInsets.only(top: 2),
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
    final settings = ref.watch(settingsProvider).value;
    final millis = settings?.legalTermsAcceptedAtMillis;
    if (settings == null || !settings.hasAcceptedLegalTerms) {
      return const SizedBox.shrink();
    }
    final when = millis == null
        ? ''
        : ' on ${DisplayFormat.date(DateTime.fromMillisecondsSinceEpoch(millis, isUtc: true).toLocal())}';
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(
              Icons.verified_outlined,
              size: 20,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              'You agreed to the Terms of Service and Privacy Policy$when.',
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
