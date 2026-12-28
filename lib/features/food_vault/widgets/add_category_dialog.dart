import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/a11y_announce.dart';
import 'package:reintro_log/core/widgets/button_spinner.dart';
import 'package:reintro_log/core/widgets/dialog_action_button_style.dart';
import 'package:reintro_log/core/widgets/dialog_discard_guard.dart';
import 'package:reintro_log/core/widgets/dismiss_keyboard_on_tap.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';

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
  late final _controller = TextEditingController(
    text: widget.existing?.name ?? '',
  );
  final _focusNode = FocusNode();
  bool _saving = false;
  String? _saveError;

  bool get _isEditing => widget.existing != null;

  @override
  bool get isBusy => _saving;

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
  String get discardHintMessage => context.l10n.addCategoryDiscardHint;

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

    final l10n = context.l10n;
    return buildDiscardGuard(
      dialog: AlertDialog(
        title: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _isEditing ? l10n.addCategoryRenameTitle : l10n.categoriesNewCta,
            ),
            discardHintBanner,
          ],
        ),
        content: DismissKeyboardOnTap(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsetsDirectional.only(top: 8),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _controller,
                    focusNode: _focusNode,
                    enabled: !_saving,
                    autofocus: true,
                    decoration: InputDecoration(
                      labelText: l10n.addCategoryNameLabel,
                      hintText: l10n.addCategoryNameHint,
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
                  if (_saveError != null) ...[
                    const SizedBox(height: 8),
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

  String? _validateName(String? value) {
    final l10n = context.l10n;
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return l10n.addCategoryValidationEmpty;

    final existingCategories = ref.read(allFoodCategoriesProvider).value;
    if (existingCategories != null) {
      final normalized = trimmed.toLowerCase();
      final isDuplicate = existingCategories.any(
        (c) =>
            c.id != widget.existing?.id &&
            c.name.trim().toLowerCase() == normalized,
      );
      if (isDuplicate) {
        return l10n.addCategoryValidationDuplicate(trimmed);
      }
    }
    return null;
  }

  Future<void> _save() async {
    if (_saving) return;
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      unawaited(HapticFeedback.lightImpact());
      _focusNode.requestFocus();
      // Input focus moves to the field, but a screen reader's focus stays on
      // the Add/Save button, so speak the error explicitly.
      final error = _validateName(_controller.text);
      if (error != null) announceValidationErrors(context, [error]);
      return;
    }

    final name = _controller.text.trim();
    setState(() {
      _saving = true;
      _saveError = null;
    });
    final notifier = ref.read(foodVaultProvider.notifier);

    try {
      final existingCategories = await ref.read(
        allFoodCategoriesProvider.future,
      );
      final normalized = name.toLowerCase();
      final isDuplicate = existingCategories.any(
        (c) =>
            c.id != widget.existing?.id &&
            c.name.trim().toLowerCase() == normalized,
      );
      if (isDuplicate) {
        if (mounted) {
          final msg = context.l10n.addCategoryValidationDuplicate(name);
          setState(() {
            _saving = false;
            _saveError = msg;
          });
          announceValidationErrors(context, [msg]);
        }
        return;
      }

      if (_isEditing) {
        final updated = FoodCategory(id: widget.existing!.id, name: name);
        await notifier.updateCategory(updated);
        if (mounted) Navigator.of(context).pop(updated.id);
      } else {
        final category = await notifier.addCategory(name);
        if (mounted) Navigator.of(context).pop(category.id);
      }
    } catch (_) {
      if (mounted) {
        final msg = context.l10n.addCategorySaveError(name);
        setState(() {
          _saving = false;
          _saveError = msg;
        });
        announceValidationErrors(context, [msg]);
      }
    }
  }
}
