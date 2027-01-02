import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/repositories/settings_repository_impl.dart';
import 'package:reintro_log/domain/entities/app_settings.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_first_trial_screen.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_starter_kit_screen.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_tour_screen.dart';
import 'package:reintro_log/data/repositories/food_repository_impl.dart';

import '../../l10n/test_l10n_app.dart';

Future<void> _pumpTour(
  WidgetTester tester, {
  required ThemeData theme,
  double textScale = 1,
  Size size = const Size(360, 640),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      theme: theme,
      localizationsDelegates: kTestLocalizationsDelegates,
      supportedLocales: kSupportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: const OnboardingTourScreen(),
    ),
  );
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  const titles = [
    'Guided Trials',
    'Wellness Check-Ins',
    'Review Trial Outcomes',
  ];

  final scenarios = <String, (ThemeData, double, Size)>{
    'light, 1x text, small phone': (AppTheme.light(), 1, const Size(320, 568)),
    'dark, 1x text': (AppTheme.dark(), 1, const Size(360, 640)),
    'light, 2x text': (AppTheme.light(), 2, const Size(360, 640)),
    'dark, high contrast, 1.5x text': (
      AppTheme.dark(highContrast: true),
      1.5,
      const Size(360, 640),
    ),
  };

  for (final entry in scenarios.entries) {
    testWidgets('overview builds without errors: ${entry.key}', (tester) async {
      final (theme, scale, size) = entry.value;
      await _pumpTour(tester, theme: theme, textScale: scale, size: size);

      for (final title in titles) {
        expect(find.text(title), findsOneWidget);
      }
      expect(find.text('SAMPLE'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('previews are described once and are not interactive', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await _pumpTour(tester, theme: AppTheme.light());

    expect(
      find.bySemanticsLabel(RegExp('^Sample of a trial in progress')),
      findsOneWidget,
    );
    expect(find.text('Oats'), findsOneWidget);

    await tester.tap(find.text('Oats'), warnIfMissed: false);
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('Guided Trials'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('first-run tour shows Continue without duplicate Skip (P1-6)', (
    tester,
  ) async {
    await _pumpTour(tester, theme: AppTheme.light());

    expect(find.text('Skip'), findsNothing);
    expect(find.text('Continue'), findsOneWidget);
    expect(find.text('Get Started'), findsNothing);
  });

  testWidgets('Back steps cleanly through onboarding flow (P1-8)', (
    tester,
  ) async {
    final storage = StorageService(
      database: AppDatabase.forTesting(NativeDatabase.memory()),
    );
    await storage.init();
    addTearDown(storage.close);

    final router = GoRouter(
      initialLocation: '/onboarding/tour',
      routes: [
        GoRoute(
          path: '/onboarding/tour',
          builder: (_, _) => const OnboardingTourScreen(),
        ),
        GoRoute(
          path: '/onboarding/starter-kit',
          builder: (_, _) => const OnboardingStarterKitScreen(),
        ),
        GoRoute(
          path: '/onboarding/first-trial',
          builder: (_, _) => const OnboardingFirstTrialScreen(),
        ),
      ],
    );

    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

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

    // Tour -> Starter Kit via Continue.
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingStarterKitScreen), findsOneWidget);

    // Select a starter food and proceed to First Trial.
    final milkChip = find.text(enL10n.starterFoodMilk);
    await tester.scrollUntilVisible(
      milkChip,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(milkChip);
    await tester.pumpAndSettle();
    final continueBtn = find.text(enL10n.starterKitContinueCta(1));
    await tester.scrollUntilVisible(
      continueBtn,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(continueBtn);
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingFirstTrialScreen), findsOneWidget);

    // Back -> Starter Kit.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingStarterKitScreen), findsOneWidget);

    // Back -> Tour.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingTourScreen), findsOneWidget);
  });

  group('replay from Settings', () {
    late StorageService storage;

    setUp(() async {
      storage = StorageService(
        database: AppDatabase.forTesting(NativeDatabase.memory()),
      );
      await storage.init();
      await storage.settingsDao.saveSettings(
        AppSettings(
          hasAcceptedLegalTerms: true,
          hasCompletedOnboarding: true,
          legalTermsAcceptedVersion: 1,
          legalTermsAcceptedAtMillis: DateTime.utc(
            2026,
            11,
            15,
            12,
          ).millisecondsSinceEpoch,
        ),
      );
    });

    tearDown(() async => storage.close());

    Future<GoRouter> pumpReplay(WidgetTester tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final router = GoRouter(
        initialLocation: '/settings',
        routes: [
          GoRoute(
            path: '/settings',
            builder: (_, _) => Scaffold(
              body: Builder(
                builder: (context) => TextButton(
                  onPressed: () => context.push('/replay'),
                  child: const Text('open replay'),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/replay',
            builder: (_, _) => const OnboardingTourScreen(replay: true),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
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
      await tester.tap(find.text('open replay'));
      await tester.pumpAndSettle();
      return router;
    }

    testWidgets('shows the agreed state and Done simply returns', (
      tester,
    ) async {
      await pumpReplay(tester);

      expect(
        find.textContaining('You agreed to the Terms of Service'),
        findsOneWidget,
      );
      expect(find.text('Done'), findsOneWidget);
      expect(find.text('Get Started'), findsNothing);

      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();

      expect(find.text('open replay'), findsOneWidget);
    });

    testWidgets('replay hides Skip and Back returns to Settings', (
      tester,
    ) async {
      await pumpReplay(tester);
      expect(find.text('Skip'), findsNothing);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('open replay'), findsOneWidget);
    });
  });
}
