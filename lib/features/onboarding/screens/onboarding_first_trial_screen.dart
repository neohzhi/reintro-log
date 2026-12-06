import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/ui_copy.dart';
import '../../../core/providers/notification_permission_provider.dart';
import '../../../core/providers/service_providers.dart';
import '../../../core/widgets/empty_state.dart' show illustrationAssetPath;
import '../../../core/widgets/notification_permission_sheet.dart';
import '../../../domain/entities/food.dart';
import '../../food_vault/application/food_vault_provider.dart';
import '../../settings/application/settings_provider.dart';
import '../../trial_workflow/application/trial_workflow_provider.dart';
import '../../trial_workflow/widgets/food_picker_tile.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/semantic_heading.dart';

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
    final foods = foodsAsync.value ?? const <Food>[];
    final categoriesById = {
      for (final c in categoriesAsync.value ?? const []) c.id: c.name,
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
                    onPressed: _finishing ? null : _skip,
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
                child: foods.isEmpty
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
                            onTap: _finishing
                                ? () {}
                                : () => _startFirstTrial(food),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _startFirstTrial(Food food) async {
    if (_startingFoodId != null) return;

    await _maybePrimeNotificationPermission();
    if (!mounted) return;

    setState(() => _startingFoodId = food.id);
    try {
      await ref.read(trialWorkflowProvider.notifier).startTrial(food.id);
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

  // Same soft in-app priming flow as StartTrialScreen, duplicated because this
  // screen doesn't route through it.
  Future<void> _maybePrimeNotificationPermission() async {
    final settings = ref.read(settingsProvider).value;
    if (settings == null || settings.hasRequestedNotificationPermission) {
      return;
    }

    final alreadyEnabled = await ref
        .read(notificationServiceProvider)
        .areNotificationsEnabled();
    if (!mounted) return;
    if (alreadyEnabled) {
      await ref
          .read(settingsProvider.notifier)
          .setHasRequestedNotificationPermission(true);
      return;
    }

    final choice = await showNotificationPermissionPrimer(context);
    if (choice == NotificationPrimerChoice.enable) {
      if (!mounted) return;
      await ref.read(notificationServiceProvider).requestPermission();
      ref.invalidate(notificationPermissionStatusProvider);
    }
    if (!mounted) return;
    await ref
        .read(settingsProvider.notifier)
        .setHasRequestedNotificationPermission(true);
  }

  Future<void> _skip() async {
    if (_finishing) return;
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
