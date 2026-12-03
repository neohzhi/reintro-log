import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPicker;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../core/animation/motion.dart';
import '../../../core/constants/ui_copy.dart';
import '../../../core/providers/repository_providers.dart';
import '../../../core/widgets/empty_state.dart' show illustrationAssetPath;
import '../../../core/widgets/glass_card.dart';
import '../../legal/widgets/consent_legal_links_text.dart';
import '../../settings/application/settings_provider.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/semantic_heading.dart';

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
  static const _monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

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
    final now = DateTime.now();
    final years = List<int>.generate(120, (i) => now.year - i);
    final initialYear = _birthYear ?? (now.year - 25);
    final initialMonth = _birthMonth ?? now.month;
    var selectedYear = initialYear;
    var selectedMonth = initialMonth;

    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        final textTheme = Theme.of(sheetContext).textTheme;
        // 40dp at 1x; grows with text size so wheel rows aren't clipped.
        final pickerItemExtent =
            MediaQuery.textScalerOf(sheetContext).scale(24) + 16;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(UiCopy.onboardingAgeGateLabel,
                    style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  'Just the month and year — no need for the exact day.',
                  style: textTheme.labelSmall?.copyWith(
                    color: Theme.of(sheetContext).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  // 4.5 rows tall at any text size; the wheel grows with the
                  // row height.
                  height: pickerItemExtent * 4.5,
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: CupertinoPicker(
                          itemExtent: pickerItemExtent,
                          scrollController: FixedExtentScrollController(
                            initialItem: initialMonth - 1,
                          ),
                          onSelectedItemChanged: (index) =>
                              selectedMonth = index + 1,
                          children: _monthNames
                              .map((name) => Center(
                                    child: Text(
                                      name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ))
                              .toList(),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: CupertinoPicker(
                          itemExtent: pickerItemExtent,
                          scrollController: FixedExtentScrollController(
                            initialItem: now.year - initialYear,
                          ),
                          onSelectedItemChanged: (index) =>
                              selectedYear = years[index],
                          children: years
                              .map((year) => Center(child: Text('$year')))
                              .toList(),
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
                    onPressed: () => Navigator.of(sheetContext).pop(true),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    if (confirmed == true) {
      setState(() {
        _birthYear = selectedYear;
        _birthMonth = selectedMonth;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final canContinue = _agreedToTerms && _isOldEnough && !_continuing;

    // Someone who already finished onboarding, sent back only because
    // `LegalCopy.legalVersion` changed; swaps the "Welcome" framing for an
    // honest explanation.
    final isReconsent =
        ref.watch(storageServiceProvider).hasCompletedOnboarding;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) SystemNavigator.pop();
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: EntranceFade(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Semantics(
                            excludeSemantics: true,
                            child: SvgPicture.asset(
                              illustrationAssetPath(
                                  context, 'onboarding_welcome'),
                              width: 96,
                              height: 96,
                            ),
                          ),
                          const SizedBox(height: 24),
                          if (isReconsent) ...[
                            SemanticHeading(
                              child: Text(
                                UiCopy.onboardingReconsentTitle,
                                style: textTheme.headlineMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              UiCopy.onboardingReconsentTagline,
                              style: textTheme.bodyLarge?.copyWith(
                                  color: colorScheme.onSurfaceVariant),
                              textAlign: TextAlign.center,
                            ),
                          ] else ...[
                            SemanticHeading(
                              child: Text(
                                UiCopy.onboardingTagline,
                                style: textTheme.headlineMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                          const SizedBox(height: 28),
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 10,
                            runSpacing: 10,
                            children: const [
                              _TrustBadge(
                                icon: Icons.lock_outline,
                                label: UiCopy.onboardingTrustPrivate,
                              ),
                              _TrustBadge(
                                icon: Icons.info_outline,
                                label: UiCopy.onboardingTrustNotMedical,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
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
                          borderRadius: BorderRadius.circular(20),
                          onTap: _continuing ? null : _pickBirthYear,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            child: Row(
                              children: [
                                Icon(Icons.cake,
                                    color: colorScheme.onSurfaceVariant),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _birthYear == null
                                        ? UiCopy.onboardingAgeGateLabel
                                        : '${UiCopy.onboardingAgeGateLabel}: '
                                            '${_monthNames[_birthMonth! - 1]} $_birthYear',
                                    style: textTheme.bodyMedium,
                                  ),
                                ),
                                Icon(Icons.chevron_right,
                                    color: colorScheme.onSurfaceVariant),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 4),
                        child: _yearChosen && !_isOldEnough
                            ? Semantics(
                                liveRegion: true,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: Icon(
                                        Icons.error_outline,
                                        size: 18,
                                        color: colorScheme.error,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Flexible(
                                      child: Text(
                                        UiCopy.onboardingAgeGateUnderageBody,
                                        style: textTheme.bodyMedium?.copyWith(
                                          color: colorScheme.error,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Text(
                                UiCopy.onboardingAgeGateHint,
                                style: textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                textAlign: TextAlign.center,
                              ),
                      ),
                      const SizedBox(height: 8),
                      GlassCard(
                        margin: EdgeInsets.zero,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: _continuing
                              ? null
                              : () => setState(
                                  () => _agreedToTerms = !_agreedToTerms),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Semantics(
                                  label:
                                      'Agree to Terms of Service and Privacy Policy',
                                  child: Checkbox(
                                    value: _agreedToTerms,
                                    onChanged: _continuing
                                        ? null
                                        : (value) => setState(() =>
                                            _agreedToTerms = value ?? false),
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
                      ),
                      // Appears only when relevant; a permanent "you must
                      // agree" caption under a clear checkbox is redundant.
                      AnimatedSize(
                        duration: AppMotion.resolve(context, AppMotion.fast),
                        curve: Curves.easeOut,
                        alignment: Alignment.topCenter,
                        child: _agreedToTerms
                            ? const SizedBox(width: double.infinity)
                            : Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  UiCopy.onboardingAgreementHint,
                                  style: textTheme.labelSmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant),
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
                                // A spinner needs a label, or the disabled
                                // button is announced with no name.
                                ? Semantics(
                                    label: 'Getting started',
                                    child: ExcludeSemantics(
                                      child: const SizedBox(
                                        height: 24,
                                        width: 24,
                                        child: CircularProgressIndicator(
                                            strokeWidth: 2),
                                      ),
                                    ),
                                  )
                                : const Text(
                                    'Get Started',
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
    );
  }

  Future<void> _getStarted() async {
    if (!_agreedToTerms || !_isOldEnough) return;
    setState(() => _continuing = true);
    try {
      // Read before accepting: a returning person with stale consent already
      // has hasCompletedOnboarding == true and should go straight back to '/',
      // skipping the tour and starter kit.
      final alreadyOnboarded =
          ref.read(storageServiceProvider).hasCompletedOnboarding;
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
          context, "Couldn't save your consent. Please try again.",
          error: e);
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
