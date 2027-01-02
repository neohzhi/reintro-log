import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart'
    show
        CupertinoActivityIndicator,
        CupertinoAlertDialog,
        CupertinoDialogAction;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/app.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/constants/legal_copy.dart';
import 'package:reintro_log/core/l10n/locale_controller.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/providers/service_providers.dart';
import 'package:reintro_log/core/services/notification_service.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/core/widgets/button_spinner.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/repositories/food_repository_impl.dart';
import 'package:reintro_log/data/repositories/settings_repository_impl.dart';
import 'package:reintro_log/data/repositories/trial_repository_impl.dart';
import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/app_settings.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/food_vault/screens/food_detail_screen.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/home/screens/home_screen.dart';
import 'package:reintro_log/features/home/widgets/countdown_ring.dart';
import 'package:reintro_log/features/home/widgets/trial_progress_header_card.dart';
import 'package:reintro_log/features/home/widgets/trial_stage_card.dart';
import 'package:reintro_log/features/legal/screens/legal_document_screen.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_screen.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';
import 'package:reintro_log/features/trial_workflow/widgets/food_picker_tile.dart';
import 'package:reintro_log/features/wellness_checkin/screens/checkin_sheet.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/checkin_timeline_sheet.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/edit_checkin_dialog.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/personal_notes_field.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/trial_history_detail_sheet.dart';

import '../../l10n/test_l10n_app.dart';

class _NoopNotifications extends NotificationService {
  int scheduleStageCompleteCalls = 0;
  int cancelStageCompleteCalls = 0;

  @override
  Future<void> init() async {}
  @override
  Future<void> scheduleStageComplete({
    required DateTime completesAt,
    required String stagePrompt,
  }) async {
    scheduleStageCompleteCalls++;
  }

  @override
  Future<void> cancelStageComplete() async {
    cancelStageCompleteCalls++;
  }

  @override
  Future<void> startDailyReminder({DateTime? anchorTime}) async {}
  @override
  Future<void> cancelDailyReminder() async {}
  @override
  Future<void> cancelAll() async {}
}

class _StaticSettingsController extends LocaleController {
  @override
  Future<void> load({List<Locale>? systemLocales}) async {}
}

Widget _wrap(Widget child, {ThemeData? theme, double textScale = 1.0}) =>
    MaterialApp(
      theme: theme ?? AppTheme.light(),
      localizationsDelegates: kTestLocalizationsDelegates,
      supportedLocales: kSupportedLocales,
      builder: (context, inner) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(textScale)),
        child: inner!,
      ),
      home: Scaffold(body: child),
    );

