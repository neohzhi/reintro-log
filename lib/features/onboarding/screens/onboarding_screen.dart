import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPicker;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/button_spinner.dart';
import 'package:reintro_log/core/widgets/empty_state.dart'
    show illustrationAssetPath;
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/features/legal/widgets/consent_legal_links_text.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  bool _agreedToTerms = false;
  bool _continuing = false;
  int? _birthYear;
  int? _birthMonth; // 1-12

  static const _minimumAge = 16;
  static const double _pagePadding = 24;

  bool get _yearChosen => _birthYear != null && _birthMonth != null;

  /// Age from birth month and year (no day collected). Only the pass/fail
  /// outcome is saved (AppSettings.hasConfirmedAge).
  ///
  /// Deliberately conservative: with no day of birth, a birthday could fall
  /// anywhere in the birth month, so the birthday only counts once that month
  /// has fully passed. Someone turning 16 this month passes next month, never
  /// up to a month early.
  int get _approxAge {
    if (_birthYear == null || _birthMonth == null) return 0;
    final now = DateTime.now();
    var age = now.year - _birthYear!;
    if (now.month <= _birthMonth!) age -= 1;
    return age;
  }

  bool get _isOldEnough => _yearChosen && _approxAge >= _minimumAge;

  Future<void> _pickBirthYear() async {
    final picked = await showModalBottomSheet<(int, int)>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppTheme.radiusHero),
        ),
      ),
      builder: (_) => _BirthSheet(
        initialMonth: _birthMonth ?? 0,
        initialYear: _birthYear ?? 0,
      ),
    );
    if (picked != null && mounted) {
      setState(() {
        _birthMonth = picked.$1;
        _birthYear = picked.$2;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final canContinue = _agreedToTerms && _isOldEnough && !_continuing;

    // Someone who already finished onboarding, sent back only because
    // `LegalCopy.legalVersion` changed; swaps the "Welcome" framing for an
    // honest explanation.
    final isReconsent = ref
        .watch(storageServiceProvider)
        .hasCompletedOnboarding;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) SystemNavigator.pop();
      },
      child: Scaffold(
        body: SafeArea(
          // Scrolls so Get Started stays reachable at large text.
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsetsDirectional.all(_pagePadding),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight.isFinite
                      ? math.max(0.0, constraints.maxHeight - _pagePadding * 2)
                      : 0.0,
                ),
                child: Column(
                  // The empty first child plus spaceBetween centres the intro in
                  // the free space, and collapses to no gap once the page
                  // scrolls (no intrinsic sizing needed).
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox.shrink(),
                    EntranceFade(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Semantics(
                            excludeSemantics: true,
                            child: SvgPicture.asset(
                              illustrationAssetPath(
                                context,
                                'onboarding_welcome',
                              ),
                              width: 96,
                              height: 96,
                            ),
                          ),
                          const SizedBox(height: 24),
                          if (isReconsent) ...[
                            SemanticHeading(
                              child: Text(
                                l10n.onboardingReconsentTitle,
                                style: textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.onboardingReconsentTagline,
                              style: textTheme.bodyLarge?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ] else ...[
                            SemanticHeading(
                              child: Text(
                                l10n.onboardingTagline,
                                style: textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                          const SizedBox(height: 28),
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              _TrustBadge(
                                icon: Icons.lock_outline,
                                label: l10n.onboardingTrustPrivate,
                              ),
                              _TrustBadge(
                                icon: Icons.info_outline,
                                label: l10n.onboardingTrustNotMedical,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    EntranceFade(
                      delay: AppMotion.staggerFor(2),
                      beginOffset: const Offset(0, 0.03),
                      child: Column(
                        children: [
                          GlassCard(
                            margin: EdgeInsets.zero,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(
                                AppTheme.radiusHero,
                              ),
                              onTap: _continuing ? null : _pickBirthYear,
                              child: Padding(
                                padding: const EdgeInsetsDirectional.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.cake,
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        _birthYear == null
                                            ? l10n.onboardingAgeGateLabel
                                            : l10n.onboardingAgeGateValue(
                                                l10n.onboardingAgeGateLabel,
                                                DisplayFormat.monthName(
                                                  _birthMonth!,
                                                  locale,
                                                ),
                                                _birthYear!,
                                              ),
                                        style: textTheme.bodyMedium,
                                      ),
                                    ),
                                    Icon(
                                      Icons.chevron_right,
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              top: 8,
                              bottom: 4,
                            ),
                            child: _yearChosen && !_isOldEnough
                                ? Semantics(
                                    liveRegion: true,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsetsDirectional.only(
                                                top: 2,
                                              ),
                                          child: Icon(
                                            Icons.error_outline,
                                            size: 18,
                                            color: colorScheme.error,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Flexible(
                                          child: Text(
                                            l10n.onboardingAgeGateUnderageBody,
                                            style: textTheme.bodyMedium
                                                ?.copyWith(
                                                  color: colorScheme.error,
                                                ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : Text(
                                    l10n.onboardingAgeGateHint,
                                    style: textTheme.labelSmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                          ),
                          const SizedBox(height: 8),
                          GlassCard(
                            margin: EdgeInsets.zero,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Semantics(
                                    label:
                                        l10n.onboardingAgreeCheckboxSemantics,
                                    child: Checkbox(
                                      value: _agreedToTerms,
                                      onChanged: _continuing
                                          ? null
                                          : (value) => setState(
                                              () => _agreedToTerms =
                                                  value ?? false,
                                            ),
                                    ),
                                  ),
                                  Expanded(
                                    child: ConsentLegalLinksText(
                                      style: textTheme.bodyMedium,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          AnimatedSize(
                            duration: AppMotion.resolve(
                              context,
                              AppMotion.fast,
                            ),
                            curve: Curves.easeOut,
                            alignment: AlignmentDirectional.topCenter,
                            child: _agreedToTerms
                                ? const SizedBox(width: double.infinity)
                                : Padding(
                                    padding: const EdgeInsetsDirectional.only(
                                      top: 8,
                                    ),
                                    child: Text(
                                      l10n.onboardingAgreementHint,
                                      style: textTheme.labelSmall?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                          ),
                          const SizedBox(height: 16),
                          PressableScale(
                            enabled: canContinue,
                            child: SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: canContinue ? _getStarted : null,
                                child: _continuing
                                    ? ButtonSpinner(
                                        semanticLabel: l10n
                                            .onboardingGettingStartedSemantics,
                                        size: 24,
                                      )
                                    : Text(
                                        l10n.onboardingGetStartedCta,
                                        textAlign: TextAlign.center,
                                      ),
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
          ),
        ),
      ),
    );
  }

  Future<void> _getStarted() async {
    if (!_agreedToTerms || !_isOldEnough) return;
    setState(() => _continuing = true);
    try {
      // Read before accepting: a returning person with stale consent already
      // has hasCompletedOnboarding == true and should go straight back to '/',
      // skipping the tour and starter kit.
      final alreadyOnboarded = ref
          .read(storageServiceProvider)
          .hasCompletedOnboarding;
      // One write: consent plus the age pass/fail (never the birthdate).
      await ref.read(settingsProvider.notifier).recordConsent();
      if (!mounted) return;
      if (alreadyOnboarded) {
        context.go('/');
      } else {
        // Not complete yet: the tour and starter-kit steps follow, and the
        // starter kit finishes the flow.
        context.go('/onboarding/tour');
      }
    } catch (e) {
      if (!mounted) return;
      AppSnackBar.error(
        context,
        context.l10n.onboardingConsentSaveError,
        error: e,
      );
    } finally {
      if (mounted) setState(() => _continuing = false);
    }
  }
}

/// Compact trust-signal chip (icon + a few words) with the key facts (private
/// by default, not medical advice); full legal detail stays behind the
/// Terms/Privacy links.
class _TrustBadge extends StatelessWidget {
  final IconData icon;
  final String label;

  const _TrustBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // Same primary-tinted pill background as elsewhere (SelectablePill,
    // ChipTheme); flat grey looked unstyled beside the green UI.
    final background = Color.alphaBlend(
      colorScheme.primary.withValues(alpha: 0.06),
      colorScheme.surface.withValues(alpha: 0.6),
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colorScheme.primary),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Month and year wheels. Row 0 of each is a blank "—": the age check starts
/// unanswered, and Done stays disabled until both wheels have a real value.
/// Owns its controllers so they outlive the sheet's exit animation.
class _BirthSheet extends StatefulWidget {
  const _BirthSheet({required this.initialMonth, required this.initialYear});

  /// 1-12, or 0 when not chosen yet.
  final int initialMonth;

  /// A calendar year, or 0 when not chosen yet.
  final int initialYear;

  @override
  State<_BirthSheet> createState() => _BirthSheetState();
}

class _BirthSheetState extends State<_BirthSheet> {
  late final int _thisYear;
  late final List<int> _years;
  late int _month; // 0 = not chosen
  late int _year; // 0 = not chosen
  late final FixedExtentScrollController _monthController;
  late final FixedExtentScrollController _yearController;

  @override
  void initState() {
    super.initState();
    _thisYear = DateTime.now().year;
    _years = List<int>.generate(120, (i) => _thisYear - i);
    _month = widget.initialMonth;
    _year = widget.initialYear;
    _monthController = FixedExtentScrollController(initialItem: _month);
    _yearController = FixedExtentScrollController(
      initialItem: _year == 0 ? 0 : _thisYear - _year + 1,
    );
  }

  @override
  void dispose() {
    _monthController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  Widget _blank(BuildContext context) => Center(
    child: Semantics(
      label: context.l10n.commonNotSelected,
      excludeSemantics: true,
      child: const Text('\u2014'),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final textTheme = Theme.of(context).textTheme;
    final screenHeight = MediaQuery.sizeOf(context).height;
    // 40dp at 1x; grows with text size so wheel rows aren't clipped, while
    // clamped to 40% of viewport height so landscape / 2.6x never overflows.
    final pickerItemExtent = MediaQuery.textScalerOf(context).scale(24) + 16;
    final wheelHeight = math.min(pickerItemExtent * 4.5, screenHeight * 0.4);
    final answered = _month != 0 && _year != 0;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: screenHeight * 0.85),
        child: SingleChildScrollView(
          padding: const EdgeInsetsDirectional.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.onboardingAgeGateLabel, style: textTheme.titleMedium),
              const SizedBox(height: 12),
              SizedBox(
                height: wheelHeight,
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Semantics(
                        label: l10n.onboardingBirthMonthSemantics,
                        child: CupertinoPicker(
                          itemExtent: pickerItemExtent,
                          scrollController: _monthController,
                          onSelectedItemChanged: (index) =>
                              setState(() => _month = index),
                          children: [
                            _blank(context),
                            for (var m = 1; m <= 12; m++)
                              Center(
                                child: Text(
                                  DisplayFormat.monthName(m, locale),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Semantics(
                        label: l10n.onboardingBirthYearSemantics,
                        child: CupertinoPicker(
                          itemExtent: pickerItemExtent,
                          scrollController: _yearController,
                          onSelectedItemChanged: (index) => setState(
                            () => _year = index == 0 ? 0 : _years[index - 1],
                          ),
                          children: [
                            _blank(context),
                            ..._years.map(
                              (year) => Center(child: Text('$year')),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(64, 48),
                  ),
                  // Disabled until both wheels show a real value.
                  onPressed: answered
                      ? () => Navigator.of(context).pop((_month, _year))
                      : null,
                  child: Text(l10n.commonDone),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
