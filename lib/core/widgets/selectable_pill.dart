import 'package:material_ui/material_ui.dart';

/// Look shared by [SelectablePill] and [ActionPill], so action chips sit
/// visually with selection chips.
class _PillStyle {
  final TextStyle? labelStyle;
  final Color backgroundColor;
  final Color selectedColor;
  final BorderSide side;
  final EdgeInsetsGeometry padding;
  final VisualDensity density;

  static const OutlinedBorder shape = StadiumBorder();

  _PillStyle(
    BuildContext context, {
    required bool selected,
    EdgeInsetsGeometry? padding,
    VisualDensity? visualDensity,
  })  : labelStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
              color: selected
                  ? Theme.of(context).colorScheme.onPrimaryContainer
                  : Theme.of(context).colorScheme.onSurface,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            ),
        backgroundColor = Color.alphaBlend(
          Theme.of(context).colorScheme.primary.withValues(alpha: 0.06),
          Theme.of(context).colorScheme.surface.withValues(alpha: 0.6),
        ),
        selectedColor = Theme.of(context).colorScheme.primaryContainer,
        side = BorderSide(
          color: selected
              ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.45)
              : Theme.of(context).colorScheme.outlineVariant,
          width: selected ? 1.2 : 1,
        ),
        padding =
            padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        density = visualDensity ?? VisualDensity.comfortable;
}

class SelectablePill extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final bool exclusive;
  final EdgeInsetsGeometry? padding;
  final VisualDensity? visualDensity;

  const SelectablePill({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
    this.exclusive = false,
    this.padding,
    this.visualDensity,
  });

  @override
  Widget build(BuildContext context) {
    final style = _PillStyle(
      context,
      selected: selected,
      padding: padding,
      visualDensity: visualDensity,
    );

    return exclusive
        ? ChoiceChip(
            label: Text(label),
            selected: selected,
            onSelected: onSelected,
            showCheckmark: false,
            backgroundColor: style.backgroundColor,
            selectedColor: style.selectedColor,
            side: style.side,
            shape: _PillStyle.shape,
            labelStyle: style.labelStyle,
            padding: style.padding,
            visualDensity: style.density,
            elevation: 0,
            pressElevation: 1,
          )
        : FilterChip(
            label: Text(label),
            selected: selected,
            onSelected: onSelected,
            showCheckmark: false,
            backgroundColor: style.backgroundColor,
            selectedColor: style.selectedColor,
            side: style.side,
            shape: _PillStyle.shape,
            labelStyle: style.labelStyle,
            padding: style.padding,
            visualDensity: style.density,
            elevation: 0,
            pressElevation: 1,
          );
  }
}

/// A pill that performs an action rather than toggling a choice ("4 more",
/// "Show less"). Styled like an unselected [SelectablePill], plus an icon so it
/// reads as a control.
class ActionPill extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final EdgeInsetsGeometry? padding;
  final VisualDensity? visualDensity;

  const ActionPill({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.padding,
    this.visualDensity,
  });

  @override
  Widget build(BuildContext context) {
    final style = _PillStyle(
      context,
      selected: false,
      padding: padding,
      visualDensity: visualDensity,
    );
    return ActionChip(
      avatar: Icon(
        icon,
        size: 18,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      label: Text(label),
      onPressed: onPressed,
      backgroundColor: style.backgroundColor,
      side: style.side,
      shape: _PillStyle.shape,
      labelStyle: style.labelStyle,
      padding: style.padding,
      visualDensity: style.density,
      elevation: 0,
      pressElevation: 1,
    );
  }
}
