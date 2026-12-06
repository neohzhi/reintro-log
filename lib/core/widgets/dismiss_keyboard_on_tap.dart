import 'package:material_ui/material_ui.dart';

/// Tapping empty space unfocuses the current field, so the keyboard doesn't
/// linger over what's below it.
///
/// Hidden from the semantics tree: it's a touch convenience that would
/// otherwise add an unlabeled activation behind every control.
///
/// [behavior] is `translucent` so taps still reach the children; pass `opaque`
/// to also catch taps on empty areas of a full-screen body.
class DismissKeyboardOnTap extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final HitTestBehavior behavior;

  const DismissKeyboardOnTap({
    super.key,
    required this.child,
    this.onTap,
    this.behavior = HitTestBehavior.translucent,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: behavior,
      excludeFromSemantics: true,
      onTap: onTap ?? () => FocusScope.of(context).unfocus(),
      child: child,
    );
  }
}
