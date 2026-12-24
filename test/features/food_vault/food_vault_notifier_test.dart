import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/repositories/food_repository_impl.dart';
import 'package:reintro_log/data/repositories/trial_repository_impl.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';

void main() {
  late StorageService storage;
  late ProviderContainer container;

  setUp(() async {
    storage = StorageService(
      database: AppDatabase.forTesting(NativeDatabase.memory()),
    );
    await storage.init();
    container = ProviderContainer(
      overrides: [
        storageServiceProvider.overrideWithValue(storage),
        transactionRunnerProvider.overrideWithValue(storage.runInTransaction),
        foodRepositoryProvider.overrideWithValue(
          FoodRepositoryImpl(storage.foodDao),
        ),
        trialRepositoryProvider.overrideWithValue(
          TrialRepositoryImpl(storage.activeTrialDao, storage.trialHistoryDao),
        ),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await storage.close();
  });

  test(
    'concurrent getOrCreateCategory creates only one row (AUDIT-09)',
    () async {
      final notifier = container.read(foodVaultProvider.notifier);
      final results = await Future.wait([
        notifier.getOrCreateCategory('Dairy'),
        notifier.getOrCreateCategory(' dairy '),
        notifier.getOrCreateCategory('DAIRY'),
      ]);

      final categories = await storage.foodDao.getAllCategories();
      expect(categories, hasLength(1));
      expect(results.map((c) => c.id).toSet(), hasLength(1));
    },
  );

  test(
    'bulk deleteCategories skips in-use categories atomically (AUDIT-11)',
    () async {
      await storage.foodDao.saveCategory(
        const FoodCategory(id: 'used', name: 'Dairy'),
      );
      await storage.foodDao.saveCategory(
        const FoodCategory(id: 'empty', name: 'Grains'),
      );
      await storage.foodDao.saveFood(
        const Food(
          id: 'f1',
          name: 'Milk',
          categoryId: 'used',
          status: FoodStatus.untested,
        ),
      );

      final skipped = await container
          .read(foodVaultProvider.notifier)
          .deleteCategories(['used', 'empty']);

      expect(skipped, {'used'});
      final remaining = await storage.foodDao.getAllCategories();
      expect(remaining.map((c) => c.id), ['used']);
    },
  );
}
