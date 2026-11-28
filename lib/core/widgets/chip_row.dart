import 'package:material_ui/material_ui.dart';

/// A horizontally scrolling row of chips that sizes itself to its tallest chip.
/// A fixed height clips chips at large text sizes; rows this short can build
/// every chip up front.
class ChipRow extends StatelessWidget {
  final List<Widget> children;
  final double spacing;

  const ChipRow({super.key, required this.children, this.spacing = 8});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) SizedBox(width: spacing),
            children[i],
          ],
        ],
      ),
    );
  }
}
