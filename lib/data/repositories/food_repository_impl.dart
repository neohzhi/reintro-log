import '../../domain/entities/food.dart';
import '../../domain/entities/food_category.dart';
import '../../domain/repositories/food_repository.dart';
import '../drift/daos/food_dao.dart';

class FoodRepositoryImpl implements FoodRepository {
  final FoodDao _dao;

  FoodRepositoryImpl(this._dao);

  @override
  Future<List<Food>> getAllFoods() => _dao.getAllFoods();

  @override
  Future<Food?> getFood(String id) => _dao.getFood(id);

  @override
  Future<void> saveFood(Food food) => _dao.saveFood(food);

  @override
  Future<void> deleteFood(String id) => _dao.deleteFood(id);

  @override
  Future<List<FoodCategory>> getAllCategories() => _dao.getAllCategories();

  @override
  Future<void> saveCategory(FoodCategory category) =>
      _dao.saveCategory(category);

  @override
  Future<void> deleteCategory(String id) => _dao.deleteCategory(id);
}
