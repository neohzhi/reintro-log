import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/app/theme/app_theme.dart';

/// Drop-in [Card] replacement: an opaque fill (via [CardThemeData.color]) with
/// a crisp hairline border over [AppBackground]'s quiet gradient.
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? margin;
  final Clip clipBehavior;
  final BorderRadius? borderRadius;

  const GlassCard({
    super.key,
    required this.child,
    this.margin,
    this.clipBehavior = Clip.antiAlias,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final cardTheme = Theme.of(context).cardTheme;
    final resolvedMargin =
        margin ??
        cardTheme.margin ??
        const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    final shape = cardTheme.shape as RoundedRectangleBorder?;
    final radius =
        borderRadius ??
        shape?.borderRadius as BorderRadius? ??
        BorderRadius.circular(AppTheme.radiusCard);
    final borderSide = shape?.side ?? BorderSide.none;
    final fillColor = cardTheme.color ?? Theme.of(context).colorScheme.surface;

    return Padding(
      padding: resolvedMargin,
      child: ClipRRect(
        borderRadius: radius,
        clipBehavior: clipBehavior,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.fromBorderSide(borderSide),
            color: fillColor,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: DefaultTextStyle.merge(
              style: TextStyle(color: glassCardTextColor(context)),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// The card fill is [ColorScheme.surface], so [ColorScheme.onSurface] is
/// legible and, unlike a fixed constant, respects the Increase Contrast
/// setting.
Color glassCardTextColor(BuildContext context) =>
    Theme.of(context).colorScheme.onSurface;
