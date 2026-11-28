import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/repository_providers.dart';
import '../../../core/utils/id_generator.dart';
import '../../../domain/entities/food.dart';
import '../../../domain/entities/food_category.dart';
import '../../../domain/entities/trial_history.dart';

final allFoodsProvider = FutureProvider<List<Food>>((ref) {
  return ref.watch(foodRepositoryProvider).getAllFoods();
});

final allFoodCategoriesProvider = FutureProvider<List<FoodCategory>>((ref) {
  return ref.watch(foodRepositoryProvider).getAllCategories();
});

final foodHistoryProvider =
    FutureProvider.family<List<TrialHistoryEntry>, String>((ref, foodId) {
  return ref.watch(trialRepositoryProvider).getHistoryForFood(foodId);
});

final foodByIdProvider = FutureProvider.family<Food?, String>((ref, foodId) {
  return ref.watch(foodRepositoryProvider).getFood(foodId);
});

class FoodBuckets {
  final List<Food> successful;
  final List<Food> needsReview;
  final List<Food> untested;

  const FoodBuckets({
    required this.successful,
    required this.needsReview,
    required this.untested,
  });
}

/// Computed from [allFoodsProvider], never stored, so buckets can't drift from
/// each food's status.
final foodBucketsProvider = Provider<AsyncValue<FoodBuckets>>((ref) {
  return ref.watch(allFoodsProvider).whenData(
        (foods) => FoodBuckets(
          successful:
              foods.where((f) => f.status == FoodStatus.successful).toList(),
          needsReview:
              foods.where((f) => f.status == FoodStatus.needsReview).toList(),
          untested:
              foods.where((f) => f.status == FoodStatus.untested).toList(),
        ),
      );
});

class FoodVaultNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<Food> addFood({
    required String name,
    required String categoryId,
  }) async {
    final food = Food(
      id: generateId(),
      name: name,
      categoryId: categoryId,
      status: FoodStatus.untested,
    );
    await ref.read(foodRepositoryProvider).saveFood(food);
    ref.invalidate(allFoodsProvider);
    return food;
  }

  Future<FoodCategory> addCategory(String name) async {
    final category = FoodCategory(id: generateId(), name: name);
    await ref.read(foodRepositoryProvider).saveCategory(category);
    ref.invalidate(allFoodCategoriesProvider);
    return category;
  }

  /// Returns false without deleting if the food has an active trial, which
  /// would otherwise point at a missing food.
  Future<bool> deleteFood(String id) async {
    final activeTrial =
        await ref.read(trialRepositoryProvider).getActiveTrial();
    if (activeTrial != null && activeTrial.foodId == id) return false;

    await ref.read(foodRepositoryProvider).deleteFood(id);
    ref.invalidate(allFoodsProvider);
    ref.invalidate(foodByIdProvider(id));
    return true;
  }

  Future<void> updateFood(Food food) async {
    await ref.read(foodRepositoryProvider).saveFood(food);
    ref.invalidate(allFoodsProvider);
    ref.invalidate(foodByIdProvider(food.id));
  }

  Future<void> updateCategory(FoodCategory category) async {
    await ref.read(foodRepositoryProvider).saveCategory(category);
    ref.invalidate(allFoodCategoriesProvider);
  }

  /// Returns false without deleting if any food still uses the category.
  Future<bool> deleteCategory(String id) async {
    final foods = await ref.read(foodRepositoryProvider).getAllFoods();
    final inUse = foods.any((f) => f.categoryId == id);
    if (inUse) return false;

    await ref.read(foodRepositoryProvider).deleteCategory(id);
    ref.invalidate(allFoodCategoriesProvider);
    return true;
  }

  /// Bulk [deleteFood]: looks up the active trial once and invalidates
  /// providers once. Returns the ids skipped because the active trial uses
  /// them.
  Future<Set<String>> deleteFoods(Iterable<String> ids) async {
    final idList = ids.toList();
    if (idList.isEmpty) return const {};

    final activeTrial =
        await ref.read(trialRepositoryProvider).getActiveTrial();
    final foodRepository = ref.read(foodRepositoryProvider);
    final skipped = <String>{};

    for (final id in idList) {
      if (activeTrial != null && activeTrial.foodId == id) {
        skipped.add(id);
        continue;
      }
      await foodRepository.deleteFood(id);
      ref.invalidate(foodByIdProvider(id));
    }

    ref.invalidate(allFoodsProvider);
    return skipped;
  }

  /// Bulk [deleteCategory]: one food fetch for all categories. Returns the ids
  /// skipped because foods still use them.
  Future<Set<String>> deleteCategories(Iterable<String> ids) async {
    final idList = ids.toList();
    if (idList.isEmpty) return const {};

    final foods = await ref.read(foodRepositoryProvider).getAllFoods();
    final inUseCategoryIds = foods.map((f) => f.categoryId).toSet();
    final foodRepository = ref.read(foodRepositoryProvider);
    final skipped = <String>{};

    for (final id in idList) {
      if (inUseCategoryIds.contains(id)) {
        skipped.add(id);
        continue;
      }
      await foodRepository.deleteCategory(id);
    }

    ref.invalidate(allFoodCategoriesProvider);
    return skipped;
  }
}

final foodVaultProvider = NotifierProvider<FoodVaultNotifier, AsyncValue<void>>(
  FoodVaultNotifier.new,
);
