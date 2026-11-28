import 'package:material_ui/material_ui.dart';

/// Marks [child] as a heading for screen readers so TalkBack and VoiceOver
/// users can jump between sections (heading navigation / rotor).
///
/// Do not use inside a [MergeSemantics] or a tappable row: the heading flag
/// would be merged into the control and lose its meaning.
class SemanticHeading extends StatelessWidget {
  final Widget child;

  const SemanticHeading({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Semantics(header: true, child: child);
  }
}
