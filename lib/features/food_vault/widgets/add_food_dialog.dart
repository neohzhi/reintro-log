import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/ui_copy.dart';
import '../../../core/utils/a11y_announce.dart';
import '../../../core/widgets/dialog_action_button_style.dart';
import '../../../core/widgets/dialog_discard_guard.dart';
import '../../../core/widgets/selectable_pill.dart';
import '../../../core/widgets/state_views.dart';
import '../../../domain/entities/food.dart';
import '../../../domain/entities/food_category.dart';
import '../application/food_vault_provider.dart';
import 'add_category_dialog.dart';
import '../../../core/widgets/app_snack_bar.dart';

/// Above this many categories the picker adds a search field.
///
/// The grid deliberately isn't capped in its own scroll view: two nested
/// vertical scrollables fight over drags, and the outer view never gets control
/// back once the inner one hits its limit.
const _searchThreshold = 8;

const _categoryErrorMessage =
    'Choose a category, or tap "New Category" to add one.';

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
  late final _nameController =
      TextEditingController(text: widget.existing?.name ?? '');
  final _nameFocusNode = FocusNode();
  late String? _selectedCategoryId = widget.existing?.categoryId;
  bool _saving = false;
  bool _showCategoryError = false;

  final _categorySearchController = TextEditingController();

  bool get _isEditing => widget.existing != null;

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
  String get discardHintMessage => 'Tap Cancel to discard this food.';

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

    return buildDiscardGuard(
      dialog: AlertDialog(
        title: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_isEditing ? 'Edit Food' : 'Add Food'),
            discardHintBanner,
          ],
        ),
        // Tapping empty space dismisses the keyboard, which can cover the
        // fields below. `translucent` lets taps still reach widgets
        // underneath.
        content: GestureDetector(
          behavior: HitTestBehavior.translucent,
          // Excluded from semantics: screen readers don't have this problem,
          // and it would add an unlabeled activation over every control.
          excludeFromSemantics: true,
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            // Dismisses focus when scrolling starts, so the cursor handle
            // doesn't linger where the field scrolled out of view.
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            // Headroom above the autofocused first field so scroll-into-view
            // doesn't clip its floating label.
            padding: const EdgeInsets.only(top: 16),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _nameController,
                    focusNode: _nameFocusNode,
                    autofocus: true,
                    decoration: const InputDecoration(
                      labelText: 'Food name',
                      hintText: 'e.g. White Rice',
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
                    'Category',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: _showCategoryError
                              ? Theme.of(context).colorScheme.error
                              : null,
                        ),
                  ),
                  const SizedBox(height: 8),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _showCategoryError
                            ? Theme.of(context).colorScheme.error
                            : Theme.of(context).colorScheme.outlineVariant,
                        width: _showCategoryError ? 1.5 : 1,
                      ),
                    ),
                    child: categoriesAsync.when(
                      loading: () => const Padding(
                        padding: EdgeInsets.symmetric(vertical: 4),
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2.5),
                        ),
                      ),
                      error: (e, st) => InlineErrorRow(
                        error: e,
                        message: 'Categories couldn\'t be loaded.',
                        onRetry: () =>
                            ref.invalidate(allFoodCategoriesProvider),
                      ),
                      data: (categories) => _CategoryPicker(
                        categories: categories,
                        selectedCategoryId: _selectedCategoryId,
                        searchController: _categorySearchController,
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
                        Icon(Icons.error_outline,
                            size: 16,
                            color: Theme.of(context).colorScheme.error),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            _categoryErrorMessage,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                          ),
                        ),
                      ],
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
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: compactDialogFilledButtonStyle(context),
            onPressed: _saving ? null : _save,
            child: _saving
                ? DialogButtonSpinner(
                    semanticLabel: _isEditing ? 'Saving' : 'Adding',
                  )
                : Text(_isEditing ? 'Save' : 'Add'),
          ),
        ],
      ),
    );
  }

  Future<void> _addCategory() async {
    final categoryId = await showDialog<String>(
      context: context,
      builder: (context) => const AddCategoryDialog(),
    );
    if (categoryId != null && mounted) {
      setState(() {
        _selectedCategoryId = categoryId;
        _showCategoryError = false;
      });
    }
  }

  String? _validateName(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Enter a food name.';

    final existingFoods = ref.read(allFoodsProvider).value;
    if (existingFoods != null) {
      final normalized = trimmed.toLowerCase();
      final isDuplicate = existingFoods.any((f) =>
          f.id != widget.existing?.id &&
          f.name.trim().toLowerCase() == normalized);
      if (isDuplicate) {
        return 'A food named "$trimmed" already exists.';
      }
    }
    return null;
  }

  Future<void> _save() async {
    final isNameValid = _formKey.currentState?.validate() ?? false;
    final categoryId = _selectedCategoryId;
    final isCategoryValid = categoryId != null;

    if (!isCategoryValid) {
      setState(() => _showCategoryError = true);
    }

    if (!isNameValid || !isCategoryValid) {
      HapticFeedback.lightImpact();
      if (!isNameValid) {
        _nameFocusNode.requestFocus();
      }
      // Input focus doesn't move a screen reader's focus off the Add/Save
      // button, and the category error has no focusable control at all, so
      // speak every current error in one announcement, in visual order.
      final nameError =
          isNameValid ? null : _validateName(_nameController.text);
      announceValidationErrors(context, [
        if (nameError != null) nameError,
        if (!isCategoryValid) _categoryErrorMessage,
      ]);
      return;
    }

    final name = _nameController.text.trim();
    setState(() => _saving = true);
    final notifier = ref.read(foodVaultProvider.notifier);

    try {
      if (_isEditing) {
        await notifier.updateFood(
          widget.existing!.copyWith(name: name, categoryId: categoryId),
        );
      } else {
        await notifier.addFood(name: name, categoryId: categoryId);
      }
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        AppSnackBar.error(context, 'Couldn\'t save "$name". Please try again.',
            error: e);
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

  const _CategoryPicker({
    required this.categories,
    required this.selectedCategoryId,
    required this.searchController,
    required this.onSelected,
    required this.onAddCategory,
  });

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No categories yet.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: onAddCategory,
                icon: const Icon(Icons.add, size: 18),
                label: const Text(UiCopy.newCategoryCta),
              ),
            ),
          ],
        ),
      );
    }

    final addChip = ActionChip(
      avatar: const Icon(Icons.add, size: 18),
      label: const Text(UiCopy.newCategoryCta),
      onPressed: onAddCategory,
    );

    if (categories.length <= _searchThreshold) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          ...categories.map(_pill),
          addChip,
        ],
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
          decoration: InputDecoration(
            isDense: true,
            prefixIcon: const Icon(Icons.search, size: 18),
            labelText: 'Search ${categories.length} categories',
            floatingLabelBehavior: FloatingLabelBehavior.never,
            labelStyle: Theme.of(context).inputDecorationTheme.hintStyle,
            border: const OutlineInputBorder(),
            suffixIcon: query.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.clear, size: 18),
                    tooltip: 'Clear search',
                    onPressed: searchController.clear,
                  ),
          ),
        ),
        const SizedBox(height: 8),
        if (filtered.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              'No categories match "$query".',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...filtered.map(_pill),
            addChip,
          ],
        ),
      ],
    );
  }

  Widget _pill(FoodCategory c) => SelectablePill(
        label: c.name,
        selected: selectedCategoryId == c.id,
        exclusive: true,
        onSelected: (_) => onSelected(c.id),
      );
}
