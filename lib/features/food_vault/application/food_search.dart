import 'package:reintro_log/core/search/text_search.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';

/// Search index over foods: a food's name is the primary text and its category
/// name the secondary one (so "dairy" finds foods in the Dairy category, but
/// ranks them below foods with "dairy" in their name).
TextSearchIndex<Food> buildFoodSearchIndex(
  List<Food> foods,
  List<FoodCategory> categories,
) {
  final categoryNames = {for (final c in categories) c.id: c.name};
  return TextSearchIndex<Food>(
    foods,
    names: (food) => [food.name],
    secondaryNames: (food) {
      final category = categoryNames[food.categoryId];
      return category == null ? const [] : [category];
    },
  );
}

TextSearchIndex<FoodCategory> buildCategorySearchIndex(
  List<FoodCategory> categories,
) => TextSearchIndex<FoodCategory>(categories, names: (c) => [c.name]);

/// Rebuilds a [TextSearchIndex] only when the lists it was built from change
/// (by identity), so typing doesn't re-index on every keystroke or rebuild.
/// Providers hand out the same list instance until they are invalidated.
class MemoizedSearchIndex<T> {
  Object? _sourceA;
  Object? _sourceB;
  TextSearchIndex<T>? _index;

  TextSearchIndex<T> get(
    Object sourceA,
    TextSearchIndex<T> Function() build, {
    Object? sourceB,
  }) {
    final cached = _index;
    if (cached != null &&
        identical(_sourceA, sourceA) &&
        identical(_sourceB, sourceB)) {
      return cached;
    }
    _sourceA = sourceA;
    _sourceB = sourceB;
    return _index = build();
  }
}
