import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/utils/id_generator.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';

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

class FoodVaultNotifier extends Notifier<AsyncValue<void>> {
  final Map<String, Future<FoodCategory>> _inFlightCategories = {};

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

  /// Returns the existing category matching [name] (case/whitespace
  /// insensitive) or creates it, deduplicating concurrent calls for the same
  /// normalized name so rapid taps never insert duplicate categories.
  Future<FoodCategory> getOrCreateCategory(String name) {
    final normalized = name.trim().toLowerCase();
    final existingFuture = _inFlightCategories[normalized];
    if (existingFuture != null) return existingFuture;

    final future = () async {
      final repo = ref.read(foodRepositoryProvider);
      final categories = await repo.getAllCategories();
      for (final c in categories) {
        if (c.name.trim().toLowerCase() == normalized) return c;
      }
      final category = FoodCategory(id: generateId(), name: name.trim());
      await repo.saveCategory(category);
      if (ref.mounted) ref.invalidate(allFoodCategoriesProvider);
      return category;
    }();

    _inFlightCategories[normalized] = future;
    return future.whenComplete(() {
      if (identical(_inFlightCategories[normalized], future)) {
        _inFlightCategories.remove(normalized);
      }
    });
  }

  /// Returns false without deleting if the food has an active trial, which
  /// would otherwise point at a missing food.
  Future<bool> deleteFood(String id) async {
    final activeTrial = await ref
        .read(trialRepositoryProvider)
        .getActiveTrial();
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

  /// Bulk [deleteFood]: runs atomically in one transaction, looks up the active
  /// trial once, and invalidates providers once (even on error). Returns the
  /// ids skipped because the active trial uses them.
  Future<Set<String>> deleteFoods(Iterable<String> ids) async {
    final idList = ids.toList();
    if (idList.isEmpty) return const {};

    final foodRepository = ref.read(foodRepositoryProvider);
    final trialRepository = ref.read(trialRepositoryProvider);
    final runInTransaction = ref.read(transactionRunnerProvider);
    final skipped = <String>{};
    final deletedIds = <String>[];

    try {
      await runInTransaction(() async {
        final activeTrial = await trialRepository.getActiveTrial();
        for (final id in idList) {
          if (activeTrial != null && activeTrial.foodId == id) {
            skipped.add(id);
            continue;
          }
          await foodRepository.deleteFood(id);
          deletedIds.add(id);
        }
      });
    } finally {
      if (ref.mounted) {
        for (final id in deletedIds) {
          ref.invalidate(foodByIdProvider(id));
        }
        ref.invalidate(allFoodsProvider);
      }
    }
    return skipped;
  }

  /// Bulk [deleteCategory]: runs atomically in one transaction with one food
  /// fetch for all categories. Returns the ids skipped because foods still
  /// use them.
  Future<Set<String>> deleteCategories(Iterable<String> ids) async {
    final idList = ids.toList();
    if (idList.isEmpty) return const {};

    final foodRepository = ref.read(foodRepositoryProvider);
    final runInTransaction = ref.read(transactionRunnerProvider);
    final skipped = <String>{};

    try {
      await runInTransaction(() async {
        final foods = await foodRepository.getAllFoods();
        final inUseCategoryIds = foods.map((f) => f.categoryId).toSet();
        for (final id in idList) {
          if (inUseCategoryIds.contains(id)) {
            skipped.add(id);
            continue;
          }
          await foodRepository.deleteCategory(id);
        }
      });
    } finally {
      if (ref.mounted) ref.invalidate(allFoodCategoriesProvider);
    }
    return skipped;
  }
}

final foodVaultProvider = NotifierProvider<FoodVaultNotifier, AsyncValue<void>>(
  FoodVaultNotifier.new,
);
