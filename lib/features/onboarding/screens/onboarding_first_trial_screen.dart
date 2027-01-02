import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/empty_state.dart'
    show illustrationAssetPath;
import 'package:reintro_log/core/widgets/notification_permission_sheet.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';
import 'package:reintro_log/features/trial_workflow/widgets/food_picker_tile.dart';

/// Last onboarding step, reached from the starter-kit step when a food was added.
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
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final foodsAsync = ref.watch(allFoodsProvider);
    final categoriesAsync = ref.watch(allFoodCategoriesProvider);
    final categoriesById = <String, String>{
      if (categoriesAsync.value case final categories?)
        for (final c in categories) c.id: c.name,
    };

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 8, 0),
              child: Row(
                children: [
                  if (Navigator.of(context).canPop())
                    BackButton(
                      onPressed: (_finishing || _startingFoodId != null)
                          ? null
                          : () => Navigator.of(context).maybePop(),
                    ),
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: (_finishing || _startingFoodId != null)
                            ? null
                            : _skip,
                        style: TextButton.styleFrom(
                          foregroundColor: colorScheme.onSurfaceVariant,
                        ),
                        child: Text(
                          l10n.firstTrialSkipCta,
                          textAlign: TextAlign.end,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 16),
              child: Column(
                children: [
                  Semantics(
                    excludeSemantics: true,
                    child: SvgPicture.asset(
                      illustrationAssetPath(context, 'onboarding_start_trial'),
                      width: 96,
                      height: 96,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SemanticHeading(
                    child: Text(
                      l10n.firstTrialTitle,
                      style: textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.firstTrialBody,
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
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsetsDirectional.all(24),
                          child: Text(
                            l10n.firstTrialEmptyFallback,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: EdgeInsetsDirectional.only(
                          top: 4,
                          bottom: 8 + MediaQuery.paddingOf(context).bottom,
                        ),
                        itemCount: foods.length,
                        separatorBuilder: (context, _) => Divider(
                          height: 1,
                          thickness: 1,
                          indent: 16,
                          endIndent: 16,
                          color: colorScheme.outlineVariant.withValues(
                            alpha: 0.4,
                          ),
                        ),
                        itemBuilder: (context, index) {
                          final food = foods[index];
                          return FoodPickerTile(
                            food: food,
                            categoryName: categoriesById[food.categoryId],
                            isLoading: _startingFoodId == food.id,
                            onTap: (_finishing || _startingFoodId != null)
                                ? null
                                : () => _startFirstTrial(food),
                          );
                        },
                      ),
              ),
            ),
          ],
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

      final activeTrial = await ref.read(activeTrialProvider.future);
      if (activeTrial?.foodId != food.id) {
        await ref.read(trialWorkflowProvider.notifier).startTrial(food.id);
      }
      if (!mounted) return;
      await _finish();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(context, context.l10n.couldntStartTrial, error: e);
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
      AppSnackBar.error(context, context.l10n.starterKitFinishError, error: e);
      if (mounted) setState(() => _finishing = false);
    }
  }
}
