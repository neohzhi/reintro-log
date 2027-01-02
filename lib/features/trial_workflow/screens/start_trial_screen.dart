import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/debounced_search.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/chip_row.dart';
import 'package:reintro_log/core/widgets/dismiss_keyboard_on_tap.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/notification_permission_sheet.dart';
import 'package:reintro_log/core/widgets/selectable_pill.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/features/food_vault/application/food_search.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';
import 'package:reintro_log/features/trial_workflow/widgets/food_picker_tile.dart';
import 'package:reintro_log/features/trial_workflow/widgets/past_trial_summary_dialog.dart';

int _statusSortOrder(FoodStatus status) => switch (status) {
  FoodStatus.untested => 0,
  FoodStatus.needsReview => 1,
  FoodStatus.successful => 2,
};

class StartTrialScreen extends ConsumerStatefulWidget {
  const StartTrialScreen({super.key});

  @override
  ConsumerState<StartTrialScreen> createState() => _StartTrialScreenState();
}

class _StartTrialScreenState extends ConsumerState<StartTrialScreen>
    with DebouncedSearch<StartTrialScreen> {
  final _foodIndex = MemoizedSearchIndex<Food>();
  String? _startingFoodId;
  String? _selectedCategoryId;

  // Memoize sorted/filtered results so per-keystroke rawQuery rebuilds do not
  // re-sort lists, rebuild category maps, or re-run search before debounce.
  List<Food>? _lastFoods;
  List<FoodCategory>? _lastCategories;
  String? _lastQuery;
  String? _lastCategoryId;
  Map<String, String> _memoCategoriesById = const {};
  List<FoodCategory> _memoSortedCategories = const [];
  List<Food> _memoVisible = const [];

  void _ensureMemoized(
    List<Food> foods,
    List<FoodCategory> categories,
    String query,
  ) {
    if (identical(_lastFoods, foods) &&
        identical(_lastCategories, categories) &&
        _lastQuery == query &&
        _lastCategoryId == _selectedCategoryId) {
      return;
    }
    _lastFoods = foods;
    _lastCategories = categories;
    _lastQuery = query;
    _lastCategoryId = _selectedCategoryId;
    _memoCategoriesById = {for (final c in categories) c.id: c.name};
    _memoSortedCategories = [...categories]
      ..sort((a, b) => a.name.compareTo(b.name));
    final sorted = [...foods]
      ..sort(
        (a, b) =>
            _statusSortOrder(a.status).compareTo(_statusSortOrder(b.status)),
      );
    final matches = query.isEmpty
        ? sorted
        : _foodIndex
              .get(
                foods,
                () => buildFoodSearchIndex(foods, categories),
                sourceB: categories,
              )
              .search(query);
    _memoVisible = matches
        .where(
          (f) =>
              _selectedCategoryId == null ||
              f.categoryId == _selectedCategoryId,
        )
        .toList();
  }

  void _toggleCategory(String categoryId) {
    setState(() {
      _selectedCategoryId = _selectedCategoryId == categoryId
          ? null
          : categoryId;
    });
  }

  @override
  Widget build(BuildContext context) {
    final foodsAsync = ref.watch(allFoodsProvider);
    final categoriesAsync = ref.watch(allFoodCategoriesProvider);

    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeStartTrialCta)),
      body: foodsAsync.when(
        loading: () => const LoadingStateView(),
        error: (e, st) => ErrorStateView(
          error: e,
          onRetry: () => ref.invalidate(allFoodsProvider),
        ),
        data: (foods) {
          if (foods.isEmpty) {
            return const _EmptyFoodVaultView();
          }

          final categories = categoriesAsync.value ?? const <FoodCategory>[];
          final query = searchQuery;
          _ensureMemoized(foods, categories, query);
          final categoriesById = _memoCategoriesById;
          final sortedCategories = _memoSortedCategories;
          final visible = _memoVisible;

          return DismissKeyboardOnTap(
            behavior: HitTestBehavior.opaque,
            onTap: unfocusSearch,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: TextField(
                    controller: searchController,
                    focusNode: searchFocusNode,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      labelText: l10n.foodVaultSearchHint,
                      floatingLabelBehavior: FloatingLabelBehavior.never,
                      labelStyle: Theme.of(context)
                          .inputDecorationTheme
                          .hintStyle,
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: rawQuery.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.clear),
                              tooltip: l10n.commonClearSearchTooltip,
                              onPressed: clearSearch,
                            ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppTheme.radiusControl,
                        ),
                      ),
                      isDense: true,
                    ),
                    onChanged: onSearchChanged,
                    onSubmitted: (_) => unfocusSearch(),
                  ),
                ),
                if (sortedCategories.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                    child: ChipRow(
                      children: [
                        for (final category in sortedCategories)
                          SelectablePill(
                            label: category.name,
                            selected: _selectedCategoryId == category.id,
                            onSelected: (_) => _toggleCategory(category.id),
                          ),
                      ],
                    ),
                  ),
                Expanded(
                  child: visible.isEmpty
                      ? _NoResultsView(
                          query: searchQuery,
                          hasCategoryFilter: _selectedCategoryId != null,
                        )
                      : ListView.separated(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          padding: EdgeInsets.only(
                            top: 8,
                            bottom: 8 + MediaQuery.paddingOf(context).bottom,
                          ),
                          itemCount: visible.length,
                          separatorBuilder: (context, _) => Divider(
                            height: 1,
                            thickness: 1,
                            indent: 16,
                            endIndent: 16,
                            color: Theme.of(context).colorScheme.outlineVariant
                                .withValues(alpha: 0.4),
                          ),
                          itemBuilder: (context, index) {
                            final food = visible[index];
                            return FoodPickerTile(
                              food: food,
                              categoryName: categoriesById[food.categoryId],
                              highlightQuery: query,
                              isLoading: _startingFoodId == food.id,
                              onTap: _startingFoodId != null
                                  ? null
                                  : () => _onFoodTapped(food),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _onFoodTapped(Food food) async {
    if (_startingFoodId != null) return;

    setState(() => _startingFoodId = food.id);
    unfocusSearch();
    try {
      final proceed = await PastTrialSummaryDialog.maybeShow(
        context,
        ref: ref,
        food: food,
      );
      if (!proceed || !mounted) return;

      await maybePrimeNotificationPermission(context, ref);
      if (!mounted) return;

      await ref.read(trialWorkflowProvider.notifier).startTrial(food.id);
      if (!mounted) return;
      context.pop();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(context, context.l10n.couldntStartTrial, error: e);
      }
    } finally {
      if (mounted) setState(() => _startingFoodId = null);
    }
  }
}

class _NoResultsView extends StatelessWidget {
  final String query;
  final bool hasCategoryFilter;

  const _NoResultsView({required this.query, required this.hasCategoryFilter});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final trimmedQuery = query.trim();
    final String body;
    if (trimmedQuery.isNotEmpty && hasCategoryFilter) {
      body = l10n.startTrialNoMatchCategory(trimmedQuery);
    } else if (trimmedQuery.isNotEmpty) {
      body = l10n.foodVaultNoSearchAllBody(trimmedQuery);
    } else {
      body = l10n.startTrialNoFoodsInCategory;
    }
    return EmptyStateView(
      icon: Icons.search_off,
      illustrationAsset: 'empty_search',
      title: l10n.foodVaultNoSearchTitle,
      body: body,
    );
  }
}

class _EmptyFoodVaultView extends StatelessWidget {
  const _EmptyFoodVaultView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EmptyStateView(
      icon: Icons.inventory_2_outlined,
      illustrationAsset: 'empty_vault',
      title: l10n.foodVaultEmptyAllTitle,
      body: l10n.startTrialEmptyVaultBody,
      ctaLabel: l10n.startTrialGoToVault,
      onCta: () {
        context.pop();
        context.go('/food-vault');
      },
    );
  }
}
