import 'dart:async';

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
  final Set<String> _selectedKeys = {};
  final Map<String, String> _persistedSuggestionFoodIds = {};
  final Set<String> _customAddedNames = {};

  bool _finishing = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final existingFoodsAsync = ref.watch(allFoodsProvider);
    final liveFoods = existingFoodsAsync.value ?? const [];
    final liveFoodNames = liveFoods
        .map((f) => f.name.trim().toLowerCase())
        .toSet();

    final deselectedPersistedIds = {
      for (final entry in _persistedSuggestionFoodIds.entries)
        if (!_selectedKeys.contains(entry.key)) entry.value,
    };
    final effectiveLiveFoodNames = liveFoods
        .where((f) => !deselectedPersistedIds.contains(f.id))
        .map((f) => f.name.trim().toLowerCase())
        .toSet();

    final selectedFoodNames = <String>{
      ...effectiveLiveFoodNames,
      for (final s in _foodSuggestions)
        if (_selectedKeys.contains(s.id)) s.foodName(l10n).trim().toLowerCase(),
      ..._customAddedNames,
    };
    final suggestionSelectedCount = _foodSuggestions
        .where(
          (s) =>
              _selectedKeys.contains(s.id) ||
              (liveFoodNames.contains(s.foodName(l10n).trim().toLowerCase()) &&
                  !_persistedSuggestionFoodIds.containsKey(s.id)),
        )
        .length;
    final addedCount = selectedFoodNames.length;
    final totalSuggestions = _foodSuggestions.length;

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
                      onPressed: _finishing
                          ? null
                          : () => Navigator.of(context).maybePop(),
                    ),
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: _finishing ? null : _skipToHome,
                        style: TextButton.styleFrom(
                          foregroundColor: colorScheme.onSurfaceVariant,
                        ),
                        child: Text(
                          l10n.commonSkip,
                          textAlign: TextAlign.end,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
                ],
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
                                    suggestionSelectedCount,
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
                              final displayFoodName = suggestion.foodName(l10n);
                              final normalizedName = displayFoodName
                                  .trim()
                                  .toLowerCase();
                              final isAlreadyPersistedExternally =
                                  liveFoodNames.contains(normalizedName) &&
                                  !_persistedSuggestionFoodIds.containsKey(key);
                              final selected =
                                  _selectedKeys.contains(key) ||
                                  isAlreadyPersistedExternally;

                              return SelectablePill(
                                label: displayFoodName,
                                selected: selected,
                                exclusive: false,
                                onSelected:
                                    (_finishing || isAlreadyPersistedExternally)
                                    ? null
                                    : (isNowSelected) => setState(() {
                                        if (isNowSelected) {
                                          _selectedKeys.add(key);
                                        } else {
                                          _selectedKeys.remove(key);
                                        }
                                      }),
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
                        : const SizedBox(key: ValueKey('no-count'), height: 0),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _finishing ? null : _finish,
                      child: _finishing
                          ? ButtonSpinner(
                              semanticLabel: l10n.starterKitFinishingSemantics,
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
    );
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
      final notifier = ref.read(foodVaultProvider.notifier);

      for (final entry in _persistedSuggestionFoodIds.entries.toList()) {
        if (!_selectedKeys.contains(entry.key)) {
          await notifier.deleteFood(entry.value);
          _persistedSuggestionFoodIds.remove(entry.key);
        }
      }

      final existingFoods = await ref.read(allFoodsProvider.future);
      final existingByName = {
        for (final f in existingFoods) f.name.trim().toLowerCase(): f,
      };
      final categoryIds = <String, String>{};

      for (final suggestion in _foodSuggestions) {
        if (!_selectedKeys.contains(suggestion.id)) continue;
        final foodName = suggestion.foodName(l10n);
        final normalized = foodName.trim().toLowerCase();
        if (existingByName.containsKey(normalized)) continue;

        final categoryName = suggestion.categoryName(l10n);
        final categoryId = categoryIds[categoryName] ??=
            (await notifier.getOrCreateCategory(categoryName)).id;
        final addedFood = await notifier.addFood(
          name: foodName,
          categoryId: categoryId,
        );
        _persistedSuggestionFoodIds[suggestion.id] = addedFood.id;
        existingByName[normalized] = addedFood;
      }

      if (existingByName.isNotEmpty) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        unawaited(context.push('/onboarding/first-trial'));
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
