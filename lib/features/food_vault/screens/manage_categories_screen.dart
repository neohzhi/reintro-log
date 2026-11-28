import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/animation/motion.dart';
import '../../../core/constants/ui_copy.dart';
import '../../../core/utils/clears_selection_on_tab_change.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/fab_scroll_clearance.dart';
import '../../../core/widgets/highlighted_text.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/swipe_to_delete_background.dart';
import '../application/food_search.dart';
import '../application/food_vault_provider.dart';
import '../widgets/add_category_dialog.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../domain/entities/food_category.dart';
import '../../../core/widgets/app_snack_bar.dart';

class ManageCategoriesScreen extends ConsumerStatefulWidget {
  const ManageCategoriesScreen({super.key});

  @override
  ConsumerState<ManageCategoriesScreen> createState() =>
      _ManageCategoriesScreenState();
}

class _ManageCategoriesScreenState extends ConsumerState<ManageCategoriesScreen>
    with ClearsSelectionOnTabChange<ManageCategoriesScreen> {
  static const _debounceDuration = Duration(milliseconds: 300);

  final _deletingCategoryIds = <String>{};

  // Prevents already-visible rows from replaying their entrance animation on
  // unrelated rebuilds.
  final _enteredCategoryIds = EnteredIdTracker();

  final _searchController = TextEditingController();

  /// Owned explicitly so dialogs and deletes can unfocus it first; otherwise
  /// the keyboard can stay open behind a dialog, or the field can keep focus
  /// after its screen scrolls away.
  final _searchFocusNode = FocusNode();

  /// Current text; drives the clear button without lagging behind the keyboard.
  String _rawQuery = '';

  /// Debounced text the list is filtered against, avoiding a re-filter per
  /// keystroke.
  String _debouncedQuery = '';

  Timer? _debounceTimer;

  final _categoryIndex = MemoizedSearchIndex<FoodCategory>();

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
    final categoriesAsync = ref.watch(allFoodCategoriesProvider);
    final categories = categoriesAsync.value ?? const <FoodCategory>[];
    final validSelectedIds =
        _selectedIds.intersection(categories.map((c) => c.id).toSet());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PopScope(
      canPop: !_isSelecting,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _isSelecting) _clearSelection();
      },
      child: Scaffold(
        appBar: _isSelecting
            ? _buildSelectionAppBar(context, categories, validSelectedIds)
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

            final query = _debouncedQuery.trim();
            final filtered = query.isEmpty
                ? categories
                : _categoryIndex
                    .get(categories, () => buildCategorySearchIndex(categories))
                    .search(query);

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
                        labelText: 'Search categories',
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
                  Expanded(
                    child: filtered.isEmpty
                        ? EmptyStateView(
                            icon: Icons.search_off,
                            illustrationAsset: 'empty_search',
                            title: 'No categories found',
                            body:
                                'Nothing matches "${_debouncedQuery.trim()}".',
                          )
                        : ListView.builder(
                            key: ValueKey(isDark),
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
                              final deleting =
                                  _deletingCategoryIds.contains(category.id);
                              final categoryTitleStyle = Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    fontSize: (Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.fontSize ??
                                            14) +
                                        2,
                                    fontWeight: FontWeight.w600,
                                  );
                              final selected =
                                  validSelectedIds.contains(category.id);

                              final card = GlassCard(
                                margin: EdgeInsets.zero,
                                child: ListTile(
                                  dense: true,
                                  visualDensity: VisualDensity.compact,
                                  minVerticalPadding: 15,
                                  leading: _isSelecting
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
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  title: HighlightedText(
                                    text: category.name,
                                    query: query,
                                    style: categoryTitleStyle,
                                  ),
                                  trailing: _isSelecting
                                      ? null
                                      : Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                  Icons.edit_outlined),
                                              tooltip: 'Rename',
                                              onPressed: deleting
                                                  ? null
                                                  : () {
                                                      _unfocusSearch();
                                                      showDialog(
                                                        context: context,
                                                        builder: (context) =>
                                                            AddCategoryDialog(
                                                                existing:
                                                                    category),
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
                                                              strokeWidth: 2),
                                                    )
                                                  : const Icon(
                                                      Icons.delete_outline),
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
                                  onTap: _isSelecting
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
                                    'category-entrance-${category.id}'),
                                play: _enteredCategoryIds
                                    .markAndCheckFirstTime(category.id),
                                delay: AppMotion.staggerFor(index),
                                child: Padding(
                                  // Applied outside the Dismissible so the card's
                                  // margin doesn't slide with the swipe and
                                  // expose the delete background through the gap.
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 6),
                                  child: Semantics(
                                    onDismiss: (deleting || _isSelecting)
                                        ? null
                                        : () => _confirmDelete(
                                            category.id, category.name),
                                    // Long-press is the only way into
                                    // multi-select; expose it as a labeled
                                    // action. Rename and Delete are already
                                    // real buttons on the row.
                                    customSemanticsActions: _isSelecting
                                        ? null
                                        : {
                                            const CustomSemanticsAction(
                                                label:
                                                    'Select'): () =>
                                                _toggleSelected(category.id),
                                          },
                                    child: Dismissible(
                                      key: ValueKey(
                                          'category-swipe-${category.id}'),
                                      direction: _isSelecting
                                          ? DismissDirection.none
                                          : DismissDirection.endToStart,
                                      background:
                                          const SwipeToDeleteBackground(),
                                      confirmDismiss: _isSelecting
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
        floatingActionButton: _isSelecting
            ? null
            : FloatingActionButton(
                tooltip: UiCopy.newCategoryCta,
                onPressed: () {
                  _unfocusSearch();
                  showDialog(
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
          tooltip: 'Delete selected',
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

  Future<bool> _confirmDelete(
    String categoryId,
    String categoryName,
  ) async {
    if (_deletingCategoryIds.contains(categoryId)) return false;
    _unfocusSearch();
    final confirmed = await confirmDestructiveAction(
      context,
      title: 'Delete "$categoryName"?',
      message: 'This cannot be undone.',
    );
    if (confirmed != true) return false;
    if (!mounted) return false;

    setState(() => _deletingCategoryIds.add(categoryId));
    try {
      final deleted =
          await ref.read(foodVaultProvider.notifier).deleteCategory(categoryId);

      if (!deleted && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'This category still has foods in it — move or delete those first.',
            ),
          ),
        );
      }
      return deleted;
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
            context, 'Couldn\'t delete "$categoryName". Please try again.',
            error: e);
      }
      return false;
    } finally {
      if (mounted) setState(() => _deletingCategoryIds.remove(categoryId));
    }
  }

  Future<void> _confirmBulkDelete(List<FoodCategory> categories) async {
    final count = categories.length;
    _unfocusSearch();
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              skipped.length == 1
                  ? '1 category still has foods in it — move or delete those first.'
                  : '${skipped.length} categories still have foods in them — move or delete those first.',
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
