import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/l10n/locale_controller.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/notification_locale_sync_provider.dart';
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
import 'package:shared_preferences/shared_preferences.dart';

class _RecordingNotifications extends NotificationService {
  int stageCalls = 0;
  int dailyCalls = 0;
  DateTime? lastCompletesAt;
  String? lastStagePrompt;
  DateTime? lastAnchorTime;

  @override
  Future<void> init() async {}

  @override
  Future<void> scheduleStageComplete({
    required DateTime completesAt,
    required String stagePrompt,
  }) async {
    stageCalls++;
    lastCompletesAt = completesAt;
    lastStagePrompt = stagePrompt;
  }

  @override
  Future<void> startDailyReminder({DateTime? anchorTime}) async {
    dailyCalls++;
    lastAnchorTime = anchorTime;
  }

  @override
  Future<void> cancelStageComplete() async {}

  @override
  Future<void> cancelDailyReminder() async {}

  @override
  Future<void> cancelAll() async {}
}

void main() {
  group('NotificationService.computeDailyReminderDate', () {
    test('falls back to now + 1 day when anchorTime is omitted', () {
      final now = DateTime.utc(2026, 12, 29, 10, 30, 15);
      final scheduled = NotificationService.computeDailyReminderDate(now: now);
      expect(scheduled, DateTime.utc(2026, 12, 30, 10, 30, 15));
    });

    test('preserves original clock time when started (now == anchor)', () {
      final anchor = DateTime.utc(2026, 12, 29, 14, 20, 5);
      final scheduled = NotificationService.computeDailyReminderDate(
        anchorTime: anchor,
        now: anchor,
      );
      expect(scheduled, DateTime.utc(2026, 12, 30, 14, 20, 5));
    });

    test('preserves clock time when rescheduled later the same day', () {
      final anchor = DateTime.utc(2026, 12, 29, 14, 20, 5);
      final now = DateTime.utc(2026, 12, 29, 19, 0, 0);
      final scheduled = NotificationService.computeDailyReminderDate(
        anchorTime: anchor,
        now: now,
      );
      expect(scheduled, DateTime.utc(2026, 12, 30, 14, 20, 5));
    });

    test('fires today when rescheduled before anchor clock time', () {
      final anchor = DateTime.utc(2026, 12, 29, 14, 20, 5);
      final now = DateTime.utc(2026, 12, 30, 9, 0, 0);
      final scheduled = NotificationService.computeDailyReminderDate(
        anchorTime: anchor,
        now: now,
      );
      expect(scheduled, DateTime.utc(2026, 12, 30, 14, 20, 5));
    });

    test('fires tomorrow when rescheduled after anchor clock time', () {
      final anchor = DateTime.utc(2026, 12, 29, 14, 20, 5);
      final now = DateTime.utc(2026, 12, 30, 14, 20, 6);
      final scheduled = NotificationService.computeDailyReminderDate(
        anchorTime: anchor,
        now: now,
      );
      expect(scheduled, DateTime.utc(2026, 12, 31, 14, 20, 5));
    });

    test('handles backward clock skew (now < anchor)', () {
      final anchor = DateTime.utc(2026, 12, 29, 14, 20, 5);
      final now = DateTime.utc(2026, 12, 29, 8, 0, 0);
      final scheduled = NotificationService.computeDailyReminderDate(
        anchorTime: anchor,
        now: now,
      );
      expect(scheduled, DateTime.utc(2026, 12, 30, 14, 20, 5));
    });
  });

  group('notificationLocaleSyncProvider', () {
    late StorageService storage;
    late _RecordingNotifications notifications;
    late ActiveTrial activeTrial;

    Future<void> flushAsync() async {
      for (var i = 0; i < 6; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    }

    setUp(() async {
      notifications = _RecordingNotifications();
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
      final rawStartedAt = DateTime.now().subtract(const Duration(hours: 2));
      // Drift stores DateTime columns at whole-second precision.
      final startedAt = DateTime(
        rawStartedAt.year,
        rawStartedAt.month,
        rawStartedAt.day,
        rawStartedAt.hour,
        rawStartedAt.minute,
        rawStartedAt.second,
      );
      activeTrial = ActiveTrial(
        foodId: 'f1',
        trialStartedAt: startedAt.subtract(const Duration(days: 1)),
        stage: TrialStage.fiveDayObservation,
        stageStartedAt: startedAt,
        stageDuration: const Duration(days: 5),
        fiveDayWindowStartedAt: startedAt,
        timerStarted: true,
        stageComplete: false,
      );
      await storage.activeTrialDao.saveActiveTrial(activeTrial);
    });

    tearDown(() async {
      await storage.close();
    });

    ProviderContainer makeContainer(LocaleController controller) {
      return ProviderContainer(
        overrides: [
          localeControllerProvider.overrideWithValue(controller),
          storageServiceProvider.overrideWithValue(storage),
          transactionRunnerProvider.overrideWithValue(storage.runInTransaction),
          foodRepositoryProvider.overrideWithValue(
            FoodRepositoryImpl(storage.foodDao),
          ),
          trialRepositoryProvider.overrideWithValue(
            TrialRepositoryImpl(
              storage.activeTrialDao,
              storage.trialHistoryDao,
            ),
          ),
          settingsRepositoryProvider.overrideWithValue(
            SettingsRepositoryImpl(storage.settingsDao),
          ),
          notificationServiceProvider.overrideWithValue(notifications),
        ],
      );
    }

    test('reschedules with new locale and preserved times on live OS language change (System Default)', () async {
      SharedPreferences.setMockInitialValues({kNotifLocalePrefsKey: 'en'});
      final controller = LocaleController(
        initialSystemLocales: const [Locale('en')],
      );
      final container = makeContainer(controller);
      addTearDown(container.dispose);

      container.read(notificationLocaleSyncProvider);
      await flushAsync();
      expect(notifications.stageCalls, 0);
      expect(notifications.dailyCalls, 0);

      controller.onSystemLocalesChanged(const [Locale('ms', 'MY')]);
      await flushAsync();

      final msL10n = lookupSafeAppLocalizations(const Locale('ms'));
      expect(notifications.stageCalls, 1);
      expect(notifications.dailyCalls, 1);
      expect(
        notifications.lastStagePrompt,
        localizedStagePrompt(TrialStage.fiveDayObservation, msL10n),
      );
      expect(
        notifications.lastCompletesAt,
        activeTrial.stageStartedAt.add(activeTrial.stageDuration),
      );
      expect(notifications.lastAnchorTime, activeTrial.fiveDayWindowStartedAt);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(kNotifLocalePrefsKey), 'ms');
    });

    test(
      'ignores OS language change when explicit override is active',
      () async {
        SharedPreferences.setMockInitialValues({
          kNotifLocalePrefsKey: 'zh-Hans',
        });
        const hans = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans');
        final controller = LocaleController(
          initialOverride: hans,
          initialSystemLocales: const [Locale('en')],
        );
        final container = makeContainer(controller);
        addTearDown(container.dispose);

        container.read(notificationLocaleSyncProvider);
        await flushAsync();
        expect(notifications.stageCalls, 0);

        controller.onSystemLocalesChanged(const [Locale('ta', 'MY')]);
        await flushAsync();

        expect(notifications.stageCalls, 0);
        expect(notifications.dailyCalls, 0);
      },
    );

    test(
      'cold-start reschedules once when stored notification locale differs',
      () async {
        SharedPreferences.setMockInitialValues({kNotifLocalePrefsKey: 'en'});
        final controller = LocaleController(
          initialSystemLocales: const [Locale('ta', 'SG')],
        );
        final container = makeContainer(controller);
        addTearDown(container.dispose);

        container.read(notificationLocaleSyncProvider);
        await flushAsync();

        final taL10n = lookupSafeAppLocalizations(const Locale('ta'));
        expect(notifications.stageCalls, 1);
        expect(notifications.dailyCalls, 1);
        expect(
          notifications.lastStagePrompt,
          localizedStagePrompt(TrialStage.fiveDayObservation, taL10n),
        );

        final prefs = await SharedPreferences.getInstance();
        expect(prefs.getString(kNotifLocalePrefsKey), 'ta');
      },
    );

    test(
      'cold-start does not reschedule when stored notification locale matches',
      () async {
        SharedPreferences.setMockInitialValues({
          kNotifLocalePrefsKey: 'zh-Hant',
        });
        final controller = LocaleController(
          initialSystemLocales: const [Locale('zh', 'TW')],
        );
        final container = makeContainer(controller);
        addTearDown(container.dispose);

        container.read(notificationLocaleSyncProvider);
        await flushAsync();

        expect(notifications.stageCalls, 0);
        expect(notifications.dailyCalls, 0);
      },
    );

    testWidgets(
      'end-to-end SystemLocaleObserver triggers rescheduling on OS locale change',
      (tester) async {
        SharedPreferences.setMockInitialValues({kNotifLocalePrefsKey: 'en'});
        tester.binding.platformDispatcher.localesTestValue = const [
          Locale('en'),
        ];
        addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);

        final controller = LocaleController(
          initialSystemLocales: const [Locale('en')],
        );
        final observer = SystemLocaleObserver(
          controller.onSystemLocalesChanged,
        );
        WidgetsBinding.instance.addObserver(observer);
        addTearDown(() => WidgetsBinding.instance.removeObserver(observer));

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              localeControllerProvider.overrideWithValue(controller),
              storageServiceProvider.overrideWithValue(storage),
              transactionRunnerProvider.overrideWithValue(
                storage.runInTransaction,
              ),
              foodRepositoryProvider.overrideWithValue(
                FoodRepositoryImpl(storage.foodDao),
              ),
              trialRepositoryProvider.overrideWithValue(
                TrialRepositoryImpl(
                  storage.activeTrialDao,
                  storage.trialHistoryDao,
                ),
              ),
              settingsRepositoryProvider.overrideWithValue(
                SettingsRepositoryImpl(storage.settingsDao),
              ),
              notificationServiceProvider.overrideWithValue(notifications),
            ],
            child: Consumer(
              builder: (context, ref, _) {
                ref.watch(notificationLocaleSyncProvider);
                return const MaterialApp(home: SizedBox());
              },
            ),
          ),
        );
        await tester.pump();
        await tester.runAsync(flushAsync);
        expect(notifications.stageCalls, 0);

        await tester.binding.setLocales(const [Locale('zh', 'CN')]);
        await tester.pump();
        await tester.runAsync(flushAsync);

        final hansL10n = lookupSafeAppLocalizations(
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        );
        expect(notifications.stageCalls, 1);
        expect(notifications.dailyCalls, 1);
        expect(
          notifications.lastStagePrompt,
          localizedStagePrompt(TrialStage.fiveDayObservation, hansL10n),
        );
        expect(
          notifications.lastCompletesAt,
          activeTrial.stageStartedAt.add(activeTrial.stageDuration),
        );
        expect(
          notifications.lastAnchorTime,
          activeTrial.fiveDayWindowStartedAt,
        );
      },
    );
  });
}
