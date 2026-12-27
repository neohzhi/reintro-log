import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/utils/clears_selection_on_tab_change.dart';
import 'package:reintro_log/core/utils/debounced_search.dart';
import 'package:reintro_log/core/widgets/confirm_delete_food.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/dismiss_keyboard_on_tap.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/fab_scroll_clearance.dart';
import 'package:reintro_log/core/widgets/selectable_pill.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/core/widgets/swipe_to_delete_background.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/features/food_vault/application/food_search.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/food_vault/widgets/add_food_dialog.dart';
import 'package:reintro_log/features/food_vault/widgets/food_list_tile.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/chip_row.dart';

enum _FoodFilter { all, untested, successful, needsReview }

extension on _FoodFilter {
  String get label => switch (this) {
    _FoodFilter.all => 'All Foods',
    _FoodFilter.untested => 'Untested',
    _FoodFilter.successful => 'Successful',
    _FoodFilter.needsReview => 'Needs Review',
  };

  bool matches(FoodStatus status) => switch (this) {
    _FoodFilter.all => true,
    _FoodFilter.untested => status == FoodStatus.untested,
    _FoodFilter.successful => status == FoodStatus.successful,
    _FoodFilter.needsReview => status == FoodStatus.needsReview,
  };
}

class FoodVaultScreen extends ConsumerStatefulWidget {
  const FoodVaultScreen({super.key});

  @override
  ConsumerState<FoodVaultScreen> createState() => _FoodVaultScreenState();
}

