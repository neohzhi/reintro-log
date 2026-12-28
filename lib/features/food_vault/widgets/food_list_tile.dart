import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/app_popup_menu.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/highlighted_text.dart';
import 'package:reintro_log/core/widgets/status_pill.dart';
import 'package:reintro_log/domain/entities/food.dart';

class FoodListTile extends StatelessWidget {
  final Food food;
  final String? categoryName;
  final VoidCallback onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final bool isDeleting;

  /// Multi-select mode: shows a leading checkbox and hides the overflow menu so
  /// a stray edit/delete tap can't fire.
  final bool isSelecting;
  final bool selected;
  final VoidCallback? onLongPress;

  final String? highlightQuery;

  /// Tighter than the GlassCard default (16h/8v) so more rows fit. Callers
  /// inside a Dismissible zero it and apply the inset as outer Padding, so it
  /// doesn't slide with the swipe and expose the scaffold behind.
  static const defaultMargin = EdgeInsetsDirectional.symmetric(
    horizontal: 16,
    vertical: 5,
  );
  final EdgeInsetsGeometry margin;

  const FoodListTile({
    super.key,
    required this.food,
    required this.onTap,
    this.categoryName,
    this.onEdit,
    this.onDelete,
    this.highlightQuery,
    this.isDeleting = false,
    this.margin = defaultMargin,
    this.isSelecting = false,
    this.selected = false,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Drop StatusPill below the subtitle at >= 1.4x so expanded Malay/Tamil
    // status labels never overflow the row trailing slot at 1.5x.
    final largeScale = MediaQuery.textScalerOf(context).scale(1.0) >= 1.4;
    final actionTrailing = isSelecting
        ? const SizedBox.shrink()
        : isDeleting
        ? const Padding(
            padding: EdgeInsetsDirectional.only(start: 12, end: 8),
            child: SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          )
        : (onEdit != null || onDelete != null)
        ? AppPopupMenuButton<_FoodAction>(
            tooltip: l10n.foodMoreOptionsTooltip(food.name),
            onSelected: (action) {
              switch (action) {
                case _FoodAction.edit:
                  onEdit?.call();
                case _FoodAction.delete:
                  onDelete?.call();
              }
            },
            itemBuilder: (context) => [
              if (onEdit != null)
                appMenuItem(
                  value: _FoodAction.edit,
                  label: context.l10n.commonEdit,
                  icon: Icons.edit_outlined,
                ),
              if (onEdit != null && onDelete != null) appMenuDivider,
              if (onDelete != null)
                appMenuItem(
                  value: _FoodAction.delete,
                  label: context.l10n.commonDelete,
                  icon: Icons.delete_outline,
                  destructive: true,
                ),
            ],
          )
        : const Padding(
            padding: EdgeInsetsDirectional.only(start: 4),
            child: Icon(Icons.chevron_right),
          );

    return GlassCard(
      margin: margin,
      child: ListTile(
        dense: !largeScale,
        visualDensity: largeScale
            ? VisualDensity.standard
            : VisualDensity.compact,
        leading: isSelecting
            ? Checkbox(value: selected, onChanged: (_) => onTap())
            : null,
        selected: selected,
        selectedTileColor: Theme.of(context).colorScheme.primaryContainer
            .withValues(alpha: 0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusControl),
        ),
        title: HighlightedText(
          text: food.name,
          query: highlightQuery,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: glassCardTextColor(context)),
        ),
        subtitle: (categoryName == null && !largeScale)
            ? null
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (categoryName != null)
                    HighlightedText(
                      text: categoryName!,
                      query: highlightQuery,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  if (largeScale) ...[
                    if (categoryName != null) const SizedBox(height: 6),
                    StatusPill(status: food.status),
                  ],
                ],
              ),
        trailing: largeScale
            ? (isSelecting ? null : actionTrailing)
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  StatusPill(status: food.status),
                  actionTrailing,
                ],
              ),
        onTap: onTap,
        onLongPress: onLongPress,
        minVerticalPadding: 10,
      ),
    );
  }
}

enum _FoodAction { edit, delete }
