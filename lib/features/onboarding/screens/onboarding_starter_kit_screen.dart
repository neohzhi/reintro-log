import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/button_spinner.dart';
import 'package:reintro_log/core/widgets/empty_state.dart'
    show illustrationAssetPath;
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/selectable_pill.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/food_vault/widgets/add_food_dialog.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';
import 'package:reintro_log/l10n/app_localizations.dart';

class _FoodSuggestion {
  final String id;
  final String Function(AppLocalizations) categoryName;
  final String Function(AppLocalizations) foodName;

  const _FoodSuggestion({
    required this.id,
    required this.categoryName,
    required this.foodName,
  });
}

final _foodSuggestions = <_FoodSuggestion>[
  _FoodSuggestion(
    id: 'dairy::milk',
    categoryName: (l) => l.starterCatDairy,
    foodName: (l) => l.starterFoodMilk,
  ),
  _FoodSuggestion(
    id: 'dairy::cheese',
    categoryName: (l) => l.starterCatDairy,
    foodName: (l) => l.starterFoodCheese,
  ),
  _FoodSuggestion(
    id: 'gluten::pasta',
    categoryName: (l) => l.starterCatGluten,
    foodName: (l) => l.starterFoodPasta,
  ),
  _FoodSuggestion(
    id: 'eggs::eggs',
    categoryName: (l) => l.starterCatEggs,
    foodName: (l) => l.starterFoodEggs,
  ),
  _FoodSuggestion(
    id: 'nuts::peanuts',
    categoryName: (l) => l.starterCatNuts,
    foodName: (l) => l.starterFoodPeanuts,
  ),
  _FoodSuggestion(
    id: 'nuts::almonds',
    categoryName: (l) => l.starterCatNuts,
    foodName: (l) => l.starterFoodAlmonds,
  ),
  _FoodSuggestion(
    id: 'soy::tofu',
    categoryName: (l) => l.starterCatSoy,
    foodName: (l) => l.starterFoodTofu,
  ),
  _FoodSuggestion(
    id: 'nightshades::tomatoes',
    categoryName: (l) => l.starterCatNightshades,
    foodName: (l) => l.starterFoodTomatoes,
  ),
  _FoodSuggestion(
    id: 'legumes::chickpeas',
    categoryName: (l) => l.starterCatLegumes,
    foodName: (l) => l.starterFoodChickpeas,
  ),
];

/// Optional step of the first-launch flow offering common starter foods.
class OnboardingStarterKitScreen extends ConsumerStatefulWidget {
  const OnboardingStarterKitScreen({super.key});

  @override
  ConsumerState<OnboardingStarterKitScreen> createState() =>
      _OnboardingStarterKitScreenState();
}

