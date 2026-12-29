import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/providers/service_providers.dart';
import 'package:reintro_log/core/services/notification_service.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/repositories/food_repository_impl.dart';
import 'package:reintro_log/data/repositories/settings_repository_impl.dart';
import 'package:reintro_log/data/repositories/trial_repository_impl.dart';
import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/history/application/history_provider.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/home/application/timer_provider.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';
import 'package:reintro_log/features/wellness_checkin/application/checkin_provider.dart';

class _NoopNotifications extends NotificationService {
  int scheduleStageCompleteCalls = 0;
  int startDailyReminderCalls = 0;
  DateTime? lastStageCompleteAt;
  String? lastStagePrompt;
  DateTime? lastDailyReminderAnchor;

  @override
  Future<void> init() async {}
  @override
  Future<void> scheduleStageComplete({
    required DateTime completesAt,
    required String stagePrompt,
  }) async {
    scheduleStageCompleteCalls++;
    lastStageCompleteAt = completesAt;
    lastStagePrompt = stagePrompt;
  }

  @override
  Future<void> cancelStageComplete() async {}
  @override
  Future<void> startDailyReminder({DateTime? anchorTime}) async {
    startDailyReminderCalls++;
    lastDailyReminderAnchor = anchorTime;
  }

  @override
  Future<void> cancelDailyReminder() async {}
  @override
  Future<void> cancelAll() async {}
}

