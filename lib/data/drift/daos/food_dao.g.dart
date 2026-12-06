// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_dao.dart';

// ignore_for_file: type=lint
mixin _$FoodDaoMixin on DatabaseAccessor<AppDatabase> {
  $FoodCategoriesTable get foodCategories => attachedDatabase.foodCategories;
  $FoodsTable get foods => attachedDatabase.foods;
  FoodDaoManager get managers => FoodDaoManager(this);
}

class FoodDaoManager {
  final _$FoodDaoMixin _db;
  FoodDaoManager(this._db);
  $$FoodCategoriesTableTableManager get foodCategories =>
      $$FoodCategoriesTableTableManager(
        _db.attachedDatabase,
        _db.foodCategories,
      );
  $$FoodsTableTableManager get foods =>
      $$FoodsTableTableManager(_db.attachedDatabase, _db.foods);
}
