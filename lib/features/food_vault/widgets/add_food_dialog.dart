import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/a11y_announce.dart';
import 'package:reintro_log/core/widgets/button_spinner.dart';
import 'package:reintro_log/core/widgets/dialog_action_button_style.dart';
import 'package:reintro_log/core/widgets/dialog_discard_guard.dart';
import 'package:reintro_log/core/widgets/dismiss_keyboard_on_tap.dart';
import 'package:reintro_log/core/widgets/selectable_pill.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/food_vault/widgets/add_category_dialog.dart';

/// Above this many categories the picker adds a search field.
///
/// The grid deliberately isn't capped in its own scroll view: two nested
/// vertical scrollables fight over drags, and the outer view never gets control
/// back once the inner one hits its limit.
const _searchThreshold = 8;

/// Add or edit: pass [existing] to change a food's name/category in place.
/// Status is untouched here; only [TrialWorkflowNotifier] changes it when a
/// trial ends.
class AddFoodDialog extends ConsumerStatefulWidget {
  final Food? existing;

  const AddFoodDialog({super.key, this.existing});

  @override
  ConsumerState<AddFoodDialog> createState() => _AddFoodDialogState();
}

class _AddFoodDialogState extends ConsumerState<AddFoodDialog>
    with DialogDiscardGuardMixin<AddFoodDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(
    text: widget.existing?.name ?? '',
  );
  final _nameFocusNode = FocusNode();
  late String? _selectedCategoryId = widget.existing?.categoryId;
  bool _saving = false;
  bool _showCategoryError = false;
  String? _saveError;

  final _categorySearchController = TextEditingController();

  bool get _isEditing => widget.existing != null;

  @override
  bool get isBusy => _saving;

  /// True once a name was typed or a category picked. Blocks accidental
  /// dismissal only then; an untouched dialog closes on the first outside tap
  /// or back press.
  @override
  bool get hasUnsavedChanges {
    final currentName = _nameController.text.trim();
    if (_isEditing) {
      return currentName != widget.existing!.name.trim() ||
          _selectedCategoryId != widget.existing!.categoryId;
    }
    return currentName.isNotEmpty || _selectedCategoryId != null;
  }

  @override
  String get discardHintMessage => context.l10n.addFoodDiscardHint;

  @override
  void initState() {
    super.initState();
    // Only text needs a listener; category selection already calls setState.
    _nameController.addListener(_handleFieldsChanged);
    _categorySearchController.addListener(_handleFieldsChanged);
  }

  void _handleFieldsChanged() => setState(() {});

  @override
  void dispose() {
    _nameController.removeListener(_handleFieldsChanged);
    _nameController.dispose();
    _nameFocusNode.dispose();
    _categorySearchController.removeListener(_handleFieldsChanged);
    _categorySearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(allFoodCategoriesProvider);
    // Watched so the duplicate-name check below has fresh data once the list
    // loads or changes.
    ref.watch(allFoodsProvider);

    final l10n = context.l10n;
    return buildDiscardGuard(
      dialog: AlertDialog(
        title: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_isEditing ? l10n.addFoodEditTitle : l10n.addFoodTitle),
            discardHintBanner,
          ],
        ),
        content: DismissKeyboardOnTap(
          child: SingleChildScrollView(
            // Dismisses focus when scrolling starts, so the cursor handle
            // doesn't linger where the field scrolled out of view.
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            // Headroom above the autofocused first field so scroll-into-view
            // doesn't clip its floating label.
            padding: const EdgeInsetsDirectional.only(top: 16),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _nameController,
                    focusNode: _nameFocusNode,
                    enabled: !_saving,
                    autofocus: true,
                    decoration: InputDecoration(
                      labelText: l10n.addFoodNameLabel,
                      hintText: l10n.addFoodNameHint,
                    ),
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    // Blocks input past the limit (and truncates pastes), so
                    // the validator only handles empty and duplicate names.
                    maxLength: 60,
                    // Matches the top padding above so scroll-into-view
                    // doesn't re-trigger the label clipping.
                    scrollPadding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    validator: _validateName,
                    onFieldSubmitted: (_) => _save(),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.addFoodCategoryLabel,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: _showCategoryError
                          ? Theme.of(context).colorScheme.error
                          : null,
                    ),
                  ),
                  const SizedBox(height: 8),
                  AnimatedContainer(
                    duration: AppMotion.resolve(context, AppMotion.fast),
                    width: double.infinity,
                    padding: const EdgeInsetsDirectional.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppTheme.radiusControl,
                      ),
                      border: Border.all(
                        color: _showCategoryError
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.outlineVariant,
                        width: _showCategoryError ? 1.5 : 1,
                      ),
                    ),
                    child: categoriesAsync.when(
                      loading: () => const Padding(
                        padding: EdgeInsetsDirectional.symmetric(vertical: 4),
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2.5),
                        ),
                      ),
                      error: (e, st) => InlineErrorRow(
                        error: e,
                        message: l10n.addFoodCategoriesLoadError,
                        onRetry: () =>
                            ref.invalidate(allFoodCategoriesProvider),
                      ),
                      data: (categories) => _CategoryPicker(
                        categories: categories,
                        selectedCategoryId: _selectedCategoryId,
                        searchController: _categorySearchController,
                        enabled: !_saving,
                        onSelected: (id) => setState(() {
                          _selectedCategoryId = id;
                          _showCategoryError = false;
                        }),
                        onAddCategory: _addCategory,
                      ),
                    ),
                  ),
                  if (_showCategoryError) ...[
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 16,
                          color: AppTheme.destructiveText(
                            Theme.of(context).brightness,
                            highContrast: MediaQuery.highContrastOf(context),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            l10n.addFoodCategoryRequired,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: AppTheme.destructiveText(
                                    Theme.of(context).brightness,
                                    highContrast: MediaQuery.highContrastOf(
                                      context,
                                    ),
                                  ),
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (_saveError != null) ...[
                    const SizedBox(height: 10),
                    Semantics(
                      liveRegion: true,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 16,
                            color: AppTheme.destructiveText(
                              Theme.of(context).brightness,
                              highContrast: MediaQuery.highContrastOf(context),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              _saveError!,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppTheme.destructiveText(
                                      Theme.of(context).brightness,
                                      highContrast: MediaQuery.highContrastOf(
                                        context,
                                      ),
                                    ),
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        actionsPadding: compactDialogActionsPadding,
        actions: [
          TextButton(
            onPressed: _saving ? null : () => Navigator.of(context).pop(),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            style: compactDialogFilledButtonStyle(context),
            onPressed: _saving ? null : _save,
            child: _saving
                ? ButtonSpinner(
                    semanticLabel: _isEditing
                        ? l10n.commonSaving
                        : l10n.commonAdding,
                  )
                : Text(_isEditing ? l10n.commonSave : l10n.commonAdd),
          ),
        ],
      ),
    );
  }

  Future<void> _addCategory() async {
    if (_saving) return;
    final categoryId = await showDialog<String>(
      context: context,
      builder: (context) => const AddCategoryDialog(),
    );
    if (categoryId != null && mounted) {
      // Clear any active category search so the newly created chip is visible.
      _categorySearchController.clear();
      setState(() {
        _selectedCategoryId = categoryId;
        _showCategoryError = false;
      });
    }
  }

  String? _validateName(String? value) {
    final l10n = context.l10n;
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return l10n.addFoodValidationEmpty;

    final existingFoods = ref.read(allFoodsProvider).value;
    if (existingFoods != null) {
      final normalized = trimmed.toLowerCase();
      final isDuplicate = existingFoods.any(
        (f) =>
            f.id != widget.existing?.id &&
            f.name.trim().toLowerCase() == normalized,
      );
      if (isDuplicate) {
        return l10n.addFoodValidationDuplicate(trimmed);
      }
    }
    return null;
  }

  Future<void> _save() async {
    if (_saving) return;
    final isNameValid = _formKey.currentState?.validate() ?? false;
    final categoryId = _selectedCategoryId;
    final isCategoryValid = categoryId != null;

    if (!isCategoryValid) {
      setState(() => _showCategoryError = true);
    }

    if (!isNameValid || !isCategoryValid) {
      unawaited(HapticFeedback.lightImpact());
      if (!isNameValid) {
        _nameFocusNode.requestFocus();
      }
      final nameError = isNameValid
          ? null
          : _validateName(_nameController.text);
      announceValidationErrors(context, [
        ?nameError,
        if (!isCategoryValid) context.l10n.addFoodCategoryRequired,
      ]);
      return;
    }

    final name = _nameController.text.trim();
    setState(() {
      _saving = true;
      _saveError = null;
    });
    final notifier = ref.read(foodVaultProvider.notifier);

    try {
      // Enforce duplicate-name check even when allFoodsProvider was still
      // loading while the user typed.
      final existingFoods = await ref.read(allFoodsProvider.future);
      final normalized = name.toLowerCase();
      final isDuplicate = existingFoods.any(
        (f) =>
            f.id != widget.existing?.id &&
            f.name.trim().toLowerCase() == normalized,
      );
      if (isDuplicate) {
        if (mounted) {
          final msg = context.l10n.addFoodValidationDuplicate(name);
          setState(() {
            _saving = false;
            _saveError = msg;
          });
          announceValidationErrors(context, [msg]);
        }
        return;
      }

      if (_isEditing) {
        await notifier.updateFood(
          widget.existing!.copyWith(name: name, categoryId: categoryId),
        );
      } else {
        await notifier.addFood(name: name, categoryId: categoryId);
      }
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) {
        final msg = context.l10n.addFoodSaveError(name);
        setState(() {
          _saving = false;
          _saveError = msg;
        });
        announceValidationErrors(context, [msg]);
      }
    }
  }
}

