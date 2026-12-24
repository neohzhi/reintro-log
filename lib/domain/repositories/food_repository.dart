import '../entities/food.dart';
import '../entities/food_category.dart';

abstract class FoodRepository {
  Future<List<Food>> getAllFoods();
  Future<Food?> getFood(String id);
  Future<void> saveFood(Food food);
  Future<void> deleteFood(String id);

  Future<List<FoodCategory>> getAllCategories();
  Future<void> saveCategory(FoodCategory category);
  Future<void> deleteCategory(String id);
}
