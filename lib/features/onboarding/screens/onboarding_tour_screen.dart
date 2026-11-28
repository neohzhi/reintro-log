import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/animation/motion.dart';
import '../../../core/constants/ui_copy.dart';
import '../../../core/utils/display_format_utils.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/semantic_heading.dart';
import '../../settings/application/settings_provider.dart';
import '../widgets/onboarding_previews.dart';

class _TourSlide {
  final Widget preview;
  final String previewLabel;
  final String title;
  final String body;

  const _TourSlide({
    required this.preview,
    required this.previewLabel,
    required this.title,
    required this.body,
  });
}

const _slides = [
  _TourSlide(
    preview: GuidedTrialsPreview(),
    previewLabel: 'Sample of a trial in progress: the food, its stage '
        'out of four, and a countdown to the next check-in',
    title: 'Guided Trials',
    body: 'Reintroduce one food at a time in staged portions, with timers '
        'that prompt your next check-in.',
  ),
  _TourSlide(
    preview: WellnessCheckInsPreview(),
    previewLabel: 'Sample check-in: a mood choice and a few observation tags',
    title: 'Wellness Check-Ins',
    body: 'Log how you feel in seconds: mood, observations, intensity and '
        'timing, all optional.',
  ),
  _TourSlide(
    preview: DiscoverPatternsPreview(),
    previewLabel: 'Sample statistics: trial outcome counts and a bar chart '
        'of the most logged observations',
    title: 'Discover Patterns',
    body: 'Statistics turn completed trials into outcomes and intensity '
        'trends.',
  ),
];

/// Swipeable tour between the consent gate and the starter-kit step, giving the
/// whole picture (trials, check-ins, statistics) before asking the
/// person to add a food.
///
/// [replay] is used from Settings > Replay Intro: consent is not asked again,
/// the last slide shows what was agreed, and Done / Skip / Back simply return
/// to Settings.
class OnboardingTourScreen extends StatefulWidget {
  const OnboardingTourScreen({super.key, this.replay = false});

  final bool replay;

  @override
  State<OnboardingTourScreen> createState() => _OnboardingTourScreenState();
}

class _OnboardingTourScreenState extends State<OnboardingTourScreen> {
  final _controller = PageController();
  int _page = 0;

  bool get _isLastSlide => _page == _slides.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish() {
    if (!widget.replay) {
      context.go('/onboarding/starter-kit');
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }

  /// Back on the first slide leaves a replay but never exits the first-run
  /// flow; on later slides it goes to the previous slide.
  void _onBack() {
    if (_page > 0) {
      _controller.previousPage(
        duration: AppMotion.resolve(context, AppMotion.normal),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _next() {
    if (_isLastSlide) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: AppMotion.normal,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return PopScope(
      canPop: widget.replay && _page == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onBack();
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 8, top: 4),
                  child: TextButton(
                    onPressed: _finish,
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.onSurfaceVariant,
                    ),
                    child: const Text(UiCopy.tourSkipCta),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _slides.length,
                  onPageChanged: (i) => setState(() => _page = i),
                  itemBuilder: (context, index) => _TourSlideView(
                    slide: _slides[index],
                    showConsentNote:
                        widget.replay && index == _slides.length - 1,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Column(
                  children: [
                    // liveRegion so screen readers announce "Step 2 of 4" as it
                    // changes.
                    Semantics(
                      liveRegion: true,
                      label: 'Step ${_page + 1} of ${_slides.length}',
                      child: ExcludeSemantics(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (var i = 0; i < _slides.length; i++)
                              AnimatedContainer(
                                duration:
                                    AppMotion.resolve(context, AppMotion.fast),
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                width: i == _page ? 22 : 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: i == _page
                                      ? colorScheme.primary
                                      : colorScheme.outlineVariant,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _next,
                        child: Text(
                          !_isLastSlide
                              ? UiCopy.tourNextCta
                              : (widget.replay
                                  ? UiCopy.tourDoneCta
                                  : UiCopy.tourGetStartedCta),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TourSlideView extends StatelessWidget {
  final _TourSlide slide;
  final bool showConsentNote;

  const _TourSlideView({required this.slide, this.showConsentNote = false});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: ConstrainedBox(
          // Ensures at least viewport height so the Center can balance content
          // vertically, while still scrolling if a slide needs more.
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: EntranceFade(
              // Keyed by title so each swipe replays its entrance.
              key: ValueKey(slide.title),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  OnboardingPreview(
                    label: slide.previewLabel,
                    child: slide.preview,
                  ),
                  const SizedBox(height: 28),
                  GlassCard(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          SemanticHeading(
                            child: Text(
                              slide.title,
                              style: textTheme.headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w700),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            slide.body,
                            style: textTheme.bodyMedium
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (showConsentNote) const _ReplayConsentNote(),
                ],
              ),
            ),
          ),
        ),
      ),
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
            child: Icon(Icons.verified_outlined,
                size: 20, color: colorScheme.primary),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              'You agreed to the Terms of Service and Privacy Policy$when.',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium
                  ?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}
