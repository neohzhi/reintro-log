import 'package:drift/drift.dart';

import 'package:reintro_log/domain/entities/food.dart';

@DataClassName('FoodRow')
class Foods extends Table {
  /// App-generated id (see id_generator.dart), not autoincrement, so exported
  /// and imported ids stay stable.
  TextColumn get id => text()();

  TextColumn get name => text()();

  /// References [FoodCategories.id]. A defense-in-depth backstop: the app
  /// already refuses to delete a category in use.
  TextColumn get categoryId =>
      text().references(FoodCategories, #id, onDelete: KeyAction.restrict)();

  /// Stored as the enum name ("untested", "successful", "needsReview"), not its
  /// index, so reordering the enum can't misread old rows.
  TextColumn get status =>
      text().map(const EnumNameConverter(FoodStatus.values))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FoodCategoryRow')
class FoodCategories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  @override
  Set<Column> get primaryKey => {id};
}
