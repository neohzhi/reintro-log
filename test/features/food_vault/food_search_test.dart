import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/core/search/text_search.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/features/food_vault/application/food_search.dart';

const _grains = FoodCategory(id: 'c-grains', name: 'Grains');
const _dairy = FoodCategory(id: 'c-dairy', name: 'Dairy');
const _alt = FoodCategory(id: 'c-alt', name: 'Alternatives');
const _veg = FoodCategory(id: 'c-veg', name: 'Vegetables');

Food _food(String id, String name, FoodCategory c) => Food(
      id: id,
      name: name,
      categoryId: c.id,
      status: FoodStatus.untested,
    );

final _foods = [
  _food('1', 'White Rice', _grains),
  _food('2', 'Cheese', _dairy),
  _food('3', 'Dairy-free Milk', _alt),
  _food('4', 'Jalapeño', _veg),
  _food('5', 'Rice Cakes', _grains),
  _food('6', 'Brown Rice', _grains),
];
const _categories = [_grains, _dairy, _alt, _veg];

List<String> _names(List<Food> foods) => [for (final f in foods) f.name];

void main() {
  group('buildFoodSearchIndex', () {
    final index = buildFoodSearchIndex(_foods, _categories);

    test('an empty query returns every food in list order', () {
      expect(_names(index.search('')), _names(_foods));
    });

    test('finds foods by name, ignoring accents and punctuation', () {
      expect(_names(index.search('jalapeno')), ['Jalapeño']);
      expect(_names(index.search('dairy free')), ['Dairy-free Milk']);
    });

    test('finds foods by category name', () {
      expect(
        _names(index.search('grains')),
        ['White Rice', 'Rice Cakes', 'Brown Rice'],
      );
    });

    test('a name match ranks above a category-only match', () {
      expect(_names(index.search('dairy')), ['Dairy-free Milk', 'Cheese']);
    });

    test('names starting with the query rank first', () {
      expect(
        _names(index.search('rice')),
        ['Rice Cakes', 'White Rice', 'Brown Rice'],
      );
    });

    test('a food whose category was deleted is still searchable by name', () {
      final orphan = [_food('9', 'Orphan Bread', _veg)];
      final orphanIndex = buildFoodSearchIndex(orphan, const []);
      expect(_names(orphanIndex.search('bread')), ['Orphan Bread']);
      expect(orphanIndex.search('vegetables'), isEmpty);
    });

    test('no match returns nothing', () {
      expect(index.search('zzz'), isEmpty);
    });
  });

  group('buildCategorySearchIndex', () {
    test('matches category names, ranked', () {
      final index = buildCategorySearchIndex(_categories);
      expect(
        [for (final c in index.search('a')) c.name],
        ['Alternatives'],
      );
      expect([for (final c in index.search('veg')) c.name], ['Vegetables']);
      expect(index.search(''), _categories);
    });
  });

  group('MemoizedSearchIndex', () {
    test('reuses the index while the source lists are the same instances', () {
      final memo = MemoizedSearchIndex<Food>();
      var builds = 0;
      final foods = _foods;
      const categories = _categories;

      final a = memo.get(
        foods,
        () {
          builds++;
          return buildFoodSearchIndex(foods, categories);
        },
        sourceB: categories,
      );
      final b = memo.get(
        foods,
        () {
          builds++;
          return buildFoodSearchIndex(foods, categories);
        },
        sourceB: categories,
      );

      expect(builds, 1);
      expect(identical(a, b), isTrue);
    });

    test('rebuilds when the foods or the categories change', () {
      final memo = MemoizedSearchIndex<Food>();
      var builds = 0;
      TextSearchIndex<Food> build(List<Food> foods, List<FoodCategory> cats) =>
          memo.get(
            foods,
            () {
              builds++;
              return buildFoodSearchIndex(foods, cats);
            },
            sourceB: cats,
          );

      build(_foods, _categories);
      build([..._foods], _categories); // new list instance: foods changed
      build([..._foods], [..._categories]); // new categories instance
      expect(builds, 3);
    });
  });
}
