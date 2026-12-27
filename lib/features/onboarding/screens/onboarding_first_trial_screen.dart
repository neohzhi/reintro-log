import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/widgets/empty_state.dart'
    show illustrationAssetPath;
import 'package:reintro_log/core/widgets/notification_permission_sheet.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';
import 'package:reintro_log/features/trial_workflow/widgets/food_picker_tile.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';

/// Last onboarding step, reached from the starter-kit step only when a food was
/// just added. Not a redirect to StartTrialScreen: that screen pops on success
/// and assumes it was pushed, but onboarding uses `go` with no back stack. This
/// screen starts the trial itself, then finishes onboarding.
class OnboardingFirstTrialScreen extends ConsumerStatefulWidget {
  const OnboardingFirstTrialScreen({super.key});

  @override
  ConsumerState<OnboardingFirstTrialScreen> createState() =>
      _OnboardingFirstTrialScreenState();
}

class _OnboardingFirstTrialScreenState
    extends ConsumerState<OnboardingFirstTrialScreen> {
  String? _startingFoodId;
  bool _finishing = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final foodsAsync = ref.watch(allFoodsProvider);
    final categoriesAsync = ref.watch(allFoodCategoriesProvider);
    final categoriesById = <String, String>{
      if (categoriesAsync.value case final categories?)
        for (final c in categories) c.id: c.name,
    };

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 8, top: 4),
                  child: TextButton(
                    onPressed: (_finishing || _startingFoodId != null)
                        ? null
                        : _skip,
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.onSurfaceVariant,
                    ),
                    child: const Text(UiCopy.firstTrialSkipCta),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 16),
                child: Column(
                  children: [
                    Semantics(
                      excludeSemantics: true,
                      child: SvgPicture.asset(
                        illustrationAssetPath(
                          context,
                          'onboarding_start_trial',
                        ),
                        width: 96,
                        height: 96,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SemanticHeading(
                      child: Text(
                        UiCopy.firstTrialTitle,
                        style: textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      UiCopy.firstTrialBody,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: foodsAsync.when(
                  loading: () => const LoadingStateView(),
                  error: (e, st) => ErrorStateView(
                    error: e,
                    onRetry: () => ref.invalidate(allFoodsProvider),
                  ),
                  data: (foods) => foods.isEmpty
                      // Defensive: if the added food vanished before this frame,
                      // don't strand the person on an empty list.
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              'No foods to pick from yet — you can start a '
                              'trial anytime from the Home screen.',
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.only(
                            top: 4,
                            bottom: 8 + MediaQuery.paddingOf(context).bottom,
                          ),
                          itemCount: foods.length,
                          itemBuilder: (context, index) {
                            final food = foods[index];
                            return FoodPickerTile(
                              food: food,
                              categoryName: categoriesById[food.categoryId],
                              isLoading: _startingFoodId == food.id,
                              onTap: (_finishing || _startingFoodId != null)
                                  ? () {}
                                  : () => _startFirstTrial(food),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _startFirstTrial(Food food) async {
    if (_startingFoodId != null || _finishing) return;

    setState(() => _startingFoodId = food.id);
    try {
      await maybePrimeNotificationPermission(context, ref);
      if (!mounted) return;

      // If a previous attempt started this trial but completeOnboarding failed,
      // skip re-creating the active trial and finish setup.
      final activeTrial = await ref.read(activeTrialProvider.future);
      if (activeTrial?.foodId != food.id) {
        await ref.read(trialWorkflowProvider.notifier).startTrial(food.id);
      }
      if (!mounted) return;
      await _finish();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(context, UiCopy.couldntStartTrial, error: e);
      }
    } finally {
      if (mounted) setState(() => _startingFoodId = null);
    }
  }

  Future<void> _skip() async {
    if (_finishing || _startingFoodId != null) return;
    await _finish();
  }

  Future<void> _finish() async {
    setState(() => _finishing = true);
    try {
      await ref.read(settingsProvider.notifier).completeOnboarding();
      if (!mounted) return;
      context.go('/');
    } catch (e) {
      if (!mounted) return;
      AppSnackBar.error(
        context,
        "Couldn't finish setup. Please try again.",
        error: e,
      );
      if (mounted) setState(() => _finishing = false);
    }
  }
}
