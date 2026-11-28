import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/animation/motion.dart';
import '../../../core/constants/ui_copy.dart';
import '../../../core/utils/clears_selection_on_tab_change.dart';
import '../../../core/widgets/confirm_delete_food.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/fab_scroll_clearance.dart';
import '../../../core/widgets/selectable_pill.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/swipe_to_delete_background.dart';
import '../../../domain/entities/food.dart';
import '../../../domain/entities/food_category.dart';
import '../application/food_search.dart';
import '../application/food_vault_provider.dart';
import '../widgets/add_food_dialog.dart';
import '../widgets/food_list_tile.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/chip_row.dart';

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
    with ClearsSelectionOnTabChange<FoodVaultScreen> {
  static const _debounceDuration = Duration(milliseconds: 300);

  _FoodFilter _filter = _FoodFilter.all;

  final _searchController = TextEditingController();

  /// Owned explicitly so actions elsewhere can unfocus this field before
  /// opening a dialog (see [_unfocusSearch]).
  final _searchFocusNode = FocusNode();

  /// Current text; drives the clear button without lagging behind the keyboard.
  String _rawQuery = '';

  /// Debounced text the list is filtered and highlighted against, avoiding a
  /// re-filter per keystroke.
  String _debouncedQuery = '';

  Timer? _debounceTimer;

  final _foodIndex = MemoizedSearchIndex<Food>();

  /// Ids being deleted, guarding against a double-tap re-firing deletion.
  final _deletingFoodIds = <String>{};

  // Prevents already-visible rows from replaying their entrance animation on
  // unrelated rebuilds.
  final _enteredFoodIds = EnteredIdTracker();
  final Set<String> _selectedIds = {};
  bool _isBulkDeleting = false;
  bool get _isSelecting => _selectedIds.isNotEmpty;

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
  bool get hasActiveSelection => _isSelecting;

  @override
  void clearSelectionForTabChange() => _clearSelection();

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() => _rawQuery = value);
    _debounceTimer?.cancel();
    _debounceTimer = Timer(_debounceDuration, () {
      if (mounted) setState(() => _debouncedQuery = value);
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
    final foods = foodsAsync.value ?? const <Food>[];
    final validSelectedIds =
        _selectedIds.intersection(foods.map((f) => f.id).toSet());

    return PopScope(
      canPop: !_isSelecting,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _isSelecting) _clearSelection();
      },
      child: Scaffold(
        appBar: _isSelecting
            ? _buildSelectionAppBar(context, foods, validSelectedIds)
            : AppBar(
                title: const Text(UiCopy.foodVaultTitle),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.category_outlined),
                    tooltip: 'Manage Categories',
                    onPressed: () {
                      _unfocusSearch();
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
            data: (foods) {
              final categoriesById = {
                for (final c in categoriesAsync.value ?? const <FoodCategory>[])
                  c.id: c.name,
              };
              final query = _debouncedQuery.trim();
              final categories =
                  categoriesAsync.value ?? const <FoodCategory>[];
              // Ranked search (see core/search/text_search.dart); with no query
              // every food stays in its original order and nothing is indexed.
              final matches = query.isEmpty
                  ? foods
                  : _foodIndex
                      .get(
                        foods,
                        () => buildFoodSearchIndex(foods, categories),
                        sourceB: categories,
                      )
                      .search(query);
              final filtered =
                  matches.where((f) => _filter.matches(f.status)).toList();

              return GestureDetector(
                // Tap outside dismisses the keyboard so search mode doesn't stick.
                // Excluded from semantics: it's a touch convenience that would
                // otherwise be an unlabeled region behind every control.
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
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                      child: ChipRow(
                        children: [
                          for (final filter in _FoodFilter.values)
                            SelectablePill(
                              label: filter.label,
                              selected: filter == _filter,
                              exclusive: true,
                              onSelected: (_) =>
                                  setState(() => _filter = filter),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: filtered.isEmpty
                          ? (query.isEmpty
                              ? _EmptyForFilter(filter: _filter)
                              : _NoSearchResultsView(query: _debouncedQuery))
                          : ListView.builder(
                              key: ValueKey(Theme.of(context).brightness ==
                                  Brightness.dark),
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
                                final selected =
                                    validSelectedIds.contains(food.id);

                                final tile = FoodListTile(
                                  food: food,
                                  margin: EdgeInsets.zero,
                                  categoryName: categoriesById[food.categoryId],
                                  highlightQuery: query,
                                  isDeleting:
                                      _deletingFoodIds.contains(food.id),
                                  isSelecting: _isSelecting,
                                  selected: selected,
                                  onTap: _isSelecting
                                      ? () => _toggleSelected(food.id)
                                      : () {
                                          _unfocusSearch();
                                          context
                                              .push('/food-vault/${food.id}');
                                        },
                                  onLongPress: () => _toggleSelected(food.id),
                                  onEdit: _isSelecting
                                      ? null
                                      : () {
                                          _unfocusSearch();
                                          showDialog(
                                            context: context,
                                            builder: (context) =>
                                                AddFoodDialog(existing: food),
                                          );
                                        },
                                  onDelete: _isSelecting
                                      ? null
                                      : () => _confirmDelete(food),
                                );

                                // Same subtree whether or not selecting, so
                                // toggling multi-select doesn't remount rows and
                                // replay their entrance; selection just disables
                                // swipe-to-delete.
                                return EntranceFade(
                                  key: ValueKey('food-entrance-${food.id}'),
                                  play: _enteredFoodIds
                                      .markAndCheckFirstTime(food.id),
                                  delay: AppMotion.staggerFor(index),
                                  child: Padding(
                                    // Applied outside the Dismissible so the margin
                                    // doesn't slide with the swipe (see
                                    // FoodListTile.defaultMargin).
                                    padding: FoodListTile.defaultMargin,
                                    child: Semantics(
                                      onDismiss: _isSelecting
                                          ? null
                                          : () => _confirmDelete(food),
                                      // Explicit, labeled actions in the screen
                                      // reader's actions menu: swipe, long-press
                                      // and the overflow menu are otherwise
                                      // invisible to TalkBack/VoiceOver users.
                                      customSemanticsActions: _isSelecting
                                          ? null
                                          : {
                                              const CustomSemanticsAction(
                                                      label: 'Select'):
                                                  () =>
                                                      _toggleSelected(food.id),
                                              const CustomSemanticsAction(
                                                  label: 'Edit'): () {
                                                _unfocusSearch();
                                                showDialog(
                                                  context: context,
                                                  builder: (context) =>
                                                      AddFoodDialog(
                                                          existing: food),
                                                );
                                              },
                                              const CustomSemanticsAction(
                                                      label: 'Delete'):
                                                  () => _confirmDelete(food),
                                            },
                                      child: Dismissible(
                                        key: ValueKey('food-swipe-${food.id}'),
                                        direction: _isSelecting
                                            ? DismissDirection.none
                                            : DismissDirection.endToStart,
                                        background:
                                            const SwipeToDeleteBackground(),
                                        confirmDismiss: _isSelecting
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
        floatingActionButton: _isSelecting
            ? null
            : PressableScale(
                child: FloatingActionButton(
                  tooltip: 'Add Food',
                  onPressed: () {
                    _unfocusSearch();
                    showDialog(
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
        tooltip: 'Cancel selection',
        onPressed: _clearSelection,
      ),
      title: Text('${validSelectedIds.length} selected'),
      actions: [
        IconButton(
          icon: Icon(allSelected ? Icons.deselect : Icons.select_all),
          tooltip: allSelected ? 'Deselect all' : 'Select all',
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
          tooltip: 'Delete selected',
          onPressed: validSelectedIds.isEmpty || _isBulkDeleting
              ? null
              : () => _confirmBulkDelete(
                    foods
                        .where((f) => validSelectedIds.contains(f.id))
                        .toList(),
                  ),
        ),
      ],
    );
  }

  Future<bool> _confirmDelete(Food food) async {
    if (_deletingFoodIds.contains(food.id)) return false;
    _unfocusSearch();
    final confirmed = await confirmDeleteFood(context, food.name);
    if (confirmed != true) return false;
    if (!mounted) return false;

    setState(() => _deletingFoodIds.add(food.id));
    try {
      final deleted =
          await ref.read(foodVaultProvider.notifier).deleteFood(food.id);
      if (!deleted && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'This food has an active trial running — end or discard that trial first.',
            ),
          ),
        );
      }
      return deleted;
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
            context, 'Couldn\'t delete "${food.name}". Please try again.',
            error: e);
      }
      return false;
    } finally {
      if (mounted) setState(() => _deletingFoodIds.remove(food.id));
    }
  }

  Future<void> _confirmBulkDelete(List<Food> foods) async {
    final count = foods.length;
    _unfocusSearch();
    final confirmed = await confirmDestructiveAction(
      context,
      title: 'Delete $count food${count == 1 ? '' : 's'}?',
      message: 'Removes the selected food${count == 1 ? '' : 's'} from your '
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              skipped.length == 1
                  ? '1 food has an active trial running — end or discard that trial first.'
                  : '${skipped.length} foods have an active trial running — end or discard that trial first.',
            ),
          ),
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

  const _NoSearchResultsView({required this.query});

  @override
  Widget build(BuildContext context) {
    return EmptyStateView(
      icon: Icons.search_off,
      illustrationAsset: 'empty_search',
      title: 'No foods found',
      body: 'Nothing in your Food Vault matches "$query" by name or category.',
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
