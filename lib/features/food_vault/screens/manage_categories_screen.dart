import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/utils/clears_selection_on_tab_change.dart';
import 'package:reintro_log/core/utils/debounced_search.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/dismiss_keyboard_on_tap.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/fab_scroll_clearance.dart';
import 'package:reintro_log/core/widgets/highlighted_text.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/core/widgets/swipe_to_delete_background.dart';
import 'package:reintro_log/features/food_vault/application/food_search.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/food_vault/widgets/add_category_dialog.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';

class ManageCategoriesScreen extends ConsumerStatefulWidget {
  const ManageCategoriesScreen({super.key});

  @override
  ConsumerState<ManageCategoriesScreen> createState() =>
      _ManageCategoriesScreenState();
}

class _ManageCategoriesScreenState extends ConsumerState<ManageCategoriesScreen>
    with
        ClearsSelectionOnTabChange<ManageCategoriesScreen>,
        DebouncedSearch<ManageCategoriesScreen> {
  final _deletingCategoryIds = <String>{};

  final _enteredCategoryIds = EnteredIdTracker();

  final _categoryIndex = MemoizedSearchIndex<FoodCategory>();

  final Set<String> _selectedIds = {};
  bool _isBulkDeleting = false;
  String _lastAppliedQuery = '';

  List<FoodCategory>? _lastCategories;
  String? _lastMemoQuery;
  List<FoodCategory> _memoFiltered = const [];

  void _ensureMemoized(List<FoodCategory> categories, String query) {
    if (identical(_lastCategories, categories) && _lastMemoQuery == query) {
      return;
    }
    _lastCategories = categories;
    _lastMemoQuery = query;
    _memoFiltered = query.isEmpty
        ? categories
        : _categoryIndex
              .get(categories, () => buildCategorySearchIndex(categories))
              .search(query);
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
    final categoriesAsync = ref.watch(allFoodCategoriesProvider);
    final categories = categoriesAsync.value ?? const <FoodCategory>[];
    final query = searchQuery;

    if (query != _lastAppliedQuery) {
      _lastAppliedQuery = query;
      _selectedIds.clear();
    }

    _ensureMemoized(categories, query);
    final filtered = _memoFiltered;
    final validSelectedIds = _selectedIds.intersection(
      filtered.map((c) => c.id).toSet(),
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
            : AppBar(title: const Text('Manage Categories')),
        body: categoriesAsync.when(
          loading: () => const LoadingStateView(),
          error: (e, st) => ErrorStateView(
            error: e,
            onRetry: () => ref.invalidate(allFoodCategoriesProvider),
          ),
          data: (categories) {
            if (categories.isEmpty) {
              return const EmptyStateView(
                icon: Icons.category_outlined,
                illustrationAsset: 'empty_category',
                title: 'No categories yet',
                body: 'Your categories appear here.',
              );
            }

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
                        labelText: 'Search categories',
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
                  Expanded(
                    child: filtered.isEmpty
                        ? EmptyStateView(
                            icon: Icons.search_off,
                            illustrationAsset: 'empty_search',
                            title: 'No categories found',
                            body: 'Nothing matches "$searchQuery".',
                          )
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
                              final category = filtered[index];
                              final deleting = _deletingCategoryIds.contains(
                                category.id,
                              );
                              final categoryTitleStyle = Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    fontSize:
                                        (Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.fontSize ??
                                            14) +
                                        2,
                                    fontWeight: FontWeight.w600,
                                  );
                              final selected = validSelectedIds.contains(
                                category.id,
                              );

                              final card = GlassCard(
                                margin: EdgeInsets.zero,
                                child: ListTile(
                                  dense: true,
                                  visualDensity: VisualDensity.compact,
                                  minVerticalPadding: 15,
                                  leading: isSelecting
                                      ? Checkbox(
                                          value: selected,
                                          onChanged: (_) =>
                                              _toggleSelected(category.id),
                                        )
                                      : null,
                                  selected: selected,
                                  selectedTileColor: Theme.of(context)
                                      .colorScheme
                                      .primaryContainer
                                      .withValues(alpha: 0.3),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppTheme.radiusControl,
                                    ),
                                  ),
                                  title: HighlightedText(
                                    text: category.name,
                                    query: query,
                                    style: categoryTitleStyle,
                                  ),
                                  trailing: isSelecting
                                      ? null
                                      : Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                Icons.edit_outlined,
                                              ),
                                              tooltip: 'Rename',
                                              onPressed: deleting
                                                  ? null
                                                  : () {
                                                      unfocusSearch();
                                                      showDialog<void>(
                                                        context: context,
                                                        builder: (context) =>
                                                            AddCategoryDialog(
                                                              existing:
                                                                  category,
                                                            ),
                                                      );
                                                    },
                                            ),
                                            IconButton(
                                              icon: deleting
                                                  ? const SizedBox(
                                                      height: 18,
                                                      width: 18,
                                                      child:
                                                          CircularProgressIndicator(
                                                            strokeWidth: 2,
                                                          ),
                                                    )
                                                  : const Icon(
                                                      Icons.delete_outline,
                                                    ),
                                              tooltip: 'Delete',
                                              onPressed: deleting
                                                  ? null
                                                  : () => _confirmDelete(
                                                      category.id,
                                                      category.name,
                                                    ),
                                            ),
                                          ],
                                        ),
                                  onTap: isSelecting
                                      ? () => _toggleSelected(category.id)
                                      : null,
                                  onLongPress: () =>
                                      _toggleSelected(category.id),
                                ),
                              );

                              // Same subtree whether or not selecting (see
                              // FoodVaultScreen's itemBuilder).
                              return EntranceFade(
                                key: ValueKey(
                                  'category-entrance-${category.id}',
                                ),
                                play:
                                    index < 8 &&
                                    _enteredCategoryIds.markAndCheckFirstTime(
                                      category.id,
                                    ),
                                delay: index < 8
                                    ? AppMotion.staggerFor(index)
                                    : Duration.zero,
                                child: Padding(
                                  // Applied outside the Dismissible so the card's
                                  // margin doesn't slide with the swipe and
                                  // expose the delete background through the gap.
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 6,
                                  ),
                                  child: Semantics(
                                    onDismiss: (deleting || isSelecting)
                                        ? null
                                        : () => _confirmDelete(
                                            category.id,
                                            category.name,
                                          ),
                                    // Long-press is the only way into
                                    // multi-select; expose it as a labeled
                                    // action. Rename and Delete are already
                                    // real buttons on the row.
                                    customSemanticsActions: isSelecting
                                        ? null
                                        : {
                                            const CustomSemanticsAction(
                                              label: 'Select',
                                            ): () =>
                                                _toggleSelected(category.id),
                                          },
                                    child: Dismissible(
                                      key: ValueKey(
                                        'category-swipe-${category.id}',
                                      ),
                                      direction: isSelecting
                                          ? DismissDirection.none
                                          : DismissDirection.endToStart,
                                      background:
                                          const SwipeToDeleteBackground(),
                                      confirmDismiss: isSelecting
                                          ? null
                                          : (deleting
                                                ? (_) async => false
                                                : (_) => _confirmDelete(
                                                    category.id,
                                                    category.name,
                                                  )),
                                      child: card,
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
        floatingActionButton: isSelecting
            ? null
            : FloatingActionButton(
                tooltip: UiCopy.newCategoryCta,
                onPressed: () {
                  unfocusSearch();
                  showDialog<void>(
                    context: context,
                    builder: (context) => const AddCategoryDialog(),
                  );
                },
                child: const Icon(Icons.add),
              ),
      ),
    );
  }

  AppBar _buildSelectionAppBar(
    BuildContext context,
    List<FoodCategory> categories,
    Set<String> validSelectedIds,
  ) {
    final allSelected =
        categories.isNotEmpty && validSelectedIds.length == categories.length;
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
                  ..addAll(categories.map((c) => c.id));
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
                  categories
                      .where((c) => validSelectedIds.contains(c.id))
                      .toList(),
                ),
        ),
      ],
    );
  }

  Future<bool> _confirmDelete(String categoryId, String categoryName) async {
    if (_deletingCategoryIds.contains(categoryId)) return false;
    unfocusSearch();
    final confirmed = await confirmDestructiveAction(
      context,
      title: 'Delete "$categoryName"?',
      message: 'This cannot be undone.',
    );
    if (confirmed != true) return false;
    if (!mounted) return false;

    setState(() => _deletingCategoryIds.add(categoryId));
    try {
      final deleted = await ref
          .read(foodVaultProvider.notifier)
          .deleteCategory(categoryId);

      if (!deleted) {
        if (mounted) {
          AppSnackBar.show(
            context,
            'This category still has foods in it — move or delete those first.',
          );
        }
        return false;
      }
      if (mounted) {
        try {
          final _ = await ref.refresh(allFoodCategoriesProvider.future);
        } catch (_) {}
      }
      return true;
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          'Couldn\'t delete "$categoryName". Please try again.',
          error: e,
        );
      }
      return false;
    } finally {
      if (mounted) setState(() => _deletingCategoryIds.remove(categoryId));
    }
  }

  Future<void> _confirmBulkDelete(List<FoodCategory> categories) async {
    final count = categories.length;
    unfocusSearch();
    final confirmed = await confirmDestructiveAction(
      context,
      title: 'Delete $count categor${count == 1 ? 'y' : 'ies'}?',
      message: 'This cannot be undone.',
    );
    if (confirmed != true) return;
    if (!mounted) return;

    setState(() => _isBulkDeleting = true);
    try {
      final skipped = await ref
          .read(foodVaultProvider.notifier)
          .deleteCategories(categories.map((c) => c.id));
      if (skipped.isNotEmpty && mounted) {
        AppSnackBar.show(
          context,
          skipped.length == 1
              ? '1 category still has foods in it — move or delete those first.'
              : '${skipped.length} categories still have foods in them — move or delete those first.',
        );
      }
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          'Couldn\'t delete the selected categories. Please try again.',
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
