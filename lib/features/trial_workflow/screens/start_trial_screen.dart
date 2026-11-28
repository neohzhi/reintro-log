import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/ui_copy.dart';
import '../../../core/providers/notification_permission_provider.dart';
import '../../../core/providers/service_providers.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/notification_permission_sheet.dart';
import '../../../core/widgets/selectable_pill.dart';
import '../../../core/widgets/state_views.dart';
import '../../../domain/entities/food.dart';
import '../../../domain/entities/food_category.dart';
import '../../food_vault/application/food_search.dart';
import '../../food_vault/application/food_vault_provider.dart';
import '../../settings/application/settings_provider.dart';
import '../application/trial_workflow_provider.dart';
import '../widgets/food_picker_tile.dart';
import '../widgets/past_trial_summary_dialog.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/chip_row.dart';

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

class _StartTrialScreenState extends ConsumerState<StartTrialScreen> {
  static const _debounceDuration = Duration(milliseconds: 300);

  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  String _rawQuery = '';
  String _debouncedQuery = '';
  Timer? _debounceTimer;

  final _foodIndex = MemoizedSearchIndex<Food>();
  String? _startingFoodId;
  String? _selectedCategoryId;

  void _toggleCategory(String categoryId) {
    setState(() {
      _selectedCategoryId =
          _selectedCategoryId == categoryId ? null : categoryId;
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    final cleanValue = value.trim();
    setState(() => _rawQuery = cleanValue);

    _debounceTimer?.cancel();
    _debounceTimer = Timer(_debounceDuration, () {
      if (mounted && _debouncedQuery != cleanValue) {
        setState(() => _debouncedQuery = cleanValue);
      }
    });
  }

  void _clearSearch() {
    _debounceTimer?.cancel();
    _searchController.clear();
    setState(() {
      _rawQuery = '';
      _debouncedQuery = '';
    });
  }

  void _unfocusSearch() {
    if (_searchFocusNode.hasFocus) {
      _searchFocusNode.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final foodsAsync = ref.watch(allFoodsProvider);
    final categoriesAsync = ref.watch(allFoodCategoriesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(UiCopy.startTrialCta)),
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
          final categoriesById = {
            for (final c in categories) c.id: c.name,
          };
          final sortedCategories = [...categories]
            ..sort((a, b) => a.name.compareTo(b.name));

          final sorted = [...foods]..sort(
              (a, b) => _statusSortOrder(a.status)
                  .compareTo(_statusSortOrder(b.status)),
            );
          final query = _debouncedQuery.trim();
          // Without a query: untested first. With one: best match first.
          final matches = query.isEmpty
              ? sorted
              : _foodIndex
                  .get(
                    foods,
                    () => buildFoodSearchIndex(foods, categories),
                    sourceB: categories,
                  )
                  .search(query);
          final visible = matches
              .where((f) =>
                  _selectedCategoryId == null ||
                  f.categoryId == _selectedCategoryId)
              .toList();

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            onTap: _unfocusSearch,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: TextField(
                    controller: _searchController,
                    focusNode: _searchFocusNode,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      labelText: 'Search foods or categories',
                      floatingLabelBehavior: FloatingLabelBehavior.never,
                      labelStyle:
                          Theme.of(context).inputDecorationTheme.hintStyle,
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _rawQuery.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.clear),
                              tooltip: 'Clear search',
                              onPressed: _clearSearch,
                            ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      isDense: true,
                    ),
                    onChanged: _onSearchChanged,
                    onSubmitted: (_) => _unfocusSearch(),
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
                          query: _debouncedQuery,
                          hasCategoryFilter: _selectedCategoryId != null,
                        )
                      : ListView.builder(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          padding: EdgeInsets.only(
                            top: 8,
                            bottom: 8 + MediaQuery.paddingOf(context).bottom,
                          ),
                          itemCount: visible.length,
                          itemBuilder: (context, index) {
                            final food = visible[index];
                            return FoodPickerTile(
                              food: food,
                              categoryName: categoriesById[food.categoryId],
                              highlightQuery: query,
                              isLoading: _startingFoodId == food.id,
                              onTap: () => _onFoodTapped(food),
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

    _unfocusSearch();
    final proceed =
        await PastTrialSummaryDialog.maybeShow(context, ref: ref, food: food);
    if (!proceed) return;

    if (!mounted) return;
    await _maybePrimeNotificationPermission();
    if (!mounted) return;

    setState(() => _startingFoodId = food.id);
    try {
      await ref.read(trialWorkflowProvider.notifier).startTrial(food.id);
      if (!mounted) return;
      context.pop();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
            context, 'Couldn\'t start this trial. Please try again.',
            error: e);
      }
    } finally {
      if (mounted) setState(() => _startingFoodId = null);
    }
  }

  Future<void> _maybePrimeNotificationPermission() async {
    final settings = ref.read(settingsProvider).value;
    if (settings == null || settings.hasRequestedNotificationPermission) {
      return;
    }

    final alreadyEnabled =
        await ref.read(notificationServiceProvider).areNotificationsEnabled();
    if (!mounted) return;
    if (alreadyEnabled) {
      await ref
          .read(settingsProvider.notifier)
          .setHasRequestedNotificationPermission(true);
      return;
    }

    await _runNotificationPermissionFlow();
  }

  Future<void> _runNotificationPermissionFlow() async {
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
}

class _NoResultsView extends StatelessWidget {
  final String query;
  final bool hasCategoryFilter;

  const _NoResultsView({required this.query, required this.hasCategoryFilter});

  @override
  Widget build(BuildContext context) {
    final trimmedQuery = query.trim();
    final String body;
    if (trimmedQuery.isNotEmpty && hasCategoryFilter) {
      body = 'Nothing matches "$trimmedQuery" in the selected categories.';
    } else if (trimmedQuery.isNotEmpty) {
      body =
          'Nothing in your Food Vault matches "$trimmedQuery" by name or category.';
    } else {
      body = 'No foods in the selected categories.';
    }
    return EmptyStateView(
      icon: Icons.search_off,
      illustrationAsset: 'empty_search',
      title: 'No foods found',
      body: body,
    );
  }
}

class _EmptyFoodVaultView extends StatelessWidget {
  const _EmptyFoodVaultView();

  @override
  Widget build(BuildContext context) {
    return EmptyStateView(
      icon: Icons.inventory_2_outlined,
      illustrationAsset: 'empty_vault',
      title: 'No foods yet',
      body: 'Add a food to your Food Vault before starting a trial.',
      ctaLabel: 'Go to Food Vault',
      onCta: () {
        context.pop();
        context.go('/food-vault');
      },
    );
  }
}
