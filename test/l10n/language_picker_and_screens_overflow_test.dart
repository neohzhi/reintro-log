import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_controller.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/notification_permission_provider.dart';
import 'package:reintro_log/core/providers/package_info_provider.dart';
import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/app_settings.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/entities/notification_permission_status.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/food_vault/screens/food_vault_screen.dart';
import 'package:reintro_log/features/history/application/history_provider.dart';
import 'package:reintro_log/features/history/screens/history_screen.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/home/application/timer_provider.dart';
import 'package:reintro_log/features/home/screens/home_screen.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';
import 'package:reintro_log/features/settings/screens/settings_screen.dart';
import 'package:reintro_log/features/settings/widgets/language_accordion_card.dart';
import 'package:reintro_log/features/statistics/screens/statistics_screen.dart';
import 'package:reintro_log/features/wellness_checkin/screens/checkin_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_l10n_app.dart';

final _flagEmojiPattern = RegExp(r'[\u{1F1E6}-\u{1F1FF}]', unicode: true);

const _endonyms = <String>['English', 'Bahasa Melayu', 'தமிழ்', '简体中文', '繁體中文'];

class _FakeSettingsNotifier extends SettingsNotifier {
  @override
  Future<AppSettings> build() async => const AppSettings();
}

class _FakeActiveTrialNotifier extends ActiveTrialNotifier {
  _FakeActiveTrialNotifier(this._trial);
  final ActiveTrial? _trial;

  @override
  Future<ActiveTrial?> build() async => _trial;
}

