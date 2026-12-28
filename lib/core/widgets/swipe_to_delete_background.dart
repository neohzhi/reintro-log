import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/app/theme/app_theme.dart';

class SwipeToDeleteBackground extends StatelessWidget {
  final EdgeInsetsGeometry margin;

  /// Overrides the radius; null inherits the card's from [CardThemeData] so the
  /// shapes stay in sync.
  final BorderRadius? borderRadius;

  const SwipeToDeleteBackground({
    super.key,
    this.margin = EdgeInsets.zero,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final cardShape = Theme.of(context).cardTheme.shape;
    final resolvedRadius =
        borderRadius ??
        (cardShape is RoundedRectangleBorder
            ? cardShape.borderRadius as BorderRadius?
            : null) ??
        BorderRadius.circular(AppTheme.radiusHero);

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: colorScheme.errorContainer,
        borderRadius: resolvedRadius,
      ),
      alignment: AlignmentDirectional.centerEnd,
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 24),
      child: Icon(Icons.delete_outline, color: colorScheme.onErrorContainer),
    );
  }
}
