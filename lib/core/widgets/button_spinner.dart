import 'package:material_ui/material_ui.dart';

/// Inline spinner that replaces a button's label while it works.
///
/// [semanticLabel] matters: a button takes its accessible name from its child,
/// so a bare spinner is announced as an unlabeled disabled button. The colour
/// is primary because the disabled button behind it is pale grey, where
/// `onPrimary` all but vanishes.
class ButtonSpinner extends StatelessWidget {
  final String semanticLabel;
  final double size;
  final double strokeWidth;

  const ButtonSpinner({
    super.key,
    required this.semanticLabel,
    this.size = 16,
    this.strokeWidth = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(
        child: SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator.adaptive(
            strokeWidth: strokeWidth,
            valueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