class _FakeTrialCountdownNotifier extends TrialCountdownNotifier {
  @override
  Duration build() => const Duration(days: 3, hours: 4);
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });

  const sampleCategories = [
    FoodCategory(id: 'c1', name: 'Dairy'),
    FoodCategory(id: 'c2', name: 'Grains'),
  ];
  const sampleFoods = [
    Food(
      id: 'f1',
      name: 'Milk',
      categoryId: 'c1',
      status: FoodStatus.needsReview,
    ),
    Food(
      id: 'f2',
      name: 'Oats',
      categoryId: 'c2',
      status: FoodStatus.successful,
    ),
    Food(
      id: 'f3',
      name: 'Cheese',
      categoryId: 'c1',
      status: FoodStatus.untested,
    ),
  ];
  final sampleCheckIn = WellnessCheckIn(
    id: 'ci1',
    timestamp: DateTime(2026, 6, 15, 10, 30),
    mood: CheckInMood.bad,
    observationTags: const ['Digestive Discomfort', 'Headache'],
    intensity: 3,
    timeAfterEating: TimeAfterEating.thirtyTo60Min,
    stage: TrialStage.fiveDayObservation,
    note: 'Felt mild discomfort after lunch.',
  );
  final sampleActiveTrial = ActiveTrial(
    foodId: 'f1',
    trialStartedAt: DateTime(2026, 6, 12, 9, 0),
    stage: TrialStage.fiveDayObservation,
    stageStartedAt: DateTime(2026, 6, 13, 9, 0),
    stageDuration: const Duration(days: 5),
    stageComplete: false,
    timerStarted: true,
    fiveDayWindowStartedAt: DateTime(2026, 6, 13, 9, 0),
    checkIns: [sampleCheckIn],
  );
  final sampleHistory = [
    HistoryEntryWithFood(
      entry: TrialHistoryEntry(
        id: 'h1',
        foodId: 'f1',
        startedAt: DateTime(2026, 6, 1),
        endedAt: DateTime(2026, 6, 6),
        outcome: FoodStatus.needsReview,
        checkIns: [sampleCheckIn],
      ),
      food: sampleFoods[0],
    ),
    HistoryEntryWithFood(
      entry: TrialHistoryEntry(
        id: 'h2',
        foodId: 'f2',
        startedAt: DateTime(2026, 5, 10),
        endedAt: DateTime(2026, 5, 15),
        outcome: FoodStatus.successful,
        checkIns: const [],
      ),
      food: sampleFoods[1],
    ),
  ];

  Widget buildHost({
    required Locale locale,
    required LocaleController controller,
    required Widget home,
    ActiveTrial? activeTrial,
    ThemeData? theme,
    double textScale = 1.5,
  }) {
    return ProviderScope(
      overrides: [
        localeControllerProvider.overrideWithValue(controller),
        settingsProvider.overrideWith(_FakeSettingsNotifier.new),
        allFoodsProvider.overrideWith((ref) async => sampleFoods),
        allFoodCategoriesProvider.overrideWith((ref) async => sampleCategories),
        allHistoryWithFoodProvider.overrideWith((ref) async => sampleHistory),
        activeTrialProvider.overrideWith(
          () => _FakeActiveTrialNotifier(activeTrial),
        ),
        trialCountdownProvider.overrideWith(_FakeTrialCountdownNotifier.new),
        notificationPermissionStatusProvider.overrideWith(
          (ref) async =>
              const NotificationPermissionStatus(notificationsEnabled: true),
        ),
        packageInfoProvider.overrideWith(
          (ref) async => PackageInfo(
            appName: 'Reintro Log',
            packageName: 'com.reintrolog.app',
            version: '1.0.0',
            buildNumber: '1',
          ),
        ),
      ],
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => MaterialApp(
          theme: theme ?? AppTheme.light(),
          locale: controller.overrideLocale ?? locale,
          localizationsDelegates: kTestLocalizationsDelegates,
          supportedLocales: kSupportedLocales,
          localeListResolutionCallback: resolveAppLocaleList,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: home,
        ),
      ),
    );
  }

  for (final locale in kSupportedLocales) {
    final tag = locale.toLanguageTag();

    testWidgets(
      'LanguageAccordionCard expands, selects live, collapses with zero overflow in $tag at 1.5x',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final controller = LocaleController(initialSystemLocales: [locale]);

        await tester.pumpWidget(
          buildHost(
            locale: locale,
            controller: controller,
            home: const Scaffold(
              body: SafeArea(
                child: SingleChildScrollView(child: LanguageAccordionCard()),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Expand inline accordion.
        await tester.tap(find.byType(InkWell).first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        final l10n = lookupSafeAppLocalizations(locale);
        expect(find.text(l10n.languageSystemDefault), findsOneWidget);

        // All 5 native endonyms visible with zero flag emojis.
        for (final endonym in _endonyms) {
          expect(_flagEmojiPattern.hasMatch(endonym), isFalse);
          expect(find.text(endonym), findsWidgets);
        }

        // Select Bahasa Melayu (or English when already ms) and verify live update + collapse.
        final target = locale.languageCode == 'ms'
            ? const Locale('en')
            : const Locale('ms');
        await tester.ensureVisible(find.text(localeEndonym(target)).last);
        await tester.tap(find.text(localeEndonym(target)).last);
        await tester.pumpAndSettle();

        expect(controller.overrideLocale, target);
        expect(tester.takeException(), isNull);
        expect(find.text(l10n.languageSystemDefault), findsNothing);
      },
    );

    for (final dark in [false, true]) {
      testWidgets('Primary screens render zero RenderFlex overflows in $tag '
          '(${dark ? 'dark' : 'light'}) at 1.5x', (tester) async {
        SharedPreferences.setMockInitialValues({});
        tester.view.physicalSize = const Size(360, 640);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final theme = dark ? AppTheme.dark() : AppTheme.light();
        final mode = dark ? 'dark' : 'light';
        final controller = LocaleController(
          initialOverride: locale,
          initialSystemLocales: [locale],
        );

        // SettingsScreen (collapsed + expanded language picker).
        await tester.pumpWidget(
          buildHost(
            locale: locale,
            controller: controller,
            theme: theme,
            home: const SettingsScreen(),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          tester.takeException(),
          isNull,
          reason: '$tag $mode Settings collapsed',
        );

        await tester.ensureVisible(find.byType(LanguageAccordionCard));
        await tester.tap(
          find
              .descendant(
                of: find.byType(LanguageAccordionCard),
                matching: find.byType(InkWell),
              )
              .first,
        );
        await tester.pumpAndSettle();
        expect(
          tester.takeException(),
          isNull,
          reason: '$tag $mode Settings expanded',
        );

        // HomeScreen (empty).
        await tester.pumpWidget(
          buildHost(
            locale: locale,
            controller: controller,
            theme: theme,
            home: const HomeScreen(),
            activeTrial: null,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$tag $mode Home empty');

        // HomeScreen (active 5-day observation dashboard).
        // Use bounded pumps because `_InProgressIndicator` repeats indefinitely.
        await tester.pumpWidget(
          buildHost(
            locale: locale,
            controller: controller,
            theme: theme,
            home: const HomeScreen(),
            activeTrial: sampleActiveTrial,
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 600));
        expect(
          tester.takeException(),
          isNull,
          reason: '$tag $mode Home active',
        );

        // FoodVaultScreen.
        await tester.pumpWidget(
          buildHost(
            locale: locale,
            controller: controller,
            theme: theme,
            home: const FoodVaultScreen(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$tag $mode FoodVault');

        // CheckInSheet (with Felt Bad expanded).
        await tester.pumpWidget(
          buildHost(
            locale: locale,
            controller: controller,
            theme: theme,
            home: const CheckInSheet(),
            activeTrial: sampleActiveTrial,
          ),
        );
        await tester.pumpAndSettle();
        final badLabel = lookupSafeAppLocalizations(locale).moodFeltBad;
        await tester.ensureVisible(find.text(badLabel));
        await tester.tap(find.text(badLabel));
        await tester.pumpAndSettle();
        expect(
          tester.takeException(),
          isNull,
          reason: '$tag $mode CheckInSheet',
        );

        // StatisticsScreen.
        await tester.pumpWidget(
          buildHost(
            locale: locale,
            controller: controller,
            theme: theme,
            home: const StatisticsScreen(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$tag $mode Statistics');

        // HistoryScreen.
        await tester.pumpWidget(
          buildHost(
            locale: locale,
            controller: controller,
            theme: theme,
            home: const HistoryScreen(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$tag $mode History');
      });
    }
  }
}
