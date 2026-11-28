import 'package:material_ui/material_ui.dart';

/// Drop-in [Card] replacement: an opaque fill (via [CardThemeData.color]) with
/// a soft shadow over [AppBackground]'s gradient.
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
    final resolvedMargin = margin ??
        cardTheme.margin ??
        const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    final shape = cardTheme.shape as RoundedRectangleBorder?;
    final radius = borderRadius ??
        shape?.borderRadius as BorderRadius? ??
        BorderRadius.circular(20);
    final borderSide = shape?.side ?? BorderSide.none;
    final fillColor = cardTheme.color ?? Theme.of(context).colorScheme.surface;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: resolvedMargin,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.12 : 0.05),
            blurRadius: 26,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.07 : 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        clipBehavior: clipBehavior,
        child: Container(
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
