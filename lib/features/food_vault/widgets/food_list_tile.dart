import 'package:material_ui/material_ui.dart';

import '../../../domain/entities/food.dart';
import '../../../core/widgets/app_popup_menu.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/highlighted_text.dart';
import '../../../core/widgets/status_pill.dart';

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
  static const defaultMargin =
      EdgeInsets.symmetric(horizontal: 16, vertical: 5);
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
    return GlassCard(
      margin: margin,
      child: ListTile(
        dense: true,
        visualDensity: VisualDensity.compact,
        leading: isSelecting
            ? Checkbox(
                value: selected,
                onChanged: (_) => onTap(),
              )
            : null,
        selected: selected,
        selectedTileColor: Theme.of(context)
            .colorScheme
            .primaryContainer
            .withValues(alpha: 0.3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: HighlightedText(
          text: food.name,
          query: highlightQuery,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: glassCardTextColor(context),
              ),
        ),
        subtitle: categoryName == null
            ? null
            : HighlightedText(
                text: categoryName!,
                query: highlightQuery,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            StatusPill(status: food.status),
            if (isSelecting)
              const SizedBox.shrink()
            else if (isDeleting)
              const Padding(
                padding: EdgeInsets.only(left: 12, right: 8),
                child: SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            else if (onEdit != null || onDelete != null)
              AppPopupMenuButton<_FoodAction>(
                tooltip: 'More options for ${food.name}',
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
                      label: 'Edit',
                      icon: Icons.edit_outlined,
                    ),
                  if (onEdit != null && onDelete != null) appMenuDivider,
                  if (onDelete != null)
                    appMenuItem(
                      value: _FoodAction.delete,
                      label: 'Delete',
                      icon: Icons.delete_outline,
                      destructive: true,
                    ),
                ],
              )
            else
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Icon(Icons.chevron_right),
              ),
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
