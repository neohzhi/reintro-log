import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/providers/service_providers.dart';
import 'package:reintro_log/core/services/notification_service.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/core/widgets/notification_permission_sheet.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/repositories/food_repository_impl.dart';
import 'package:reintro_log/data/repositories/settings_repository_impl.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/entities/notification_permission_status.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_starter_kit_screen.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';

import '../../l10n/test_l10n_app.dart';

class _DisabledNotifications extends NotificationService {
  int requestPermissionCalls = 0;

  @override
  Future<NotificationPermissionStatus> checkPermissionStatus() async =>
      const NotificationPermissionStatus(notificationsEnabled: false);

  @override
  Future<NotificationPermissionStatus> requestPermission() async {
    requestPermissionCalls++;
    return const NotificationPermissionStatus(notificationsEnabled: false);
  }
}

void main() {
  late StorageService storage;

  setUp(() async {
    storage = StorageService(
      database: AppDatabase.forTesting(NativeDatabase.memory()),
    );
    await storage.init();
  });

  tearDown(() async {
    await storage.close();
  });

  testWidgets(
    'Starter Kit Skip completes onboarding and goes home even with foods added (AUDIT-18)',
    (tester) async {
      await storage.foodDao.saveCategory(
        const FoodCategory(id: 'c1', name: 'Dairy'),
      );
      await storage.foodDao.saveFood(
        const Food(
          id: 'f1',
          name: 'Custom Food',
          categoryId: 'c1',
          status: FoodStatus.untested,
        ),
      );

      final router = GoRouter(
        initialLocation: '/onboarding/starter-kit',
        routes: [
          GoRoute(
            path: '/onboarding/starter-kit',
            builder: (_, _) => const OnboardingStarterKitScreen(),
          ),
          GoRoute(
            path: '/onboarding/first-trial',
            builder: (_, _) => const Scaffold(body: Text('First Trial')),
          ),
          GoRoute(
            path: '/',
            builder: (_, _) => const Scaffold(body: Text('Home')),
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            storageServiceProvider.overrideWithValue(storage),
            foodRepositoryProvider.overrideWithValue(
              FoodRepositoryImpl(storage.foodDao),
            ),
            settingsRepositoryProvider.overrideWithValue(
              SettingsRepositoryImpl(storage.settingsDao),
            ),
          ],
          child: MaterialApp.router(
            theme: AppTheme.light(),
            localizationsDelegates: kTestLocalizationsDelegates,
            supportedLocales: kSupportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text(enL10n.commonSkip));
      await tester.pumpAndSettle();

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('First Trial'), findsNothing);
      final saved = await storage.settingsDao.getSettings();
      expect(saved.hasCompletedOnboarding, isTrue);
    },
  );

  testWidgets(
    'Notification primer Not Now leaves hasRequestedNotificationPermission false (AUDIT-06)',
    (tester) async {
      final notifications = _DisabledNotifications();
      late WidgetRef capturedRef;

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            settingsRepositoryProvider.overrideWithValue(
              SettingsRepositoryImpl(storage.settingsDao),
            ),
            notificationServiceProvider.overrideWithValue(notifications),
          ],
          child: MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: kTestLocalizationsDelegates,
            supportedLocales: kSupportedLocales,
            home: Scaffold(
              body: Consumer(
                builder: (context, ref, _) {
                  capturedRef = ref;
                  return ElevatedButton(
                    onPressed: () =>
                        maybePrimeNotificationPermission(context, capturedRef),
                    child: const Text('Prime'),
                  );
                },
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await capturedRef.read(settingsProvider.future);

      await tester.tap(find.text('Prime'));
      await tester.pumpAndSettle();
      expect(find.text(enL10n.notifPrimerNotNowCta), findsOneWidget);

      await tester.tap(find.text(enL10n.notifPrimerNotNowCta));
      await tester.pumpAndSettle();

      expect(notifications.requestPermissionCalls, 0);
      final saved = await storage.settingsDao.getSettings();
      expect(saved.hasSeenNotificationPrimer, isTrue);
      expect(saved.hasRequestedNotificationPermission, isFalse);
    },
  );

  testWidgets(
    'Starter kit stages chip selections, supports deselect, and persists on Continue (P1-7)',
    (tester) async {
      final router = GoRouter(
        initialLocation: '/onboarding/starter-kit',
        routes: [
          GoRoute(
            path: '/onboarding/starter-kit',
            builder: (_, _) => const OnboardingStarterKitScreen(),
          ),
          GoRoute(
            path: '/onboarding/first-trial',
            builder: (_, _) => const Scaffold(body: Text('First Trial')),
          ),
          GoRoute(
            path: '/',
            builder: (_, _) => const Scaffold(body: Text('Home')),
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            storageServiceProvider.overrideWithValue(storage),
            foodRepositoryProvider.overrideWithValue(
              FoodRepositoryImpl(storage.foodDao),
            ),
            settingsRepositoryProvider.overrideWithValue(
              SettingsRepositoryImpl(storage.settingsDao),
            ),
          ],
          child: MaterialApp.router(
            theme: AppTheme.light(),
            localizationsDelegates: kTestLocalizationsDelegates,
            supportedLocales: kSupportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Select Milk and Eggs — nothing written to DB yet.
      await tester.tap(find.text(enL10n.starterFoodMilk));
      await tester.pump();
      await tester.tap(find.text(enL10n.starterFoodEggs));
      await tester.pump();
      expect(await storage.foodDao.getAllFoods(), isEmpty);

      // Deselect Eggs before saving.
      await tester.tap(find.text(enL10n.starterFoodEggs));
      await tester.pump();
      expect(find.text(enL10n.starterKitContinueCta(1)), findsOneWidget);

      // Tap Continue — persists only Milk and goes to First Trial.
      final continueBtn = find.text(enL10n.starterKitContinueCta(1));
      await tester.scrollUntilVisible(
        continueBtn,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(continueBtn);
      await tester.pumpAndSettle();

      expect(find.text('First Trial'), findsOneWidget);
      final foods = await storage.foodDao.getAllFoods();
      expect(foods.map((f) => f.name), [enL10n.starterFoodMilk]);
    },
  );

  testWidgets(
    'Starter kit Skip does not persist staged chip selections (P1-7)',
    (tester) async {
      final router = GoRouter(
        initialLocation: '/onboarding/starter-kit',
        routes: [
          GoRoute(
            path: '/onboarding/starter-kit',
            builder: (_, _) => const OnboardingStarterKitScreen(),
          ),
          GoRoute(
            path: '/',
            builder: (_, _) => const Scaffold(body: Text('Home')),
          ),
        ],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            storageServiceProvider.overrideWithValue(storage),
            foodRepositoryProvider.overrideWithValue(
              FoodRepositoryImpl(storage.foodDao),
            ),
            settingsRepositoryProvider.overrideWithValue(
              SettingsRepositoryImpl(storage.settingsDao),
            ),
          ],
          child: MaterialApp.router(
            theme: AppTheme.light(),
            localizationsDelegates: kTestLocalizationsDelegates,
            supportedLocales: kSupportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text(enL10n.starterFoodMilk));
      await tester.pump();
      await tester.tap(find.text(enL10n.commonSkip));
      await tester.pumpAndSettle();

      expect(find.text('Home'), findsOneWidget);
      expect(await storage.foodDao.getAllFoods(), isEmpty);
    },
  );

  testWidgets(
    'Notification primer dismisses cleanly on Back and barrier tap (P1-4)',
    (tester) async {
      final notifications = _DisabledNotifications();
      NotificationPrimerChoice? choiceFromBack;
      NotificationPrimerChoice? choiceFromBarrier;

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            settingsRepositoryProvider.overrideWithValue(
              SettingsRepositoryImpl(storage.settingsDao),
            ),
            notificationServiceProvider.overrideWithValue(notifications),
          ],
          child: MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: kTestLocalizationsDelegates,
            supportedLocales: kSupportedLocales,
            home: Scaffold(
              body: Column(
                children: [
                  Builder(
                    builder: (context) => ElevatedButton(
                      onPressed: () async {
                        choiceFromBack = await showNotificationPermissionPrimer(
                          context,
                        );
                      },
                      child: const Text('Open Back'),
                    ),
                  ),
                  Builder(
                    builder: (context) => ElevatedButton(
                      onPressed: () async {
                        choiceFromBarrier =
                            await showNotificationPermissionPrimer(context);
                      },
                      child: const Text('Open Barrier'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Dismiss via Back.
      await tester.tap(find.text('Open Back'));
      await tester.pumpAndSettle();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(choiceFromBack, NotificationPrimerChoice.notNow);
      expect(find.text(enL10n.notifPrimerTitle), findsNothing);

      // Dismiss via barrier tap.
      await tester.tap(find.text('Open Barrier'));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();
      expect(choiceFromBarrier, NotificationPrimerChoice.notNow);
      expect(find.text(enL10n.notifPrimerTitle), findsNothing);
      expect(notifications.requestPermissionCalls, 0);
    },
  );
}
