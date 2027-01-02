import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPage;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/router.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/providers/service_providers.dart';
import 'package:reintro_log/core/services/notification_service.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/repositories/food_repository_impl.dart';
import 'package:reintro_log/data/repositories/settings_repository_impl.dart';
import 'package:reintro_log/data/repositories/trial_repository_impl.dart';
import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/app_settings.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/home/widgets/trial_stage_card.dart';
import 'package:reintro_log/features/wellness_checkin/screens/checkin_sheet.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/current_stage_checkins_sheet.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/mood_option_button.dart';

import '../../l10n/test_l10n_app.dart';

class _NoopNotifications extends NotificationService {
  @override
  Future<void> init() async {}
  @override
  Future<void> cancelStageComplete() async {}
  @override
  Future<void> cancelDailyReminder() async {}
  @override
  Future<void> cancelAll() async {}
}

class _FakeActiveTrialNotifier extends ActiveTrialNotifier {
  _FakeActiveTrialNotifier(this._trial);
  final ActiveTrial? _trial;

  @override
  Future<ActiveTrial?> build() async => _trial;
}

void main() {
  test('intensity labels are ordered Slight < Mild < Moderate < Strong < Intense (P1-2)', () {
    expect(enL10n.intensityLevel1, 'Slight');
    expect(enL10n.intensityLevel2, 'Mild');
    expect(enL10n.intensityLevel3, 'Moderate');
    expect(enL10n.intensityLevel4, 'Strong');
    expect(enL10n.intensityLevel5, 'Intense');
  });

  group('CheckInSheet P1 regressions', () {
    late StorageService storage;
    late ProviderContainer container;

    setUp(() async {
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
      await storage.activeTrialDao.saveActiveTrial(
        ActiveTrial(
          foodId: 'f1',
          trialStartedAt: DateTime(2026, 1, 1),
          stage: TrialStage.halfTeaspoon,
          stageStartedAt: DateTime(2026, 1, 1),
          stageDuration: const Duration(minutes: 15),
          timerStarted: true,
          stageComplete: false,
        ),
      );
      container = ProviderContainer(
        overrides: [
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
          notificationServiceProvider.overrideWithValue(_NoopNotifications()),
        ],
      );
    });

    tearDown(() async {
      container.dispose();
      await storage.close();
    });

    Future<void> pumpCheckIn(
      WidgetTester tester, {
      Size size = const Size(480, 800),
      double textScale = 0.56,
    }) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final router = GoRouter(
        initialLocation: '/home',
        routes: [
          GoRoute(
            path: '/home',
            builder: (_, _) => const Scaffold(body: Text('Home')),
          ),
          GoRoute(path: '/checkin', builder: (_, _) => const CheckInSheet()),
        ],
      );
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp.router(
            theme: AppTheme.light(),
            localizationsDelegates: kTestLocalizationsDelegates,
            supportedLocales: kSupportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(textScale)),
              child: child!,
            ),
            routerConfig: router,
          ),
        ),
      );
      unawaited(router.push('/checkin'));
      await tester.pumpAndSettle();
    }

    testWidgets(
      'Felt Bad shows emergency guidance; Felt Good and Not Sure hide it (P1-1)',
      (tester) async {
        await pumpCheckIn(tester);

        expect(find.text(enL10n.checkInEmergencyGuidance), findsNothing);

        await tester.tap(find.text(enL10n.moodFeltBad));
        await tester.pumpAndSettle();
        expect(find.text(enL10n.checkInEmergencyGuidance), findsOneWidget);

        await tester.tap(find.text(enL10n.moodNotSure));
        await tester.pumpAndSettle();
        expect(find.text(enL10n.checkInEmergencyGuidance), findsNothing);

        await tester.tap(find.text(enL10n.moodFeltGood));
        await tester.pumpAndSettle();
        expect(find.text(enL10n.checkInEmergencyGuidance), findsNothing);
      },
    );

    testWidgets(
      'Save & End Trial updates CTA and requires confirmation before closing trial (P1-3)',
      (tester) async {
        await pumpCheckIn(tester);

        await tester.tap(find.text(enL10n.moodFeltBad));
        await tester.pumpAndSettle();

        final saveCta = find.text(enL10n.checkInSaveCta);
        await tester.scrollUntilVisible(
          saveCta,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(saveCta, findsOneWidget);

        final endTrialSwitch = find.byType(SwitchListTile);
        await tester.scrollUntilVisible(
          endTrialSwitch,
          -200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(endTrialSwitch);
        await tester.pumpAndSettle();

        final saveEndCta = find.widgetWithText(
          FilledButton,
          enL10n.checkInSaveAndEndTrialCta,
        );
        await tester.scrollUntilVisible(
          saveEndCta,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        expect(saveEndCta, findsOneWidget);

        // First tap opens confirmation dialog; Cancel keeps trial active.
        await tester.tap(saveEndCta);
        await tester.pumpAndSettle();

        expect(find.text(enL10n.checkInEndTrialConfirmTitle), findsOneWidget);
        expect(find.text(enL10n.checkInEndTrialConfirmMessage), findsOneWidget);

        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text(enL10n.commonCancel),
          ),
        );
        await tester.pumpAndSettle();
        expect(await storage.activeTrialDao.getActiveTrial(), isNotNull);
        expect(find.byType(CheckInSheet), findsOneWidget);

        // Second tap + Confirm closes trial and pops back to Home.
        await tester.tap(saveEndCta);
        await tester.pumpAndSettle();
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.widgetWithText(
              FilledButton,
              enL10n.checkInSaveAndEndTrialCta,
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(await storage.activeTrialDao.getActiveTrial(), isNull);
        expect(find.text('Home'), findsOneWidget);
      },
    );

    testWidgets(
      'MoodOptionButton stays 3-column at wide width and stacks at 320dp/2x (P1-10)',
      (tester) async {
        await pumpCheckIn(tester, size: const Size(480, 800), textScale: 0.56);
        final wideRects = [
          for (var i = 0; i < 3; i++)
            tester.getRect(find.byType(MoodOptionButton).at(i)),
        ];
        expect(wideRects[0].top, wideRects[1].top);
        expect(wideRects[1].top, wideRects[2].top);
        expect(tester.takeException(), isNull);

        await pumpCheckIn(tester, size: const Size(320, 640), textScale: 2.0);
        final narrowRects = [
          for (var i = 0; i < 3; i++)
            tester.getRect(find.byType(MoodOptionButton).at(i)),
        ];
        expect(narrowRects[1].top, greaterThanOrEqualTo(narrowRects[0].bottom));
        expect(narrowRects[2].top, greaterThanOrEqualTo(narrowRects[1].bottom));
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('Router native transitions (P1-9)', () {
    late StorageService storage;

    setUp(() async {
      storage = StorageService(
        database: AppDatabase.forTesting(NativeDatabase.memory()),
      );
      await storage.init();
      await storage.settingsDao.saveSettings(
        const AppSettings(
          hasAcceptedLegalTerms: true,
          hasCompletedOnboarding: true,
          legalTermsAcceptedVersion: 1,
        ),
      );
    });

    tearDown(() async => storage.close());

    testWidgets(
      '/checkin uses CloseButton fullscreen dialog and iOS keeps CupertinoPage under reduced motion',
      (tester) async {
        final router = buildRouter(storage);
        addTearDown(router.dispose);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              storageServiceProvider.overrideWithValue(storage),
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
            ],
            child: MaterialApp.router(
              theme: AppTheme.light().copyWith(platform: TargetPlatform.iOS),
              localizationsDelegates: kTestLocalizationsDelegates,
              supportedLocales: kSupportedLocales,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context).copyWith(disableAnimations: true),
                child: child!,
              ),
              routerConfig: router,
            ),
          ),
        );
        await tester.pumpAndSettle();

        unawaited(router.push('/start-trial'));
        await tester.pumpAndSettle();
        final startTrialRoute = ModalRoute.of(
          tester.element(find.byType(Scaffold).last),
        );
        expect(startTrialRoute?.settings, isA<CupertinoPage<dynamic>>());

        unawaited(router.push('/checkin'));
        await tester.pumpAndSettle();
        final checkinRoute = ModalRoute.of(
          tester.element(find.byType(CheckInSheet)),
        ) as PageRoute<dynamic>;
        expect(checkinRoute.fullscreenDialog, isTrue);
        expect(find.byType(CloseButton), findsOneWidget);
      },
    );
  });

  group('TrialStageCard Log Check-In promotion (P1-11)', () {
    Widget wrap(Widget child) => MaterialApp(
      theme: AppTheme.light(),
      localizationsDelegates: kTestLocalizationsDelegates,
      supportedLocales: kSupportedLocales,
      home: Scaffold(body: SingleChildScrollView(child: child)),
    );

    testWidgets(
      'renders Log Check-In as FilledButton when inProgress and OutlinedButton otherwise',
      (tester) async {
        // Active timer in progress -> FilledButton.
        await tester.pumpWidget(
          wrap(
            TrialStageCard(
              stage: TrialStage.halfTeaspoon,
              remaining: const Duration(minutes: 10),
              total: const Duration(minutes: 15),
              stageComplete: false,
              timerStarted: true,
              onStartTimer: () {},
              onAdvance: () {},
              onLogCheckIn: () {},
              currentStageCheckIns: const [],
            ),
          ),
        );
        await tester.pump();

        expect(
          find.widgetWithText(FilledButton, enL10n.homeLogCheckInCta),
          findsOneWidget,
        );
        expect(
          find.widgetWithText(OutlinedButton, enL10n.homeLogCheckInCta),
          findsNothing,
        );

        // Timer not started -> OutlinedButton.
        await tester.pumpWidget(
          wrap(
            TrialStageCard(
              stage: TrialStage.halfTeaspoon,
              remaining: const Duration(minutes: 15),
              total: const Duration(minutes: 15),
              stageComplete: false,
              timerStarted: false,
              onStartTimer: () {},
              onAdvance: () {},
              onLogCheckIn: () {},
              currentStageCheckIns: const [],
            ),
          ),
        );
        await tester.pump();

        expect(
          find.widgetWithText(OutlinedButton, enL10n.homeLogCheckInCta),
          findsOneWidget,
        );
        expect(
          find.widgetWithText(FilledButton, enL10n.homeLogCheckInCta),
          findsNothing,
        );
      },
    );
  });

  testWidgets('CurrentStageCheckInsSheet uses lazy ListView.builder (P1-12)', (
    tester,
  ) async {
    final storage = StorageService(
      database: AppDatabase.forTesting(NativeDatabase.memory()),
    );
    await storage.init();
    addTearDown(storage.close);

    final checkIns = [
      for (var i = 0; i < 20; i++)
        WellnessCheckIn(
          id: 'ci-$i',
          timestamp: DateTime(2026, 6, 15, 10, i),
          mood: CheckInMood.good,
          stage: TrialStage.halfTeaspoon,
        ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeTrialProvider.overrideWith(
            () => _FakeActiveTrialNotifier(
              ActiveTrial(
                foodId: 'f1',
                trialStartedAt: DateTime(2026, 6, 15),
                stage: TrialStage.halfTeaspoon,
                stageStartedAt: DateTime(2026, 6, 15),
                stageDuration: const Duration(minutes: 15),
                timerStarted: true,
                stageComplete: false,
                checkIns: checkIns,
              ),
            ),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: kTestLocalizationsDelegates,
          supportedLocales: kSupportedLocales,
          home: const Scaffold(
            body: CurrentStageCheckInsSheet(foodId: 'f1', foodName: 'Milk'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final listView = tester.widget<ListView>(find.byType(ListView));
    expect(listView.childrenDelegate, isA<SliverChildBuilderDelegate>());
  });
}
