import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/ui_copy.dart';
import '../../../core/utils/a11y_announce.dart';
import '../../../core/widgets/dialog_action_button_style.dart';
import '../../../core/widgets/dialog_discard_guard.dart';
import '../../../domain/entities/food_category.dart';
import '../application/food_vault_provider.dart';
import '../../../core/widgets/app_snack_bar.dart';

/// Add or rename: pass [existing] to edit in place. Pops with the category id,
/// or null if cancelled.
class AddCategoryDialog extends ConsumerStatefulWidget {
  final FoodCategory? existing;

  const AddCategoryDialog({super.key, this.existing});

  @override
  ConsumerState<AddCategoryDialog> createState() => _AddCategoryDialogState();
}

class _AddCategoryDialogState extends ConsumerState<AddCategoryDialog>
    with DialogDiscardGuardMixin<AddCategoryDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _controller =
      TextEditingController(text: widget.existing?.name ?? '');
  final _focusNode = FocusNode();
  bool _saving = false;

  bool get _isEditing => widget.existing != null;

  /// True once the person typed something different from the initial value.
  /// Blocks accidental dismissal only then; an untouched dialog closes on the
  /// first outside tap or back press.
  @override
  bool get hasUnsavedChanges {
    final currentName = _controller.text.trim();
    if (_isEditing) return currentName != widget.existing!.name.trim();
    return currentName.isNotEmpty;
  }

  @override
  String get discardHintMessage => 'Tap Cancel to discard this category.';

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleFieldsChanged);
  }

  void _handleFieldsChanged() => setState(() {});

  @override
  void dispose() {
    _controller.removeListener(_handleFieldsChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watched so the duplicate-name check below has fresh data once the list
    // loads or changes.
    ref.watch(allFoodCategoriesProvider);

    return buildDiscardGuard(
      dialog: AlertDialog(
        title: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_isEditing ? 'Rename Category' : UiCopy.newCategoryCta),
            discardHintBanner,
          ],
        ),
        // Tapping empty space dismisses the keyboard without closing the
        // dialog.
        content: GestureDetector(
          behavior: HitTestBehavior.translucent,
          // Excluded from semantics: it would be an unlabeled tap target over
          // the field for screen readers.
          excludeFromSemantics: true,
          onTap: () => FocusScope.of(context).unfocus(),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _controller,
                  focusNode: _focusNode,
                  autofocus: true,
                  decoration: const InputDecoration(
                    labelText: 'Category name',
                    hintText: 'e.g. Nightshades',
                  ),
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.done,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  // Blocks input past the limit (and truncates pastes), so
                  // the validator only handles empty and duplicate names.
                  maxLength: 40,
                  validator: _validateName,
                  onFieldSubmitted: (_) => _save(),
                ),
              ],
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

  String? _validateName(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Enter a category name.';

    final existingCategories = ref.read(allFoodCategoriesProvider).value;
    if (existingCategories != null) {
      final normalized = trimmed.toLowerCase();
      final isDuplicate = existingCategories.any((c) =>
          c.id != widget.existing?.id &&
          c.name.trim().toLowerCase() == normalized);
      if (isDuplicate) {
        return 'A category named "$trimmed" already exists.';
      }
    }
    return null;
  }

  Future<void> _save() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      HapticFeedback.lightImpact();
      _focusNode.requestFocus();
      // Input focus moves to the field, but a screen reader's focus stays on
      // the Add/Save button, so speak the error explicitly.
      final error = _validateName(_controller.text);
      if (error != null) announceValidationErrors(context, [error]);
      return;
    }

    final name = _controller.text.trim();
    setState(() => _saving = true);
    final notifier = ref.read(foodVaultProvider.notifier);

    try {
      if (_isEditing) {
        final updated = FoodCategory(id: widget.existing!.id, name: name);
        await notifier.updateCategory(updated);
        if (mounted) Navigator.of(context).pop(updated.id);
      } else {
        final category = await notifier.addCategory(name);
        if (mounted) Navigator.of(context).pop(category.id);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        AppSnackBar.error(context, 'Couldn\'t save "$name". Please try again.',
            error: e);
      }
    }
  }
}
