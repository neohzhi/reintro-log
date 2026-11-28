import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import 'dialog_action_button_style.dart';

Future<bool> _showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String cancelLabel,
  required String confirmLabel,
  Color? confirmColor,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actionsPadding: compactDialogActionsPadding,
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        FilledButton(
          style: confirmColor == null
              ? compactDialogFilledButtonStyle(context)
              : compactDialogFilledButtonStyle(context).copyWith(
                  backgroundColor: WidgetStateProperty.all(confirmColor),
                ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

/// Confirms a destructive action; the confirm button uses
/// [AppTheme.destructive] so it isn't mistaken for the safe option.
Future<bool> confirmDestructiveAction(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Delete',
  String cancelLabel = 'Cancel',
}) {
  return _showConfirmDialog(
    context,
    title: title,
    message: message,
    cancelLabel: cancelLabel,
    confirmLabel: confirmLabel,
    confirmColor: AppTheme.destructive,
  );
}

/// Confirms a non-destructive action that still deserves a pause (e.g. "Choose
/// File?"). Same compact sizing as [confirmDestructiveAction], with the primary
/// color.
Future<bool> confirmAction(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  String cancelLabel = 'Cancel',
}) {
  return _showConfirmDialog(
    context,
    title: title,
    message: message,
    cancelLabel: cancelLabel,
    confirmLabel: confirmLabel,
  );
}
