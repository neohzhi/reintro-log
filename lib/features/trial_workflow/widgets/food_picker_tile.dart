import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/highlighted_text.dart';
import 'package:reintro_log/core/widgets/status_pill.dart';
import 'package:reintro_log/domain/entities/food.dart';

class FoodPickerTile extends StatelessWidget {
  final Food food;
  final VoidCallback onTap;

  /// Category name shown as a subtitle, so it's clear why a food matched when
  /// the search hit the category.
  final String? categoryName;

  final String? highlightQuery;

  /// True while this food's trial start is in flight: shows a spinner instead
  /// of the chevron and ignores taps so startTrial() can't fire twice.
  final bool isLoading;

  const FoodPickerTile({
    super.key,
    required this.food,
    required this.onTap,
    this.categoryName,
    this.highlightQuery,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    // Drop StatusPill below subtitle at >= 1.4x to avoid overflow at 1.5x.
    final largeScale = MediaQuery.textScalerOf(context).scale(1.0) >= 1.4;
    final indicator = isLoading
        ? const SizedBox(
            height: 16,
            width: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : const Icon(Icons.chevron_right, size: 20);

    return GlassCard(
      margin: const EdgeInsetsDirectional.symmetric(
        horizontal: 16,
        vertical: 3,
      ),
      child: ListTile(
        contentPadding: const EdgeInsetsDirectional.symmetric(
          horizontal: 14,
          vertical: 4,
        ),
        minTileHeight: 48,
        title: HighlightedText(
          text: food.name,
          query: highlightQuery,
          style: Theme.of(context).textTheme.titleSmall,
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
            ? indicator
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  StatusPill(status: food.status),
                  const SizedBox(width: 2),
                  indicator,
                ],
              ),
        onTap: isLoading ? null : onTap,
        minVerticalPadding: 10,
      ),
    );
  }
}
