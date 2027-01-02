import 'dart:async' show unawaited;
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';

/// A single selectable item for [AppSelectField].
class AppSelectOption<T> {
  final T value;
  final String label;

  const AppSelectOption({required this.value, required this.label});
}

/// Reusable, accessible selection field that matches the app's
/// `InputDecorationTheme` and opens an opaque, high-contrast-aware,
/// Reduced Motion-aware modal list dialog.
///
/// Unlike Material's `DropdownButtonFormField`, this avoids fixed 48dp item
/// heights that clip large text, renders an explicit border in High Contrast
/// mode, and unfocuses active text fields before opening so the menu never
/// drifts while the keyboard animates away.
class AppSelectField<T> extends StatelessWidget {
  final String labelText;
  final String? hintText;
  final String? dialogTitle;
  final T? value;
  final List<AppSelectOption<T>> options;
  final ValueChanged<T>? onChanged;
  final bool enabled;
  final String? errorText;

  const AppSelectField({
    super.key,
    required this.labelText,
    this.hintText,
    this.dialogTitle,
    required this.value,
    required this.options,
    required this.onChanged,
    this.enabled = true,
    this.errorText,
  });

  AppSelectOption<T>? get _selectedOption {
    if (value == null) return null;
    for (final option in options) {
      if (option.value == value) return option;
    }
    return null;
  }

  Future<void> _openDialog(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final duration = AppMotion.resolve(context, AppMotion.fast);

    final picked = await showGeneralDialog<T>(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black54,
      transitionDuration: duration,
      pageBuilder: (dialogContext, _, _) => _AppSelectDialog<T>(
        title: dialogTitle ?? labelText,
        selectedValue: value,
        options: options,
      ),
      transitionBuilder: (context, animation, _, child) {
        if (disableAnimations) return child;
        return FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: AppMotion.entranceCurve,
            reverseCurve: AppMotion.exitCurve,
          ),
          child: child,
        );
      },
    );

    if (picked != null) {
      onChanged?.call(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isEnabled = enabled && onChanged != null;
    final selected = _selectedOption;

    return Semantics(
      button: true,
      enabled: isEnabled,
      label: labelText,
      value: selected?.label ?? hintText,
      onTap: isEnabled ? () => _openDialog(context) : null,
      child: ExcludeSemantics(
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: isEnabled ? () => _openDialog(context) : null,
            child: InputDecorator(
              isEmpty: selected == null,
              decoration: InputDecoration(
                labelText: labelText,
                hintText: hintText,
                errorText: errorText,
                enabled: isEnabled,
                suffixIcon: Icon(
                  Icons.arrow_drop_down,
                  color: isEnabled
                      ? colorScheme.onSurfaceVariant
                      : colorScheme.onSurface.withValues(alpha: 0.38),
                ),
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 24),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    selected?.label ?? '',
                    style: textTheme.bodyLarge?.copyWith(
                      color: isEnabled
                          ? colorScheme.onSurface
                          : colorScheme.onSurface.withValues(alpha: 0.38),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppSelectDialog<T> extends StatelessWidget {
  final String title;
  final T? selectedValue;
  final List<AppSelectOption<T>> options;

  const _AppSelectDialog({
    required this.title,
    required this.selectedValue,
    required this.options,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final highContrast = MediaQuery.highContrastOf(context);
    final screenHeight = MediaQuery.sizeOf(context).height;
    final verticalInset = screenHeight < 420 ? 12.0 : 24.0;
    final maxDialogHeight = math.min(screenHeight - verticalInset * 2, 480.0);

    final borderSide = highContrast
        ? BorderSide(color: colorScheme.outline, width: 1.5)
        : theme.brightness == Brightness.dark
        ? BorderSide(color: Colors.white.withValues(alpha: 0.12))
        : BorderSide(color: colorScheme.outlineVariant.withValues(alpha: 0.6));

    return Dialog(
      backgroundColor: Color.alphaBlend(
        colorScheme.primary.withValues(alpha: 0.04),
        colorScheme.surface,
      ),
      surfaceTintColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: 24,
        vertical: verticalInset,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: borderSide,
      ),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 420, maxHeight: maxDialogHeight),
        child: CustomScrollView(
          shrinkWrap: true,
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      20,
                      20,
                      20,
                      12,
                    ),
                    child: SemanticHeading(
                      child: Text(title, style: textTheme.titleLarge),
                    ),
                  ),
                  const Divider(height: 1),
                ],
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              sliver: SliverList.builder(
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options[index];
                  final isSelected = option.value == selectedValue;
                  return ListTile(
                    minTileHeight: 48,
                    contentPadding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 20,
                      vertical: 4,
                    ),
                    selected: isSelected,
                    selectedTileColor: colorScheme.primaryContainer.withValues(
                      alpha: 0.35,
                    ),
                    shape: const RoundedRectangleBorder(),
                    title: Text(
                      option.label,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w400,
                        color: isSelected
                            ? colorScheme.primary
                            : colorScheme.onSurface,
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(Icons.check, color: colorScheme.primary)
                        : null,
                    onTap: () {
                      unawaited(HapticFeedback.selectionClick());
                      Navigator.of(context).pop(option.value);
                    },
                  );
                },
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        style: TextButton.styleFrom(
                          minimumSize: const Size(64, 48),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(context.l10n.commonCancel),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
