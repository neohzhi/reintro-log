import 'package:drift/drift.dart';

import '../../../domain/entities/food.dart';
import '../../../domain/entities/food_category.dart';
import '../app_database.dart';
import '../tables/food_tables.dart';

part 'food_dao.g.dart';

@DriftAccessor(tables: [Foods, FoodCategories])
class FoodDao extends DatabaseAccessor<AppDatabase> with _$FoodDaoMixin {
  FoodDao(super.db);

  Future<List<Food>> getAllFoods() async {
    final rows =
        await (select(foods)..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
    return rows.map(_toDomain).toList();
  }

  Future<Food?> getFood(String id) async {
    final row =
        await (select(foods)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  Future<void> saveFood(Food food) =>
      into(foods).insertOnConflictUpdate(_toCompanion(food));

  Future<void> deleteFood(String id) =>
      (delete(foods)..where((t) => t.id.equals(id))).go();

  Future<List<FoodCategory>> getAllCategories() async {
    final rows = await (select(foodCategories)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    return rows.map((r) => FoodCategory(id: r.id, name: r.name)).toList();
  }

  Future<void> saveCategory(FoodCategory category) =>
      into(foodCategories).insertOnConflictUpdate(
        FoodCategoriesCompanion.insert(id: category.id, name: category.name),
      );

  Future<void> deleteCategory(String id) =>
      (delete(foodCategories)..where((t) => t.id.equals(id))).go();

  /// Not used by any provider yet: food providers are plain FutureProviders
  /// invalidated after writes. Available for adopting Drift's `.watch()` later.
  Stream<List<Food>> watchAllFoods() =>
      (select(foods)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map((rows) => rows.map(_toDomain).toList());

  Stream<List<FoodCategory>> watchAllCategories() =>
      (select(foodCategories)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch()
          .map(
            (rows) =>
                rows.map((r) => FoodCategory(id: r.id, name: r.name)).toList(),
          );

  Food _toDomain(FoodRow row) => Food(
        id: row.id,
        name: row.name,
        categoryId: row.categoryId,
        status: row.status,
      );

  FoodsCompanion _toCompanion(Food food) => FoodsCompanion.insert(
        id: food.id,
        name: food.name,
        categoryId: food.categoryId,
        status: food.status,
      );
}