class _FoodVaultScreenState extends ConsumerState<FoodVaultScreen>
    with
        ClearsSelectionOnTabChange<FoodVaultScreen>,
        DebouncedSearch<FoodVaultScreen> {
  _FoodFilter _filter = _FoodFilter.all;

  final _foodIndex = MemoizedSearchIndex<Food>();

  /// Ids being deleted, guarding against a double-tap re-firing deletion.
  final _deletingFoodIds = <String>{};

  final _enteredFoodIds = EnteredIdTracker();
  final Set<String> _selectedIds = {};
  bool _isBulkDeleting = false;
  String _lastAppliedQuery = '';

  // Memoize sorted/filtered results so per-keystroke rawQuery rebuilds do not
  // rebuild category maps or re-run search before debounce fires.
  List<Food>? _lastFoods;
  List<FoodCategory>? _lastCategories;
  String? _lastMemoQuery;
  _FoodFilter? _lastMemoFilter;
  Map<String, String> _memoCategoriesById = const {};
  List<Food> _memoFiltered = const [];

  void _ensureMemoized(
    List<Food> foods,
    List<FoodCategory> categories,
    String query,
  ) {
    if (identical(_lastFoods, foods) &&
        identical(_lastCategories, categories) &&
        _lastMemoQuery == query &&
        _lastMemoFilter == _filter) {
      return;
    }
    _lastFoods = foods;
    _lastCategories = categories;
    _lastMemoQuery = query;
    _lastMemoFilter = _filter;
    _memoCategoriesById = {for (final c in categories) c.id: c.name};
    final matches = query.isEmpty
        ? foods
        : _foodIndex
              .get(
                foods,
                () => buildFoodSearchIndex(foods, categories),
                sourceB: categories,
              )
              .search(query);
    _memoFiltered = matches.where((f) => _filter.matches(f.status)).toList();
  }

  void _toggleSelected(String id) {
    HapticFeedback.selectionClick();
    setState(() {
      if (!_selectedIds.remove(id)) _selectedIds.add(id);
    });
  }

  void _clearSelection() {
    setState(() => _selectedIds.clear());
  }

  @override
  bool get hasActiveSelection => _selectedIds.isNotEmpty;

  @override
  void clearSelectionForTabChange() => _clearSelection();

  @override
  Widget build(BuildContext context) {
    final foodsAsync = ref.watch(allFoodsProvider);
    final categoriesAsync = ref.watch(allFoodCategoriesProvider);
    final foods = foodsAsync.value ?? const <Food>[];
    final categories = categoriesAsync.value ?? const <FoodCategory>[];
    final query = searchQuery;

    // Clear hidden selections if the debounced search query changed.
    if (query != _lastAppliedQuery) {
      _lastAppliedQuery = query;
      _selectedIds.clear();
    }

    _ensureMemoized(foods, categories, query);
    final categoriesById = _memoCategoriesById;
    final filtered = _memoFiltered;
    final validSelectedIds = _selectedIds.intersection(
      filtered.map((f) => f.id).toSet(),
    );
    final isSelecting = validSelectedIds.isNotEmpty;

    return PopScope(
      canPop: !isSelecting,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && isSelecting) _clearSelection();
      },
      child: Scaffold(
        appBar: isSelecting
            ? _buildSelectionAppBar(context, filtered, validSelectedIds)
            : AppBar(
                title: const Text(UiCopy.foodVaultTitle),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.category_outlined),
                    tooltip: 'Manage Categories',
                    onPressed: () {
                      unfocusSearch();
                      context.push('/food-vault/manage-categories');
                    },
                  ),
                ],
              ),
        body: StateFade(
          stateKey: foodsAsync.when(
            loading: () => 'loading',
            error: (e, st) => 'error',
            data: (_) => 'data',
          ),
          child: foodsAsync.when(
            loading: () => const LoadingStateView(),
            error: (e, st) => ErrorStateView(
              error: e,
              onRetry: () => ref.invalidate(allFoodsProvider),
            ),
            data: (_) {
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
                          labelText: 'Search foods or categories',
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          labelStyle: Theme.of(context)
                              .inputDecorationTheme
                              .hintStyle,
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: rawQuery.isEmpty
                              ? null
                              : IconButton(
                                  icon: const Icon(Icons.clear),
                                  tooltip: UiCopy.clearSearchTooltip,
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
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                      child: ChipRow(
                        children: [
                          for (final filter in _FoodFilter.values)
                            SelectablePill(
                              label: filter.label,
                              selected: filter == _filter,
                              exclusive: true,
                              onSelected: (_) => setState(() {
                                _filter = filter;
                                _selectedIds.clear();
                              }),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: filtered.isEmpty
                          ? (query.isEmpty
                                ? _EmptyForFilter(filter: _filter)
                                : _NoSearchResultsView(
                                    query: searchQuery,
                                    filter: _filter,
                                  ))
                          : ListView.builder(
                              keyboardDismissBehavior:
                                  ScrollViewKeyboardDismissBehavior.onDrag,
                              padding: EdgeInsets.fromLTRB(
                                0,
                                8,
                                0,
                                fabScrollClearance(context),
                              ),
                              itemCount: filtered.length,
                              itemBuilder: (context, index) {
                                final food = filtered[index];
                                final selected = validSelectedIds.contains(
                                  food.id,
                                );

                                final tile = FoodListTile(
                                  food: food,
                                  margin: EdgeInsets.zero,
                                  categoryName: categoriesById[food.categoryId],
                                  highlightQuery: query,
                                  isDeleting: _deletingFoodIds.contains(
                                    food.id,
                                  ),
                                  isSelecting: isSelecting,
                                  selected: selected,
                                  onTap: isSelecting
                                      ? () => _toggleSelected(food.id)
                                      : () {
                                          unfocusSearch();
                                          context.push(
                                            '/food-vault/${food.id}',
                                          );
                                        },
                                  onLongPress: () => _toggleSelected(food.id),
                                  onEdit: isSelecting
                                      ? null
                                      : () {
                                          unfocusSearch();
                                          showDialog<void>(
                                            context: context,
                                            builder: (context) =>
                                                AddFoodDialog(existing: food),
                                          );
                                        },
                                  onDelete: isSelecting
                                      ? null
                                      : () => _confirmDelete(food),
                                );

                                // Same subtree whether or not selecting, so
                                // toggling multi-select doesn't remount rows and
                                // replay their entrance; selection just disables
                                // swipe-to-delete.
                                return EntranceFade(
                                  key: ValueKey('food-entrance-${food.id}'),
                                  play:
                                      index < 8 &&
                                      _enteredFoodIds.markAndCheckFirstTime(
                                        food.id,
                                      ),
                                  delay: index < 8
                                      ? AppMotion.staggerFor(index)
                                      : Duration.zero,
                                  child: Padding(
                                    // Applied outside the Dismissible so the margin
                                    // doesn't slide with the swipe (see
                                    // FoodListTile.defaultMargin).
                                    padding: FoodListTile.defaultMargin,
                                    child: Semantics(
                                      onDismiss: isSelecting
                                          ? null
                                          : () => _confirmDelete(food),
                                      // Explicit, labeled actions in the screen
                                      // reader's actions menu: swipe, long-press
                                      // and the overflow menu are otherwise
                                      // invisible to TalkBack/VoiceOver users.
                                      customSemanticsActions: isSelecting
                                          ? null
                                          : {
                                              const CustomSemanticsAction(
                                                label: 'Select',
                                              ): () =>
                                                  _toggleSelected(food.id),
                                              const CustomSemanticsAction(
                                                label: 'Edit',
                                              ): () {
                                                unfocusSearch();
                                                showDialog<void>(
                                                  context: context,
                                                  builder: (context) =>
                                                      AddFoodDialog(
                                                        existing: food,
                                                      ),
                                                );
                                              },
                                              const CustomSemanticsAction(
                                                label: 'Delete',
                                              ): () =>
                                                  _confirmDelete(food),
                                            },
                                      child: Dismissible(
                                        key: ValueKey('food-swipe-${food.id}'),
                                        direction: isSelecting
                                            ? DismissDirection.none
                                            : DismissDirection.endToStart,
                                        background:
                                            const SwipeToDeleteBackground(),
                                        confirmDismiss: isSelecting
                                            ? null
                                            : (_) => _confirmDelete(food),
                                        child: tile,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        floatingActionButton: isSelecting
            ? null
            : PressableScale(
                child: FloatingActionButton(
                  tooltip: 'Add Food',
                  onPressed: () {
                    unfocusSearch();
                    showDialog<void>(
                      context: context,
                      builder: (context) => const AddFoodDialog(),
                    );
                  },
                  child: const Icon(Icons.add),
                ),
              ),
      ),
    );
  }

  AppBar _buildSelectionAppBar(
    BuildContext context,
    List<Food> foods,
    Set<String> validSelectedIds,
  ) {
    final allSelected =
        foods.isNotEmpty && validSelectedIds.length == foods.length;
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.close),
        tooltip: UiCopy.cancelSelectionTooltip,
        onPressed: _clearSelection,
      ),
      title: Text('${validSelectedIds.length} selected'),
      actions: [
        IconButton(
          icon: Icon(allSelected ? Icons.deselect : Icons.select_all),
          tooltip: allSelected
              ? UiCopy.deselectAllTooltip
              : UiCopy.selectAllTooltip,
          onPressed: () {
            HapticFeedback.lightImpact();
            setState(() {
              if (allSelected) {
                _selectedIds.clear();
              } else {
                _selectedIds
                  ..clear()
                  ..addAll(foods.map((f) => f.id));
              }
            });
          },
        ),
        IconButton(
          icon: _isBulkDeleting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.delete_outline),
          tooltip: UiCopy.deleteSelectedTooltip,
          onPressed: validSelectedIds.isEmpty || _isBulkDeleting
              ? null
              : () => _confirmBulkDelete(
                  foods.where((f) => validSelectedIds.contains(f.id)).toList(),
                ),
        ),
      ],
    );
  }

  Future<bool> _confirmDelete(Food food) async {
    if (_deletingFoodIds.contains(food.id)) return false;
    unfocusSearch();
    final confirmed = await confirmDeleteFood(context, food.name);
    if (confirmed != true) return false;
    if (!mounted) return false;

    setState(() => _deletingFoodIds.add(food.id));
    try {
      final deleted = await ref
          .read(foodVaultProvider.notifier)
          .deleteFood(food.id);
      if (!deleted) {
        if (mounted) {
          AppSnackBar.show(
            context,
            'This food has an active trial running — end or discard that trial first.',
          );
        }
        return false;
      }
      if (mounted) {
        try {
          final _ = await ref.refresh(allFoodsProvider.future);
        } catch (_) {}
      }
      return true;
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          'Couldn\'t delete "${food.name}". Please try again.',
          error: e,
        );
      }
      return false;
    } finally {
      if (mounted) setState(() => _deletingFoodIds.remove(food.id));
    }
  }

  Future<void> _confirmBulkDelete(List<Food> foods) async {
    final count = foods.length;
    unfocusSearch();
    final confirmed = await confirmDestructiveAction(
      context,
      title: 'Delete $count food${count == 1 ? '' : 's'}?',
      message:
          'Removes the selected food${count == 1 ? '' : 's'} from your '
          'Food Vault. Trial history is kept.',
    );
    if (confirmed != true) return;
    if (!mounted) return;

    setState(() => _isBulkDeleting = true);
    try {
      final skipped = await ref
          .read(foodVaultProvider.notifier)
          .deleteFoods(foods.map((f) => f.id));
      if (skipped.isNotEmpty && mounted) {
        AppSnackBar.show(
          context,
          skipped.length == 1
              ? '1 food has an active trial running — end or discard that trial first.'
              : '${skipped.length} foods have an active trial running — end or discard that trial first.',
        );
      }
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          'Couldn\'t delete the selected foods. Please try again.',
          error: e,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isBulkDeleting = false;
          _selectedIds.clear();
        });
      }
    }
  }
}

