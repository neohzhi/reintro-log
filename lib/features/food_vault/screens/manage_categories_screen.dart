import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/clears_selection_on_tab_change.dart';
import 'package:reintro_log/core/utils/debounced_search.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/dismiss_keyboard_on_tap.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/fab_scroll_clearance.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/highlighted_text.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/core/widgets/swipe_to_delete_background.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/features/food_vault/application/food_search.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/food_vault/widgets/add_category_dialog.dart';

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

    final l10n = context.l10n;
    return PopScope(
      canPop: !isSelecting,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && isSelecting) _clearSelection();
      },
      child: Scaffold(
        appBar: isSelecting
            ? _buildSelectionAppBar(context, filtered, validSelectedIds)
            : AppBar(title: Text(l10n.categoriesTitle)),
        body: categoriesAsync.when(
          loading: () => const LoadingStateView(),
          error: (e, st) => ErrorStateView(
            error: e,
            onRetry: () => ref.invalidate(allFoodCategoriesProvider),
          ),
          data: (categories) {
            if (categories.isEmpty) {
              return EmptyStateView(
                icon: Icons.category_outlined,
                illustrationAsset: 'empty_category',
                title: l10n.categoriesEmptyTitle,
                body: l10n.categoriesEmptyBody,
              );
            }

            return DismissKeyboardOnTap(
              behavior: HitTestBehavior.opaque,
              onTap: unfocusSearch,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      16,
                      12,
                      16,
                      4,
                    ),
                    child: TextField(
                      controller: searchController,
                      focusNode: searchFocusNode,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        labelText: l10n.categoriesSearchHint,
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
                  Expanded(
                    child: filtered.isEmpty
                        ? EmptyStateView(
                            icon: Icons.search_off,
                            illustrationAsset: 'empty_search',
                            title: l10n.categoriesNoSearchTitle,
                            body: l10n.categoriesNoSearchBody(searchQuery),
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
                                              tooltip: l10n.commonRename,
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
                                              tooltip: l10n.commonDelete,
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
                                            CustomSemanticsAction(
                                              label: l10n.commonSelect,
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
                tooltip: l10n.categoriesNewCta,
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
    final l10n = context.l10n;
    final allSelected =
        categories.isNotEmpty && validSelectedIds.length == categories.length;
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.close),
        tooltip: l10n.commonCancelSelectionTooltip,
        onPressed: _clearSelection,
      ),
      title: Text(l10n.commonSelectedCountTitle(validSelectedIds.length)),
      actions: [
        IconButton(
          icon: Icon(allSelected ? Icons.deselect : Icons.select_all),
          tooltip: allSelected
              ? l10n.commonDeselectAllTooltip
              : l10n.commonSelectAllTooltip,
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
          tooltip: l10n.commonDeleteSelectedTooltip,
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
    final l10n = context.l10n;
    unfocusSearch();
    final confirmed = await confirmDestructiveAction(
      context,
      title: l10n.categoryDeleteConfirmTitle(categoryName),
      message: l10n.categoryDeleteConfirmMessage,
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
          AppSnackBar.show(context, context.l10n.categoryDeleteInUse);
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
          context.l10n.categoryDeleteError(categoryName),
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
    final l10n = context.l10n;
    unfocusSearch();
    final confirmed = await confirmDestructiveAction(
      context,
      title: l10n.categoryBulkDeleteConfirmTitle(count),
      message: l10n.categoryDeleteConfirmMessage,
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
          context.l10n.categoryBulkDeleteSkipped(skipped.length),
        );
      }
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          context.l10n.categoryBulkDeleteError,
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