void main() {
  group('Decision 1: Reference portions & Terms s7', () {
    test('termsS7Body matches LegalCopy verbatim and prompts are neutral', () {
      expect(enL10n.termsS7Body, LegalCopy.termsOfService[6].body);
      expect(enL10n.termsS7Body, contains('general logging templates'));
      expect(enL10n.stagePromptHalfTeaspoon, startsWith('Reference portion:'));
      expect(enL10n.stagePromptOneTeaspoon, startsWith('Reference portion:'));
      expect(
        enL10n.stagePromptOneAndHalfTeaspoon,
        startsWith('Reference portion:'),
      );
      expect(
        enL10n.stagePromptFiveDayObservation,
        startsWith('Reference portion:'),
      );
    });

    testWidgets('TrialProgressHeaderCard shows reference note below prompt', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const TrialProgressHeaderCard(
            foodName: 'Oats',
            stage: TrialStage.halfTeaspoon,
          ),
        ),
      );

      expect(find.text(enL10n.stagePromptHalfTeaspoon), findsOneWidget);
      expect(find.text(enL10n.homeStageReferenceNote), findsOneWidget);
    });
  });

  group('Decision 2: Reversible one-tap stage advancement', () {
    late StorageService storage;
    late _NoopNotifications notifications;
    late ProviderContainer container;

    setUp(() async {
      notifications = _NoopNotifications();
      storage = StorageService(
        database: AppDatabase.forTesting(NativeDatabase.memory()),
      );
      await storage.init();
      await storage.foodDao.saveCategory(
        const FoodCategory(id: 'c1', name: 'Grains'),
      );
      await storage.foodDao.saveFood(
        const Food(
          id: 'f1',
          name: 'Oats',
          categoryId: 'c1',
          status: FoodStatus.untested,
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
          notificationServiceProvider.overrideWithValue(notifications),
        ],
      );
    });

    tearDown(() async {
      container.dispose();
      await storage.close();
    });

    test(
      'advanceStage returns snapshot and restoreStage keeps newer check-ins',
      () async {
        final startedAt = DateTime.now().subtract(const Duration(minutes: 20));
        final readyTrial = ActiveTrial(
          foodId: 'f1',
          trialStartedAt: startedAt.subtract(const Duration(minutes: 5)),
          stage: TrialStage.halfTeaspoon,
          stageStartedAt: startedAt,
          stageDuration: const Duration(minutes: 15),
          timerStarted: true,
          stageComplete: true,
          checkIns: [
            WellnessCheckIn(
              id: 'ci-1',
              timestamp: startedAt,
              mood: CheckInMood.good,
              stage: TrialStage.halfTeaspoon,
            ),
          ],
        );
        await storage.activeTrialDao.saveActiveTrial(readyTrial);
        await container.read(activeTrialProvider.future);

        final previous = await container
            .read(trialWorkflowProvider.notifier)
            .advanceStage();
        expect(previous, isNotNull);
        expect(previous!.stage, TrialStage.halfTeaspoon);

        final advanced = await storage.activeTrialDao.getActiveTrial();
        expect(advanced!.stage, TrialStage.oneTeaspoon);

        // Add a check-in while on Stage 2; undo must preserve it.
        final extra = WellnessCheckIn(
          id: 'ci-2',
          timestamp: DateTime.now(),
          mood: CheckInMood.notSure,
          stage: TrialStage.oneTeaspoon,
        );
        await container
            .read(activeTrialProvider.notifier)
            .save(advanced.copyWith(checkIns: [...advanced.checkIns, extra]));

        final restoredOk = await container
            .read(trialWorkflowProvider.notifier)
            .restoreStage(previous);
        expect(restoredOk, isTrue);

        final restored = await storage.activeTrialDao.getActiveTrial();
        expect(restored!.stage, TrialStage.halfTeaspoon);
        expect(restored.stageComplete, isTrue);
        expect(
          restored.checkIns.map((c) => c.id),
          containsAll(['ci-1', 'ci-2']),
        );
      },
    );

    testWidgets(
      'HomeScreen shows Undo SnackBar after advancing and restores stage',
      (tester) async {
        final startedAt = DateTime.now().subtract(const Duration(minutes: 20));
        await storage.activeTrialDao.saveActiveTrial(
          ActiveTrial(
            foodId: 'f1',
            trialStartedAt: startedAt.subtract(const Duration(minutes: 5)),
            stage: TrialStage.halfTeaspoon,
            stageStartedAt: startedAt,
            stageDuration: const Duration(minutes: 15),
            timerStarted: true,
            stageComplete: true,
          ),
        );
        await container.read(activeTrialProvider.future);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: _wrap(const HomeScreen()),
          ),
        );
        await tester.pumpAndSettle();

        final advanceBtn = find.widgetWithText(
          FilledButton,
          enL10n.homeProceedToNextStage,
        );
        await tester.ensureVisible(advanceBtn);
        await tester.pumpAndSettle();
        await tester.tap(advanceBtn);
        await tester.pumpAndSettle();

        expect(
          find.text(
            enL10n.homeStageAdvancedSnack(2, enL10n.stageShortOneTeaspoon),
          ),
          findsOneWidget,
        );
        expect(
          (await storage.activeTrialDao.getActiveTrial())?.stage,
          TrialStage.oneTeaspoon,
        );

        await tester.tap(find.text(enL10n.commonUndo));
        await tester.pumpAndSettle();

        expect(
          (await storage.activeTrialDao.getActiveTrial())?.stage,
          TrialStage.halfTeaspoon,
        );
      },
    );
  });

  group('Decision 3: Trial-wide earlier reaction caution', () {
    test(
      'earlierBadReactionStages returns distinct ascending earlier stages',
      () {
        final now = DateTime(2026, 1, 1);
        final trial = ActiveTrial(
          foodId: 'f1',
          trialStartedAt: now,
          stage: TrialStage.oneAndHalfTeaspoon,
          stageStartedAt: now,
          stageDuration: const Duration(hours: 2),
          timerStarted: true,
          stageComplete: false,
          checkIns: [
            WellnessCheckIn(
              id: 'a',
              timestamp: now,
              mood: CheckInMood.bad,
              stage: TrialStage.oneTeaspoon,
            ),
            WellnessCheckIn(
              id: 'b',
              timestamp: now,
              mood: CheckInMood.bad,
              stage: TrialStage.halfTeaspoon,
            ),
            WellnessCheckIn(
              id: 'c',
              timestamp: now,
              mood: CheckInMood.bad,
              stage: TrialStage.halfTeaspoon,
            ),
            WellnessCheckIn(
              id: 'd',
              timestamp: now,
              mood: CheckInMood.bad,
              stage: TrialStage.oneAndHalfTeaspoon,
            ),
          ],
        );
        expect(trial.earlierBadReactionStages, [
          TrialStage.halfTeaspoon,
          TrialStage.oneTeaspoon,
        ]);
      },
    );

    testWidgets(
      'TrialStageCard shows secondary caution for single and multiple stages',
      (tester) async {
        await tester.pumpWidget(
          _wrap(
            SingleChildScrollView(
              child: TrialStageCard(
                stage: TrialStage.oneTeaspoon,
                remaining: const Duration(minutes: 10),
                total: const Duration(minutes: 15),
                stageComplete: false,
                timerStarted: true,
                onStartTimer: () {},
                onAdvance: () {},
                onLogCheckIn: () {},
                currentStageCheckIns: const [],
                earlierBadReactionStages: const [TrialStage.halfTeaspoon],
              ),
            ),
          ),
        );
        expect(
          find.text(enL10n.homeEarlierReactionSingleStage(1)),
          findsOneWidget,
        );

        await tester.pumpWidget(
          _wrap(
            SingleChildScrollView(
              child: TrialStageCard(
                stage: TrialStage.oneAndHalfTeaspoon,
                remaining: Duration.zero,
                total: const Duration(hours: 2),
                stageComplete: true,
                timerStarted: true,
                onStartTimer: () {},
                onAdvance: () {},
                onLogCheckIn: () {},
                currentStageCheckIns: [
                  WellnessCheckIn(
                    id: 'cur',
                    timestamp: DateTime(2026, 1, 1),
                    mood: CheckInMood.bad,
                    stage: TrialStage.oneAndHalfTeaspoon,
                  ),
                ],
                earlierBadReactionStages: const [
                  TrialStage.halfTeaspoon,
                  TrialStage.oneTeaspoon,
                ],
              ),
            ),
          ),
        );
        expect(find.text(enL10n.homeFeltBadCautionWarning), findsOneWidget);
        expect(
          find.text(enL10n.homeEarlierReactionMultipleStages('1, 2')),
          findsOneWidget,
        );
      },
    );
  });

  group('Decision 4: Native text scaling & local CountdownRing clamp', () {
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
      'ReintroLogApp passes 3.0x OS scale unmodified and multiplies by 1.2 when largeText enabled',
      (tester) async {
        late TextScaler observed;
        final router = GoRouter(
          initialLocation: '/',
          routes: [
            GoRoute(
              path: '/',
              builder: (context, _) {
                observed = MediaQuery.textScalerOf(context);
                return const Scaffold(body: Text('Probe'));
              },
            ),
          ],
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              localeControllerProvider.overrideWithValue(
                _StaticSettingsController(),
              ),
              storageServiceProvider.overrideWithValue(storage),
              settingsRepositoryProvider.overrideWithValue(
                SettingsRepositoryImpl(storage.settingsDao),
              ),
            ],
            child: MediaQuery(
              data: const MediaQueryData(textScaler: TextScaler.linear(3.0)),
              child: ReintroLogApp(router: router),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(observed.scale(14.0), closeTo(42.0, 0.01));

        await storage.settingsDao.saveSettings(
          const AppSettings(
            hasAcceptedLegalTerms: true,
            hasCompletedOnboarding: true,
            legalTermsAcceptedVersion: 1,
            largeText: true,
          ),
        );
        final container = ProviderScope.containerOf(
          tester.element(find.text('Probe')),
        );
        container.invalidate(settingsProvider);
        await tester.pumpAndSettle();
        expect(observed.scale(14.0), closeTo(50.4, 0.01));
      },
    );

    testWidgets('CountdownRing renders cleanly at 3.0x text scale', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const Center(
            child: CountdownRing(
              remaining: Duration(minutes: 12, seconds: 34),
              total: Duration(minutes: 15),
            ),
          ),
          textScale: 3.0,
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('Decision 5: Adaptive dialogs and spinners', () {
    testWidgets(
      'confirmDestructiveAction renders CupertinoAlertDialog on iOS and AlertDialog on Android',
      (tester) async {
        await tester.pumpWidget(
          _wrap(
            Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => confirmDestructiveAction(
                  context,
                  title: 'Delete?',
                  message: 'Are you sure?',
                ),
                child: const Text('Open'),
              ),
            ),
            theme: AppTheme.light().copyWith(platform: TargetPlatform.iOS),
          ),
        );
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        expect(find.byType(CupertinoAlertDialog), findsOneWidget);
        expect(find.byType(CupertinoDialogAction), findsNWidgets(2));
        await tester.tap(find.text(enL10n.commonCancel));
        await tester.pumpAndSettle();

        await tester.pumpWidget(
          _wrap(
            Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => confirmDestructiveAction(
                  context,
                  title: 'Delete?',
                  message: 'Are you sure?',
                ),
                child: const Text('Open'),
              ),
            ),
            theme: AppTheme.light().copyWith(platform: TargetPlatform.android),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        expect(find.byType(AlertDialog), findsOneWidget);
        expect(find.byType(CupertinoAlertDialog), findsNothing);
      },
    );

    testWidgets(
      'LoadingStateView and ButtonSpinner render CupertinoActivityIndicator on iOS',
      (tester) async {
        await tester.pumpWidget(
          _wrap(
            const Column(
              children: [
                LoadingStateView(),
                ButtonSpinner(semanticLabel: 'Working'),
              ],
            ),
            theme: AppTheme.light().copyWith(platform: TargetPlatform.iOS),
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));
        expect(find.byType(CupertinoActivityIndicator), findsNWidgets(2));
      },
    );
  });

  group('P2 polish & virtualized lists', () {
    test('no em dashes or exclamation marks remain in any ARB value', () {
      const files = [
        'app_en.arb',
        'app_ms.arb',
        'app_ta.arb',
        'app_zh.arb',
        'app_zh_Hant.arb',
      ];
      final forbidden = RegExp(r'[—!！]');
      for (final file in files) {
        final map = jsonDecode(
          File('lib/l10n/$file').readAsStringSync(),
        ) as Map<String, dynamic>;
        for (final entry in map.entries) {
          if (entry.key.startsWith('@')) continue;
          expect(
            forbidden.hasMatch(entry.value.toString()),
            isFalse,
            reason:
                '$file key "${entry.key}" has forbidden punctuation: '
                '"${entry.value}"',
          );
        }
      }
    });

    testWidgets('in-progress indicator has no pulsing FadeTransition', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          SingleChildScrollView(
            child: TrialStageCard(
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
        ),
      );
      expect(find.text(enL10n.homeTimerInProgress), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(TrialStageCard),
          matching: find.byType(FadeTransition),
        ),
        findsNothing,
      );
    });

    testWidgets('FoodPickerTile accepts null onTap', (tester) async {
      const food = Food(
        id: 'f1',
        name: 'Milk',
        categoryId: 'c1',
        status: FoodStatus.untested,
      );
      await tester.pumpWidget(
        _wrap(const FoodPickerTile(food: food, onTap: null)),
      );
      final tile = tester.widget<ListTile>(find.byType(ListTile));
      expect(tile.onTap, isNull);
    });

    testWidgets(
      'CheckInSheet hides duplicate notes label while EditCheckInDialog keeps it',
      (tester) async {
        final storage = StorageService(
          database: AppDatabase.forTesting(NativeDatabase.memory()),
        );
        await storage.init();
        addTearDown(storage.close);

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
            child: _wrap(const CheckInSheet()),
          ),
        );
        await tester.tap(find.text(enL10n.moodFeltGood));
        await tester.pumpAndSettle();

        final notesField = tester.widget<PersonalNotesField>(
          find.byType(PersonalNotesField),
        );
        expect(notesField.showLabel, isFalse);

        await tester.pumpWidget(
          ProviderScope(
            key: const ValueKey('edit-dialog-scope'),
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
            ],
            child: _wrap(
              EditCheckInDialog(
                foodId: 'f1',
                checkIn: WellnessCheckIn(
                  id: 'ci-1',
                  timestamp: DateTime(2026, 1, 1),
                  mood: CheckInMood.good,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final editNotesField = tester.widget<PersonalNotesField>(
          find.byType(PersonalNotesField),
        );
        expect(editNotesField.showLabel, isTrue);
      },
    );

    testWidgets('OnboardingScreen birth row exposes button semantics', (
      tester,
    ) async {
      final storage = StorageService(
        database: AppDatabase.forTesting(NativeDatabase.memory()),
      );
      await storage.init();
      addTearDown(storage.close);

      final handle = tester.ensureSemantics();
      try {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              storageServiceProvider.overrideWithValue(storage),
              settingsRepositoryProvider.overrideWithValue(
                SettingsRepositoryImpl(storage.settingsDao),
              ),
            ],
            child: _wrap(const OnboardingScreen()),
          ),
        );
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byIcon(Icons.cake));
        await tester.pumpAndSettle();
        expect(
          tester.getSemantics(
            find.bySemanticsLabel(enL10n.onboardingAgeGateLabel),
          ),
          matchesSemantics(
            label: enL10n.onboardingAgeGateLabel,
            isButton: true,
            hasTapAction: true,
            hasEnabledState: true,
            isEnabled: true,
          ),
        );
      } finally {
        handle.dispose();
      }
    });

    testWidgets(
      'FoodDetailScreen, LegalDocumentScreen, CheckInTimelineSheet, and TrialHistoryDetailSheet use lazy delegates',
      (tester) async {
        final storage = StorageService(
          database: AppDatabase.forTesting(NativeDatabase.memory()),
        );
        await storage.init();
        addTearDown(storage.close);

        await storage.foodDao.saveCategory(
          const FoodCategory(id: 'c1', name: 'Dairy'),
        );
        await storage.foodDao.saveFood(
          const Food(
            id: 'f1',
            name: 'Milk',
            categoryId: 'c1',
            status: FoodStatus.successful,
          ),
        );
        await storage.trialHistoryDao.appendHistory(
          TrialHistoryEntry(
            id: 't1',
            foodId: 'f1',
            startedAt: DateTime(2026, 1, 1),
            endedAt: DateTime(2026, 1, 6),
            outcome: FoodStatus.successful,
            checkIns: [
              WellnessCheckIn(
                id: 'ci-1',
                timestamp: DateTime(2026, 1, 2),
                mood: CheckInMood.good,
                stage: TrialStage.halfTeaspoon,
              ),
            ],
          ),
        );

        Widget host(Widget child) => ProviderScope(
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
          child: _wrap(child),
        );

        await tester.pumpWidget(host(const FoodDetailScreen(foodId: 'f1')));
        await tester.pumpAndSettle();
        final sliverList = tester.widget<SliverList>(find.byType(SliverList));
        expect(sliverList.delegate, isA<SliverChildBuilderDelegate>());

        await tester.pumpWidget(
          host(
            const LegalDocumentScreen(type: LegalDocumentType.termsOfService),
          ),
        );
        await tester.pumpAndSettle();
        final legalList = tester.widget<ListView>(find.byType(ListView));
        expect(legalList.childrenDelegate, isA<SliverChildBuilderDelegate>());

        await tester.pumpWidget(
          host(const CheckInTimelineSheet(foodId: 'f1', foodName: 'Milk')),
        );
        await tester.pumpAndSettle();
        final timelineList = tester.widget<ListView>(find.byType(ListView));
        expect(
          timelineList.childrenDelegate,
          isA<SliverChildBuilderDelegate>(),
        );

        await tester.pumpWidget(
          host(
            const TrialHistoryDetailSheet(
              foodId: 'f1',
              foodName: 'Milk',
              trialId: 't1',
            ),
          ),
        );
        await tester.pumpAndSettle();
        final detailList = tester.widget<ListView>(find.byType(ListView));
        expect(detailList.childrenDelegate, isA<SliverChildBuilderDelegate>());
      },
    );
  });
}