void main() {
  late StorageService storage;
  late _NoopNotifications notifications;
  late ProviderContainer container;
  late int txCount;

  setUp(() async {
    txCount = 0;
    notifications = _NoopNotifications();
    storage = StorageService(
      database: AppDatabase.forTesting(NativeDatabase.memory()),
    );
    await storage.init();
    await storage.foodDao.saveCategory(
      const FoodCategory(id: 'c1', name: 'Dairy'),
    );
    await storage.foodDao.saveFood(
      const Food(
        id: 'f1',
        name: 'Milk',
        categoryId: 'c1',
        status: FoodStatus.untested,
      ),
    );

    container = ProviderContainer(
      overrides: [
        storageServiceProvider.overrideWithValue(storage),
        transactionRunnerProvider.overrideWithValue(<T>(
          Future<T> Function() action,
        ) {
          txCount++;
          return storage.runInTransaction(action);
        }),
        foodRepositoryProvider.overrideWithValue(
          FoodRepositoryImpl(storage.foodDao),
        ),
        trialRepositoryProvider.overrideWithValue(
          TrialRepositoryImpl(storage.activeTrialDao, storage.trialHistoryDao),
        ),
        settingsRepositoryProvider.overrideWithValue(
          SettingsRepositoryImpl(storage.settingsDao),
        ),
        notificationServiceProvider.overrideWithValue(notifications),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await storage.close();
  });

  test(
    'advanceStage ignores calls before stage completion (AUDIT-04)',
    () async {
      await container.read(trialWorkflowProvider.notifier).startTrial('f1');
      await container.read(trialWorkflowProvider.notifier).advanceStage();

      final trial = await storage.activeTrialDao.getActiveTrial();
      expect(trial!.stage, TrialStage.halfTeaspoon);
    },
  );

  test(
    'markStageComplete does not overwrite concurrent live check-ins (AUDIT-03)',
    () async {
      final expired = ActiveTrial(
        foodId: 'f1',
        trialStartedAt: DateTime.now().subtract(const Duration(hours: 1)),
        stage: TrialStage.halfTeaspoon,
        stageStartedAt: DateTime.now().subtract(const Duration(minutes: 20)),
        stageDuration: const Duration(minutes: 15),
        timerStarted: true,
        stageComplete: false,
        checkIns: [
          WellnessCheckIn(
            id: 'ci-1',
            timestamp: DateTime.now(),
            mood: CheckInMood.good,
          ),
        ],
      );
      await storage.activeTrialDao.saveActiveTrial(expired);
      await container.read(activeTrialProvider.future);

      final updated = await container
          .read(activeTrialProvider.notifier)
          .markStageComplete(TrialStage.halfTeaspoon);
      expect(updated, isTrue);

      final stored = await storage.activeTrialDao.getActiveTrial();
      expect(stored!.stageComplete, isTrue);
      expect(stored.checkIns.map((c) => c.id), ['ci-1']);

      // Stale stage guard returns false without modifying row.
      final stale = await container
          .read(activeTrialProvider.notifier)
          .markStageComplete(TrialStage.oneTeaspoon);
      expect(stale, isFalse);
    },
  );

  test(
    'trialCountdownProvider recovers after invalidation (AUDIT-03)',
    () async {
      final expired = ActiveTrial(
        foodId: 'f1',
        trialStartedAt: DateTime.now().subtract(const Duration(hours: 1)),
        stage: TrialStage.halfTeaspoon,
        stageStartedAt: DateTime.now().subtract(const Duration(minutes: 20)),
        stageDuration: const Duration(minutes: 15),
        timerStarted: true,
        stageComplete: false,
      );
      await storage.activeTrialDao.saveActiveTrial(expired);
      await container.read(activeTrialProvider.future);

      final sub = container.listen(trialCountdownProvider, (_, _) {});
      addTearDown(sub.close);
      expect(sub.read(), Duration.zero);

      container.invalidate(trialCountdownProvider);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final stored = await storage.activeTrialDao.getActiveTrial();
      expect(stored!.stageComplete, isTrue);
    },
  );

  test('submitCheckIn(endTrial: true) runs atomically in one transaction and refreshes history (AUDIT-05)', () async {
    await container.read(trialWorkflowProvider.notifier).startTrial('f1');
    final historySub = container.listen(allHistoryWithFoodProvider, (_, _) {});
    addTearDown(historySub.close);
    await container.read(allHistoryWithFoodProvider.future);

    txCount = 0;
    await container
        .read(checkInProvider.notifier)
        .submitCheckIn(
          mood: CheckInMood.bad,
          observationTags: const ['Low Energy'],
          endTrial: true,
        );

    expect(txCount, 1);
    final active = await storage.activeTrialDao.getActiveTrial();
    expect(active, isNull);
    final food = await storage.foodDao.getFood('f1');
    expect(food!.status, FoodStatus.needsReview);
    final history = await container.read(allHistoryWithFoodProvider.future);
    expect(history, hasLength(1));
    expect(history.single.entry.checkIns, hasLength(1));
    expect(history.single.entry.checkIns.single.endedTrial, isTrue);
  });

  test('rescheduleActiveTrialNotifications schedules stage and daily alerts when running (AUDIT-06)', () async {
    await container
        .read(trialWorkflowProvider.notifier)
        .rescheduleActiveTrialNotifications();
    expect(notifications.scheduleStageCompleteCalls, 0);
    expect(notifications.startDailyReminderCalls, 0);

    final rawAnchor = DateTime.now().subtract(const Duration(hours: 2));
    // Drift stores DateTime columns at whole-second precision.
    final anchor = DateTime(
      rawAnchor.year,
      rawAnchor.month,
      rawAnchor.day,
      rawAnchor.hour,
      rawAnchor.minute,
      rawAnchor.second,
    );
    final fiveDayTrial = ActiveTrial(
      foodId: 'f1',
      trialStartedAt: DateTime.now().subtract(const Duration(days: 1)),
      stage: TrialStage.fiveDayObservation,
      stageStartedAt: anchor,
      stageDuration: const Duration(days: 5),
      fiveDayWindowStartedAt: anchor,
      timerStarted: true,
      stageComplete: false,
    );
    await storage.activeTrialDao.saveActiveTrial(fiveDayTrial);
    container.invalidate(activeTrialProvider);
    await container.read(activeTrialProvider.future);

    await container
        .read(trialWorkflowProvider.notifier)
        .rescheduleActiveTrialNotifications();
    expect(notifications.scheduleStageCompleteCalls, 1);
    expect(notifications.startDailyReminderCalls, 1);
    expect(
      notifications.lastStageCompleteAt,
      anchor.add(const Duration(days: 5)),
    );
    expect(notifications.lastDailyReminderAnchor, anchor);
  });

  test('rescheduleActiveTrialNotifications skips unstarted or completed five-day observation', () async {
    final unstarted = ActiveTrial(
      foodId: 'f1',
      trialStartedAt: DateTime.now().subtract(const Duration(hours: 3)),
      stage: TrialStage.fiveDayObservation,
      stageStartedAt: DateTime.now(),
      stageDuration: const Duration(days: 5),
      timerStarted: false,
      stageComplete: false,
    );
    await storage.activeTrialDao.saveActiveTrial(unstarted);
    container.invalidate(activeTrialProvider);
    await container.read(activeTrialProvider.future);

    await container
        .read(trialWorkflowProvider.notifier)
        .rescheduleActiveTrialNotifications();
    expect(notifications.scheduleStageCompleteCalls, 0);
    expect(notifications.startDailyReminderCalls, 0);

    final completed = unstarted.copyWith(
      timerStarted: true,
      stageComplete: true,
      fiveDayWindowStartedAt: DateTime.now().subtract(const Duration(days: 5)),
    );
    await storage.activeTrialDao.saveActiveTrial(completed);
    container.invalidate(activeTrialProvider);
    await container.read(activeTrialProvider.future);

    await container
        .read(trialWorkflowProvider.notifier)
        .rescheduleActiveTrialNotifications();
    expect(notifications.scheduleStageCompleteCalls, 0);
    expect(notifications.startDailyReminderCalls, 0);
  });
}
