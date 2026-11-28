import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/ui_copy.dart';
import '../../../core/widgets/empty_state.dart' show illustrationAssetPath;
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/selectable_pill.dart';
import '../../food_vault/application/food_vault_provider.dart';
import '../../food_vault/widgets/add_food_dialog.dart';
import '../../settings/application/settings_provider.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/semantic_heading.dart';

class _FoodSuggestion {
  final String categoryName;
  final String foodName;
  const _FoodSuggestion(this.categoryName, this.foodName);
}

const _foodSuggestions = [
  _FoodSuggestion('Dairy', 'Milk'),
  _FoodSuggestion('Dairy', 'Cheese'),
  _FoodSuggestion('Gluten', 'Pasta'),
  _FoodSuggestion('Eggs', 'Eggs'),
  _FoodSuggestion('Nuts', 'Peanuts'),
  _FoodSuggestion('Nuts', 'Almonds'),
  _FoodSuggestion('Soy', 'Tofu'),
  _FoodSuggestion('Nightshades', 'Tomatoes'),
  _FoodSuggestion('Legumes', 'Chickpeas'),
];

/// Optional second step of the first-launch flow, after the consent gate: a
/// nudge to add a food or two so the app isn't empty on first open. Always
/// skippable.
class OnboardingStarterKitScreen extends ConsumerStatefulWidget {
  const OnboardingStarterKitScreen({super.key});

  @override
  ConsumerState<OnboardingStarterKitScreen> createState() =>
      _OnboardingStarterKitScreenState();
}

