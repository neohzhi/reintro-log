import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoDialogAction;
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/dialog_action_button_style.dart';

Future<bool> _showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String cancelLabel,
  required String confirmLabel,
  bool isDestructive = false,
  Color? confirmColor,
  Color? confirmForegroundColor,
}) async {
  final platform = Theme.of(context).platform;
  final useCupertino =
      platform == TargetPlatform.iOS || platform == TargetPlatform.macOS;

  final confirmed = await showAdaptiveDialog<bool>(
    context: context,
    builder: (context) => useCupertino
        ? AlertDialog.adaptive(
            title: Text(title),
            content: Text(message),
            actions: [
              CupertinoDialogAction(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(cancelLabel),
              ),
              CupertinoDialogAction(
                isDestructiveAction: isDestructive,
                isDefaultAction: !isDestructive,
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(confirmLabel),
              ),
            ],
          )
        : AlertDialog(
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
                        foregroundColor: WidgetStateProperty.all(
                          confirmForegroundColor ?? Colors.white,
                        ),
                      ),
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(confirmLabel),
              ),
            ],
          ),
  );
  return confirmed ?? false;
}

/// Confirms a destructive action; uses a darkened destructive fill paired with
/// white text so contrast stays >= 6.4:1 (>= 8.9:1 in high contrast) across
/// both light and dark modes.
Future<bool> confirmDestructiveAction(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
  String? cancelLabel,
}) {
  final highContrast = MediaQuery.highContrastOf(context);
  final l10n = context.l10n;
  return _showConfirmDialog(
    context,
    title: title,
    message: message,
    cancelLabel: cancelLabel ?? l10n.commonCancel,
    confirmLabel: confirmLabel ?? l10n.commonDelete,
    isDestructive: true,
    confirmColor: AppTheme.destructiveText(
      Brightness.light,
      highContrast: highContrast,
    ),
    confirmForegroundColor: Colors.white,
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
  String? cancelLabel,
}) {
  return _showConfirmDialog(
    context,
    title: title,
    message: message,
    cancelLabel: cancelLabel ?? context.l10n.commonCancel,
    confirmLabel: confirmLabel,
    isDestructive: false,
  );
}