class _OnboardingStarterKitScreenState
    extends ConsumerState<OnboardingStarterKitScreen> {
  final Set<String> _addedKeys = {};
  final Set<String> _pendingKeys = {};
  final Set<String> _customAddedNames = {};

  bool _finishing = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final existingFoodsAsync = ref.watch(allFoodsProvider);
    final liveFoodNames = (existingFoodsAsync.value ?? const [])
        .map((f) => f.name.trim().toLowerCase())
        .toSet();

    final addedFoodNames = <String>{
      ...liveFoodNames,
      for (final s in _foodSuggestions)
        if (_addedKeys.contains(s.id)) s.foodName(l10n).trim().toLowerCase(),
      ..._customAddedNames,
    };
    final suggestionAddedCount = _foodSuggestions
        .where(
          (s) =>
              _addedKeys.contains(s.id) ||
              liveFoodNames.contains(s.foodName(l10n).trim().toLowerCase()),
        )
        .length;
    final addedCount = addedFoodNames.length;
    final totalSuggestions = _foodSuggestions.length;

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8, top: 4),
                  child: TextButton(
                    onPressed: _finishing ? null : _skipToHome,
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.onSurfaceVariant,
                    ),
                    child: Text(l10n.commonSkip),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 24),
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
                        l10n.starterKitTitle,
                        style: textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.starterKitBody,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    GlassCard(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsetsDirectional.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    l10n.starterKitSectionLabel,
                                    style: textTheme.labelLarge?.copyWith(
                                      color: glassCardTextColor(context),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    l10n.starterKitProgressLabel(
                                      suggestionAddedCount,
                                      totalSuggestions,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              l10n.starterKitSectionHint,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: _foodSuggestions.map((suggestion) {
                                final key = suggestion.id;
                                final displayFoodName = suggestion.foodName(
                                  l10n,
                                );
                                final normalizedName = displayFoodName
                                    .trim()
                                    .toLowerCase();
                                final added =
                                    _addedKeys.contains(key) ||
                                    liveFoodNames.contains(normalizedName);
                                final pending = _pendingKeys.contains(key);

                                final chip = SelectablePill(
                                  label: displayFoodName,
                                  selected: added,
                                  exclusive: true,
                                  onSelected: (pending || added || _finishing)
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
                                        strokeWidth: 2,
                                      ),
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
                                label: Text(l10n.starterKitAddOwnCta),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    AnimatedSwitcher(
                      duration: AppMotion.resolve(context, AppMotion.normal),
                      child: addedCount > 0
                          ? Padding(
                              key: const ValueKey('count'),
                              padding: const EdgeInsetsDirectional.symmetric(
                                vertical: 4,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    size: 18,
                                    color: colorScheme.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Text(
                                      l10n.starterKitCountLabel(addedCount),
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: colorScheme.primary,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox(
                              key: ValueKey('no-count'),
                              height: 0,
                            ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _finishing ? null : _finish,
                        child: _finishing
                            ? ButtonSpinner(
                                semanticLabel:
                                    l10n.starterKitFinishingSemantics,
                                size: 24,
                              )
                            : Text(
                                l10n.starterKitContinueCta(addedCount),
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

  Future<void> _addSuggestion(_FoodSuggestion suggestion) async {
    final l10n = context.l10n;
    final key = suggestion.id;
    final foodName = suggestion.foodName(l10n);
    final categoryName = suggestion.categoryName(l10n);

    setState(() => _pendingKeys.add(key));
    try {
      final notifier = ref.read(foodVaultProvider.notifier);
      final categoryId = (await notifier.getOrCreateCategory(categoryName)).id;

      final foods = await ref.read(allFoodsProvider.future);
      final normalizedFoodName = foodName.trim().toLowerCase();
      final existingFood = foods
          .where((f) => f.name.trim().toLowerCase() == normalizedFoodName)
          .toList();

      if (existingFood.isEmpty) {
        final addedFood = await notifier.addFood(
          name: foodName,
          categoryId: categoryId,
        );
        if (mounted) {
          setState(() => _addedKeys.add(key));
          AppSnackBar.success(
            context,
            context.l10n.starterKitAddedSnack(foodName),
            action: SnackBarAction(
              label: context.l10n.starterKitUndo,
              onPressed: () async {
                if (!mounted) return;
                try {
                  await ref
                      .read(foodVaultProvider.notifier)
                      .deleteFood(addedFood.id);
                  if (mounted) {
                    setState(() => _addedKeys.remove(key));
                  }
                } catch (e) {
                  if (mounted) {
                    AppSnackBar.error(
                      context,
                      context.l10n.starterKitUndoError(foodName),
                      error: e,
                    );
                  }
                }
              },
            ),
          );
        }
      } else if (mounted) {
        setState(() => _addedKeys.add(key));
      }
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          context.l10n.starterKitAddError(foodName),
          error: e,
        );
      }
    } finally {
      if (mounted) setState(() => _pendingKeys.remove(key));
    }
  }

  Future<void> _addOwn() async {
    final l10n = context.l10n;
    final beforeNames = (ref.read(allFoodsProvider).value ?? const [])
        .map((f) => f.name.trim().toLowerCase())
        .toSet();

    await showDialog<void>(
      context: context,
      builder: (context) => const AddFoodDialog(),
    );
    if (!mounted) return;

    final afterFoods = await ref.read(allFoodsProvider.future);
    final suggestionNames = _foodSuggestions
        .map((s) => s.foodName(l10n).trim().toLowerCase())
        .toSet();
    final newNames = afterFoods
        .map((f) => f.name.trim().toLowerCase())
        .where(
          (name) =>
              !beforeNames.contains(name) && !suggestionNames.contains(name),
        )
        .toSet();

    if (newNames.isNotEmpty && mounted) {
      setState(() => _customAddedNames.addAll(newNames));
    }
  }

  Future<void> _skipToHome() async {
    if (_finishing) return;
    setState(() => _finishing = true);
    try {
      await ref.read(settingsProvider.notifier).completeOnboarding();
      if (!mounted) return;
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      context.go('/');
    } catch (e) {
      if (!mounted) return;
      AppSnackBar.error(context, context.l10n.starterKitFinishError, error: e);
    } finally {
      if (mounted) setState(() => _finishing = false);
    }
  }

  Future<void> _finish() async {
    if (_finishing) return;
    final l10n = context.l10n;
    setState(() => _finishing = true);
    try {
      final liveFoodNames = (ref.read(allFoodsProvider).value ?? const [])
          .map((f) => f.name.trim().toLowerCase())
          .toSet();
      final addedFoodNames = <String>{
        ...liveFoodNames,
        for (final s in _foodSuggestions)
          if (_addedKeys.contains(s.id)) s.foodName(l10n).trim().toLowerCase(),
        ..._customAddedNames,
      };
      final addedCount = addedFoodNames.length;

      if (addedCount > 0) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        context.go('/onboarding/first-trial');
        return;
      }
      await ref.read(settingsProvider.notifier).completeOnboarding();
      if (!mounted) return;
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      context.go('/');
    } catch (e) {
      if (!mounted) return;
      AppSnackBar.error(context, context.l10n.starterKitFinishError, error: e);
    } finally {
      if (mounted) setState(() => _finishing = false);
    }
  }
}