class _OnboardingStarterKitScreenState
    extends ConsumerState<OnboardingStarterKitScreen> {
  /// Suggestions added this session, keyed "categoryName::foodName", so a chip
  /// flips instantly without waiting for [allFoodsProvider] to refetch.
  final Set<String> _addedKeys = {};
  final Set<String> _pendingKeys = {};

  /// Foods added via "Add Your Own" rather than a suggestion chip, so the
  /// running total counts them. Names matching a suggestion are excluded (see
  /// [_addOwn]) to avoid double-counting.
  final Set<String> _customAddedNames = {};

  bool _finishing = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final existingFoodsAsync = ref.watch(allFoodsProvider);
    final liveFoodNames = (existingFoodsAsync.value ?? const [])
        .map((f) => f.name.trim().toLowerCase())
        .toSet();

    final suggestionAddedCount = _foodSuggestions
        .where((s) =>
            _addedKeys.contains(_keyFor(s)) ||
            liveFoodNames.contains(s.foodName.trim().toLowerCase()))
        .length;
    final addedCount = suggestionAddedCount + _customAddedNames.length;
    final totalSuggestions = _foodSuggestions.length;

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // Skip sits up here, small and quiet: an escape hatch, not a
              // competitor to Continue.
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 8, top: 4),
                  child: TextButton(
                    onPressed: _finishing ? null : _finish,
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.onSurfaceVariant,
                    ),
                    child: const Text(UiCopy.starterKitSkipCta),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                  children: [
                    Semantics(
                      excludeSemantics: true,
                      child: SvgPicture.asset(
                        illustrationAssetPath(context, 'starter_kit'),
                        width: 96,
                        height: 96,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SemanticHeading(
                      child: Text(
                        UiCopy.starterKitTitle,
                        style: textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      UiCopy.starterKitBody,
                      style: textTheme.bodyMedium
                          ?.copyWith(color: colorScheme.onSurfaceVariant),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    GlassCard(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    UiCopy.starterKitSectionLabel,
                                    style: textTheme.labelLarge?.copyWith(
                                      color: glassCardTextColor(context),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Text(
                                  UiCopy.starterKitProgressLabel(
                                    suggestionAddedCount,
                                    totalSuggestions,
                                  ),
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            _SuggestionProgressBar(
                              added: suggestionAddedCount,
                              total: totalSuggestions,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              UiCopy.starterKitSectionHint,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: _foodSuggestions.map((suggestion) {
                                final key = _keyFor(suggestion);
                                final normalizedName =
                                    suggestion.foodName.trim().toLowerCase();
                                final added = _addedKeys.contains(key) ||
                                    liveFoodNames.contains(normalizedName);
                                final pending = _pendingKeys.contains(key);

                                // An added chip is final; it can't be removed
                                // from here.
                                final chip = SelectablePill(
                                  label: suggestion.foodName,
                                  selected: added,
                                  exclusive: true,
                                  onSelected: (pending || added)
                                      ? null
                                      : (_) => _addSuggestion(suggestion),
                                );
                                if (!pending) return chip;
                                return Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Opacity(opacity: 0.4, child: chip),
                                    const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: _finishing ? null : _addOwn,
                                icon: const Icon(Icons.add, size: 18),
                                label: const Text(UiCopy.starterKitAddOwnCta),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: addedCount > 0
                          ? Padding(
                              key: const ValueKey('count'),
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.check_circle,
                                      size: 18, color: colorScheme.primary),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Text(
                                      UiCopy.starterKitCountLabel(addedCount),
                                      style: textTheme.bodyMedium?.copyWith(
                                          color: colorScheme.primary),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox(
                              key: ValueKey('no-count'), height: 0),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _finishing ? null : _finish,
                        child: _finishing
                            // A spinner needs a label, or the disabled button
                            // is announced with no name.
                            ? Semantics(
                                label: 'Finishing setup',
                                child: ExcludeSemantics(
                                  child: const SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                ),
                              )
                            : Text(
                                UiCopy.starterKitContinueCta(addedCount),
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

  String _keyFor(_FoodSuggestion s) =>
      '${s.categoryName.trim().toLowerCase()}::${s.foodName.trim().toLowerCase()}';

  Future<void> _addSuggestion(_FoodSuggestion suggestion) async {
    final key = _keyFor(suggestion);
    setState(() => _pendingKeys.add(key));
    try {
      final notifier = ref.read(foodVaultProvider.notifier);

      // Reuse a category with the same name (case-insensitive), as JSON import
      // does, instead of creating a duplicate.
      final categories = await ref.read(allFoodCategoriesProvider.future);
      final normalizedCategoryName =
          suggestion.categoryName.trim().toLowerCase();
      final existingCategory = categories
          .where((c) => c.name.trim().toLowerCase() == normalizedCategoryName)
          .toList();
      final categoryId = existingCategory.isNotEmpty
          ? existingCategory.first.id
          : (await notifier.addCategory(suggestion.categoryName)).id;

      // Same check for the food: skip if it's already in the vault.
      final foods = await ref.read(allFoodsProvider.future);
      final normalizedFoodName = suggestion.foodName.trim().toLowerCase();
      final existingFood = foods
          .where((f) => f.name.trim().toLowerCase() == normalizedFoodName)
          .toList();

      if (existingFood.isEmpty) {
        await notifier.addFood(
          name: suggestion.foodName,
          categoryId: categoryId,
        );
      }

      if (mounted) setState(() => _addedKeys.add(key));
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(context,
            'Couldn\'t add "${suggestion.foodName}". Please try again.',
            error: e);
      }
    } finally {
      if (mounted) setState(() => _pendingKeys.remove(key));
    }
  }

  Future<void> _addOwn() async {
    // Snapshot before the dialog opens to tell whether it created a food; the
    // dialog pops with no return value.
    final beforeNames = (ref.read(allFoodsProvider).value ?? const [])
        .map((f) => f.name.trim().toLowerCase())
        .toSet();

    await showDialog<void>(
      context: context,
      builder: (context) => const AddFoodDialog(),
    );
    if (!mounted) return;

    // addFood invalidates [allFoodsProvider], so re-reading `.future` sees the
    // saved food, not a stale list.
    final afterFoods = await ref.read(allFoodsProvider.future);
    final suggestionNames =
        _foodSuggestions.map((s) => s.foodName.trim().toLowerCase()).toSet();
    final newNames = afterFoods
        .map((f) => f.name.trim().toLowerCase())
        .where((name) =>
            !beforeNames.contains(name) && !suggestionNames.contains(name))
        .toSet();

    if (newNames.isNotEmpty && mounted) {
      setState(() => _customAddedNames.addAll(newNames));
    }
  }

  Future<void> _finish() async {
    setState(() => _finishing = true);
    try {
      // Recomputed because _finish runs outside the widget tree and can't reuse
      // build()'s locals.
      final liveFoodNames = (ref.read(allFoodsProvider).value ?? const [])
          .map((f) => f.name.trim().toLowerCase())
          .toSet();
      final suggestionAddedCount = _foodSuggestions
          .where((s) =>
              _addedKeys.contains(_keyFor(s)) ||
              liveFoodNames.contains(s.foodName.trim().toLowerCase()))
          .length;
      final addedCount = suggestionAddedCount + _customAddedNames.length;

      // Foods were saved as added; this only decides where to go: home if none
      // were added, otherwise one more step offering a first trial.
      if (addedCount > 0) {
        if (!mounted) return;
        context.go('/onboarding/first-trial');
        return;
      }
      await ref.read(settingsProvider.notifier).completeOnboarding();
      if (!mounted) return;
      context.go('/');
    } catch (e) {
      if (!mounted) return;
      AppSnackBar.error(context, 'Something went wrong. Please try again.',
          error: e);
    } finally {
      if (mounted) setState(() => _finishing = false);
    }
  }
}

class _SuggestionProgressBar extends StatelessWidget {
  final int added;
  final int total;

  const _SuggestionProgressBar({required this.added, required this.total});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final progress = total == 0 ? 0.0 : (added / total).clamp(0, 1).toDouble();
    final reducedMotion = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      label: UiCopy.starterKitProgressLabel(added, total),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: progress),
          duration:
              reducedMotion ? Duration.zero : const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          builder: (context, value, _) => LinearProgressIndicator(
            value: value,
            minHeight: 6,
            backgroundColor: colorScheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation(colorScheme.primary),
          ),
        ),
      ),
    );
  }
}
