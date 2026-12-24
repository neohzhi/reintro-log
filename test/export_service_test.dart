import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/core/services/export_service.dart';
import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/domain/repositories/food_repository.dart';
import 'package:reintro_log/domain/repositories/trial_repository.dart';

class _FakeFoodRepo implements FoodRepository {
  final foods = <String, Food>{};
  final categories = <String, FoodCategory>{};
  int writes = 0;

  @override
  Future<List<Food>> getAllFoods() async => foods.values.toList();
  @override
  Future<Food?> getFood(String id) async => foods[id];
  @override
  Future<void> saveFood(Food food) async {
    writes++;
    foods[food.id] = food;
  }

  @override
  Future<void> deleteFood(String id) async => foods.remove(id);
  @override
  Future<List<FoodCategory>> getAllCategories() async =>
      categories.values.toList();
  @override
  Future<void> saveCategory(FoodCategory c) async {
    writes++;
    categories[c.id] = c;
  }

  @override
  Future<void> deleteCategory(String id) async => categories.remove(id);
}

class _FakeTrialRepo implements TrialRepository {
  final history = <String, TrialHistoryEntry>{};
  ActiveTrial? activeTrial;
  int writes = 0;

  @override
  Future<List<TrialHistoryEntry>> getAllHistory() async =>
      history.values.toList();
  @override
  Future<void> updateHistoryEntry(TrialHistoryEntry e) async {
    writes++;
    history[e.id] = e;
  }

  @override
  Future<List<TrialHistoryEntry>> getHistoryForFood(String foodId) async =>
      history.values.where((e) => e.foodId == foodId).toList();
  @override
  Future<void> appendHistory(TrialHistoryEntry e) async => history[e.id] = e;
  @override
  Future<void> deleteHistoryEntry(String id) async => history.remove(id);
  @override
  Future<ActiveTrial?> getActiveTrial() async => activeTrial;
  @override
  Future<void> saveActiveTrial(ActiveTrial trial) async => activeTrial = trial;
  @override
  Future<bool> markStageComplete(TrialStage expectedStage) async => false;
  @override
  Future<void> clearActiveTrial() async => activeTrial = null;
}

