import 'package:material_ui/material_ui.dart';

import '../../../domain/entities/food.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/highlighted_text.dart';
import '../../../core/widgets/status_pill.dart';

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
    return GlassCard(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      child: ListTile(
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
        visualDensity: VisualDensity.compact,
        title: HighlightedText(
          text: food.name,
          query: highlightQuery,
          style: Theme.of(context).textTheme.titleSmall,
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
            const SizedBox(width: 2),
            if (isLoading)
              const SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else
              const Icon(Icons.chevron_right, size: 20),
          ],
        ),
        onTap: isLoading ? null : onTap,
        minVerticalPadding: 10, // still a comfortable tap target
      ),
    );
  }
}