class _NoSearchResultsView extends StatelessWidget {
  final String query;
  final _FoodFilter filter;

  const _NoSearchResultsView({required this.query, required this.filter});

  @override
  Widget build(BuildContext context) {
    final body = filter == _FoodFilter.all
        ? 'Nothing in your Food Vault matches "$query" by name or category.'
        : 'Nothing in "${filter.label}" matches "$query" by name or category.';
    return EmptyStateView(
      icon: Icons.search_off,
      illustrationAsset: 'empty_search',
      title: 'No foods found',
      body: body,
    );
  }
}

class _EmptyForFilter extends StatelessWidget {
  final _FoodFilter filter;

  const _EmptyForFilter({required this.filter});

  @override
  Widget build(BuildContext context) {
    final (icon, title, body) = switch (filter) {
      _FoodFilter.all => (
        Icons.inventory_2_outlined,
        'No foods yet',
        'Add a food to get started tracking reintroductions.',
      ),
      _FoodFilter.untested => (
        Icons.inventory_2_outlined,
        'No untested foods yet',
        'Foods you add will start out here, untested.',
      ),
      _FoodFilter.successful => (
        Icons.check_circle_outline,
        'No successful foods yet',
        'Foods that complete a full trial will land here.',
      ),
      _FoodFilter.needsReview => (
        Icons.visibility_outlined,
        'Nothing needs review',
        'Foods from an ended trial will show up here.',
      ),
    };
    final illustrationAsset = switch (filter) {
      _FoodFilter.all => 'empty_vault',
      _FoodFilter.untested => 'empty_untested',
      _FoodFilter.successful => 'empty_successful',
      _FoodFilter.needsReview => 'empty_needs_review',
    };
    return EmptyStateView(
      icon: icon,
      illustrationAsset: illustrationAsset,
      title: title,
      body: body,
    );
  }
}