/// Category selection area, adapting to the category count:
/// - none: a prompt to create the first one.
/// - up to [_searchThreshold]: the plain chip grid.
/// - more: the grid plus a search field, both inside the dialog's single scroll
///   region (see [_searchThreshold]).
class _CategoryPicker extends StatelessWidget {
  final List<FoodCategory> categories;
  final String? selectedCategoryId;
  final TextEditingController searchController;
  final ValueChanged<String> onSelected;
  final VoidCallback onAddCategory;
  final bool enabled;

  const _CategoryPicker({
    required this.categories,
    required this.selectedCategoryId,
    required this.searchController,
    required this.onSelected,
    required this.onAddCategory,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (categories.isEmpty) {
      return Padding(
        padding: const EdgeInsetsDirectional.symmetric(vertical: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.categoriesEmptyTitle,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: enabled ? onAddCategory : null,
                icon: const Icon(Icons.add, size: 18),
                label: Text(l10n.categoriesNewCta),
              ),
            ),
          ],
        ),
      );
    }

    final addChip = ActionChip(
      avatar: const Icon(Icons.add, size: 18),
      label: Text(l10n.categoriesNewCta),
      onPressed: enabled ? onAddCategory : null,
    );

    if (categories.length <= _searchThreshold) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [...categories.map(_pill), addChip],
      );
    }

    final query = searchController.text.trim().toLowerCase();
    final filtered = query.isEmpty
        ? categories
        : categories
              .where((c) => c.name.toLowerCase().contains(query))
              .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: searchController,
          enabled: enabled,
          decoration: InputDecoration(
            isDense: true,
            prefixIcon: const Icon(Icons.search, size: 18),
            labelText: l10n.addFoodSearchCategoriesCount(categories.length),
            floatingLabelBehavior: FloatingLabelBehavior.never,
            labelStyle: Theme.of(context).inputDecorationTheme.hintStyle,
            border: const OutlineInputBorder(),
            suffixIcon: query.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.clear, size: 18),
                    tooltip: l10n.commonClearSearchTooltip,
                    onPressed: searchController.clear,
                  ),
          ),
        ),
        const SizedBox(height: 8),
        if (filtered.isEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(vertical: 4),
            child: Text(
              l10n.addFoodNoCategoriesMatch(query),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [...filtered.map(_pill), addChip],
        ),
      ],
    );
  }

  Widget _pill(FoodCategory c) => SelectablePill(
    label: c.name,
    selected: selectedCategoryId == c.id,
    exclusive: true,
    onSelected: enabled ? (_) => onSelected(c.id) : null,
  );
}