void main() {
  late _FakeFoodRepo foodRepo;
  late _FakeTrialRepo trialRepo;
  late ExportService service;

  setUp(() {
    foodRepo = _FakeFoodRepo();
    trialRepo = _FakeTrialRepo();
    service = ExportService(foodRepo, trialRepo);
  });

  final entry = TrialHistoryEntry(
    id: 'h1',
    foodId: 'f1',
    startedAt: DateTime.utc(2026, 1, 1),
    endedAt: DateTime.utc(2026, 1, 8),
    outcome: FoodStatus.successful,
    checkIns: [
      WellnessCheckIn(
        id: 'c1',
        timestamp: DateTime.utc(2026, 1, 2),
        mood: CheckInMood.bad,
        observationTags: const ['Brain Fog'],
        note: 'felt off',
        intensity: 3,
        timeAfterEating: TimeAfterEating.values.first,
      ),
    ],
  );
  const food = Food(
    id: 'f1',
    name: 'Cheese',
    categoryId: 'k1',
    status: FoodStatus.successful,
  );
  const category = FoodCategory(id: 'k1', name: 'Dairy');

  group('JSON round trip', () {
    test(
      'keeps intensity and time-after-eating, and writes a version',
      () async {
        final json = ExportService.buildJsonExport(
          foods: [food],
          categories: [category],
          history: [entry],
        );
        expect(json, contains('"schemaVersion": 1'));

        final summary = await service.importFromJsonString(json);
        expect(summary.foodsImported, 1);

        final c = trialRepo.history['h1']!.checkIns.single;
        expect(c.intensity, 3);
        expect(c.timeAfterEating, TimeAfterEating.values.first);
      },
    );

    test(
      'a backup with no schemaVersion (older export) still imports',
      () async {
        final json = ExportService.buildJsonExport(
          foods: [food],
          categories: [category],
          history: const [],
        ).replaceFirst(RegExp(r'"schemaVersion": 1,\s*'), '');
        await service.importFromJsonString(json);
        expect(foodRepo.foods.keys, ['f1']);
      },
    );
  });

  group('malformed files', () {
    Future<void> expectRejected(String json) async {
      await expectLater(
        service.importFromJsonString(json),
        throwsA(isA<ImportFormatException>()),
      );
    }

    test('not JSON', () => expectRejected('definitely not json'));
    test('JSON but not a backup', () => expectRejected('{"hello": 1}'));
    test(
      'newer schema version',
      () => expectRejected(
        '{"schemaVersion": 99, "foods": [], '
        '"categories": [], "trialHistory": []}',
      ),
    );
    test(
      'wrong field type is a friendly error, not a TypeError',
      () => expectRejected(
        '{"foods": [{"id": 5, "name": "x", '
        '"categoryId": "k", "status": "untested"}], '
        '"categories": [], "trialHistory": []}',
      ),
    );
    test('out-of-range intensity', () async {
      final json = ExportService.buildJsonExport(
        foods: [food],
        categories: [category],
        history: [entry],
      ).replaceFirst('"intensity": 3', '"intensity": 9');
      await expectRejected(json);
    });

    test('a bad file writes NOTHING (valid food first, bad food second)', () async {
      const json =
          '{"categories": [{"id": "k1", "name": "Dairy"}], '
          '"foods": ['
          '{"id": "f1", "name": "Cheese", "categoryId": "k1", "status": "untested"},'
          '{"id": "f2", "name": "Milk", "categoryId": "k1", "status": "bogus"}'
          '], "trialHistory": []}';
      await expectRejected(json);
      expect(foodRepo.writes, 0);
      expect(trialRepo.writes, 0);
    });
  });

  group('CSV formula injection', () {
    test('cells that start like a formula are neutralized', () {
      final csv = ExportService.buildCsvExport(
        foods: const [
          Food(
            id: 'f1',
            name: '=HYPERLINK("http://evil")',
            categoryId: 'k1',
            status: FoodStatus.untested,
          ),
        ],
        categories: const [FoodCategory(id: 'k1', name: '+Dairy')],
        history: [
          TrialHistoryEntry(
            id: 'h1',
            foodId: 'f1',
            startedAt: DateTime.utc(2026, 1, 1),
            endedAt: DateTime.utc(2026, 1, 8),
            outcome: FoodStatus.untested,
            checkIns: [
              WellnessCheckIn(
                id: 'c1',
                timestamp: DateTime.utc(2026, 1, 2),
                mood: CheckInMood.bad,
                note: '@SUM(A1)',
              ),
            ],
          ),
        ],
      );
      expect(csv, contains("'=HYPERLINK"));
      expect(csv, contains("'+Dairy"));
      expect(csv, contains("'@SUM(A1)"));
      expect(csv, isNot(contains(',=HYPERLINK')));
    });

    test('ordinary text is left alone', () {
      final csv = ExportService.buildCsvExport(
        foods: const [
          Food(
            id: 'f1',
            name: 'Cheese',
            categoryId: 'k1',
            status: FoodStatus.untested,
          ),
        ],
        categories: const [FoodCategory(id: 'k1', name: 'Dairy')],
        history: [
          TrialHistoryEntry(
            id: 'h1',
            foodId: 'f1',
            startedAt: DateTime.utc(2026, 1, 1),
            endedAt: DateTime.utc(2026, 1, 8),
            outcome: FoodStatus.untested,
            checkIns: const [],
          ),
        ],
      );
      expect(csv, contains('Cheese'));
      expect(csv, isNot(contains("'Cheese")));
    });
  });

  group('import integrity (AUDIT-02)', () {
    test(
      'remaps colliding category and food IDs without overwriting local rows',
      () async {
        foodRepo.categories['k1'] = const FoodCategory(
          id: 'k1',
          name: 'Grains',
        );
        foodRepo.foods['f1'] = const Food(
          id: 'f1',
          name: 'Oats',
          categoryId: 'k1',
          status: FoodStatus.untested,
        );

        final json = ExportService.buildJsonExport(
          foods: [food],
          categories: [category],
          history: [entry],
        );
        await service.importFromJsonString(json);

        // Existing local category and food remain intact.
        expect(foodRepo.categories['k1']?.name, 'Grains');
        expect(foodRepo.foods['f1']?.name, 'Oats');
        expect(foodRepo.categories.length, 2);
        expect(foodRepo.foods.length, 2);

        final importedCheese = foodRepo.foods.values.singleWhere(
          (f) => f.name == 'Cheese',
        );
        expect(importedCheese.id, isNot('f1'));
        expect(trialRepo.history['h1']?.foodId, importedCheese.id);
      },
    );

    test(
      'deduplicates re-imported history by id before recomputing Food.status',
      () async {
        foodRepo.categories['k1'] = category;
        foodRepo.foods['f1'] = food.copyWith(status: FoodStatus.successful);
        trialRepo.history['h1'] = entry;

        final updated = TrialHistoryEntry(
          id: 'h1',
          foodId: 'f1',
          startedAt: DateTime.utc(2026, 1, 1),
          endedAt: DateTime.utc(2026, 1, 5),
          outcome: FoodStatus.needsReview,
          checkIns: const [],
        );
        final json = ExportService.buildJsonExport(
          foods: [food.copyWith(status: FoodStatus.needsReview)],
          categories: [category],
          history: [updated],
        );
        await service.importFromJsonString(json);

        expect(foodRepo.foods['f1']?.status, FoodStatus.needsReview);
        expect(trialRepo.history['h1']?.outcome, FoodStatus.needsReview);
      },
    );

    test('deduplicates observationTags instead of failing', () async {
      final dupEntry = TrialHistoryEntry(
        id: 'h2',
        foodId: 'f1',
        startedAt: DateTime.utc(2026, 2, 1),
        endedAt: DateTime.utc(2026, 2, 8),
        outcome: FoodStatus.needsReview,
        checkIns: [
          WellnessCheckIn(
            id: 'c2',
            timestamp: DateTime.utc(2026, 2, 2),
            mood: CheckInMood.bad,
            observationTags: const ['Brain Fog', 'Brain Fog', 'Fatigue'],
          ),
        ],
      );
      final json = ExportService.buildJsonExport(
        foods: [food],
        categories: [category],
        history: [dupEntry],
      );
      await service.importFromJsonString(json);

      expect(trialRepo.history['h2']!.checkIns.single.observationTags, [
        'Brain Fog',
        'Fatigue',
      ]);
    });

    test('rejects blank names/ids and untested trial outcomes', () async {
      const blankName =
          '{"categories": [{"id": "k1", "name": "   "}], '
          '"foods": [], "trialHistory": []}';
      await expectLater(
        service.importFromJsonString(blankName),
        throwsA(isA<ImportFormatException>()),
      );

      final untestedTrial =
          '{"categories": [{"id": "k1", "name": "Dairy"}], '
          '"foods": [{"id": "f1", "name": "Milk", "categoryId": "k1", "status": "untested"}], '
          '"trialHistory": [{"id": "h1", "foodId": "f1", '
          '"startedAt": "2026-01-01T00:00:00.000Z", '
          '"endedAt": "2026-01-05T00:00:00.000Z", '
          '"outcome": "untested", "checkIns": []}]}';
      await expectLater(
        service.importFromJsonString(untestedTrial),
        throwsA(isA<ImportFormatException>()),
      );
    });

    test(
      'remaps imported check-in id colliding with an active trial check-in',
      () async {
        trialRepo.activeTrial = ActiveTrial(
          foodId: 'live-food',
          trialStartedAt: DateTime.utc(2026, 3, 1),
          stage: TrialStage.halfTeaspoon,
          stageStartedAt: DateTime.utc(2026, 3, 1),
          stageDuration: const Duration(minutes: 15),
          stageComplete: false,
          timerStarted: true,
          checkIns: [
            WellnessCheckIn(
              id: 'c1',
              timestamp: DateTime.utc(2026, 3, 1),
              mood: CheckInMood.good,
            ),
          ],
        );

        final json = ExportService.buildJsonExport(
          foods: [food],
          categories: [category],
          history: [entry],
        );
        await service.importFromJsonString(json);

        expect(trialRepo.history['h1']!.checkIns.single.id, isNot('c1'));
      },
    );
  });
}
