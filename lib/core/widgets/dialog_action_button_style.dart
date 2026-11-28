import 'package:material_ui/material_ui.dart';

/// Compact [FilledButton] style for a dialog's primary action. The global
/// filled style is a 56dp CTA, too tall beside TextButtons: three actions no
/// longer fit one row and AlertDialog stacks them vertically.
ButtonStyle compactDialogFilledButtonStyle(BuildContext context) {
  return FilledButton.styleFrom(
    minimumSize: const Size(64, 40),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  );
}

/// Tighter `actionsPadding` for compact dialogs; AlertDialog's default adds an
/// oversized gap above the actions.
const compactDialogActionsPadding = EdgeInsets.fromLTRB(20, 4, 20, 16);

/// Inline spinner replacing a dialog button's label while saving or deleting.
///
/// [semanticLabel] matters: a FilledButton takes its accessible name from its
/// child, so a bare spinner would be announced as an unlabeled disabled button.
class DialogButtonSpinner extends StatelessWidget {
  final Color? color;
  final String semanticLabel;

  const DialogButtonSpinner({
    super.key,
    required this.semanticLabel,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(
        child: SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: color ?? Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }
}
