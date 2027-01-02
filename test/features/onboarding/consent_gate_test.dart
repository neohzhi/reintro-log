import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/core/widgets/app_select_field.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/repositories/settings_repository_impl.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_screen.dart';

import '../../l10n/test_l10n_app.dart';

void main() {
  late StorageService storage;

  setUp(() async {
    storage = StorageService(
      database: AppDatabase.forTesting(NativeDatabase.memory()),
    );
    await storage.init();
  });

  tearDown(() async => storage.close());

  Future<void> pumpGate(
    WidgetTester tester, {
    double textScale = 1,
    TargetPlatform platform = TargetPlatform.android,
    Size size = const Size(360, 640),
    bool highContrast = false,
    bool disableAnimations = false,
    ThemeData? theme,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          storageServiceProvider.overrideWithValue(storage),
          settingsRepositoryProvider.overrideWithValue(
            SettingsRepositoryImpl(storage.settingsDao),
          ),
        ],
        child: MaterialApp(
          theme: (theme ?? AppTheme.light(highContrast: highContrast)).copyWith(
            platform: platform,
          ),
          localizationsDelegates: kTestLocalizationsDelegates,
          supportedLocales: kSupportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(textScale),
              highContrast: highContrast,
              disableAnimations: disableAnimations,
            ),
            child: child!,
          ),
          home: const OnboardingScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final getStarted = find.widgetWithText(FilledButton, 'Get Started');
  final done = find.widgetWithText(FilledButton, 'Done');
  final ageCard = find.byIcon(Icons.cake);

  VoidCallback? getStartedAction(WidgetTester tester) =>
      tester.widget<FilledButton>(getStarted).onPressed;

  VoidCallback? doneAction(WidgetTester tester) =>
      tester.widget<FilledButton>(done).onPressed;

  // The gate scrolls, and at test font metrics (Ahem) part of it sits below
  // the 640dp fold, so bring each control into view before using it.
  Future<void> agree(WidgetTester tester) async {
    await tester.ensureVisible(find.byType(Checkbox));
    await tester.pump();
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
  }

  Future<void> openBirthSheet(WidgetTester tester) async {
    await tester.ensureVisible(ageCard);
    await tester.pump();
    await tester.tap(ageCard);
    await tester.pumpAndSettle();
  }

  // Wheel row height at text scale 1.0 (24 * 1.0 + 16).
  const rowExtent = 40.0;

  /// Moves an iOS wheel down [rows] rows from where it is. Row 0 is the blank
  /// "-"; month row 1 is January; year row 1 is this year, etc.
  Future<void> spin(
    WidgetTester tester, {
    required int wheel,
    required int rows,
  }) async {
    await tester.drag(
      find.byType(ListWheelScrollView).at(wheel),
      Offset(0, -rowExtent * rows),
    );
    await tester.pumpAndSettle();
  }

  const monthWheel = 0;
  const yearWheel = 1;

  /// Selects January in the Android shared AppSelectField dialog.
  Future<void> selectJanuaryDropdown(WidgetTester tester) async {
    await tester.tap(find.byType(AppSelectField<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('January').last);
    await tester.pumpAndSettle();
  }

  /// Answers the Android Material age check as "January, [yearsOld] years ago".
  Future<void> answerAge(WidgetTester tester, {required int yearsOld}) async {
    await openBirthSheet(tester);
    await selectJanuaryDropdown(tester);
    await tester.enterText(
      find.byType(TextField),
      '${DateTime.now().year - yearsOld}',
    );
    await tester.pump();
    await tester.tap(done);
    await tester.pumpAndSettle();
  }

  testWidgets('Get Started is disabled until consent and the age check pass', (
    tester,
  ) async {
    await pumpGate(tester);
    expect(getStartedAction(tester), isNull);

    await agree(tester);

    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
    // Consent alone is not enough: the age check has not been completed.
    expect(getStartedAction(tester), isNull);
  });

  testWidgets('the consent control is at least 48dp and fits at large text', (
    tester,
  ) async {
    await pumpGate(tester, textScale: 2);

    final size = tester.getSize(find.byType(Checkbox));
    expect(size.width, greaterThanOrEqualTo(48));
    expect(size.height, greaterThanOrEqualTo(48));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Get Started can be scrolled into view at large text', (
    tester,
  ) async {
    await pumpGate(tester, textScale: 2);

    await tester.ensureVisible(getStarted);
    await tester.pump();

    expect(getStarted, findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'legal links are dedicated >=48dp rows below checkbox with no overlap (P0-2)',
    (tester) async {
      await pumpGate(tester, textScale: 2);

      final checkboxRect = tester.getRect(find.byType(Checkbox));
      final termsFinder = find.ancestor(
        of: find.text(enL10n.aboutTermsNavTitle),
        matching: find.byType(InkWell),
      );
      final privacyFinder = find.ancestor(
        of: find.text(enL10n.aboutPrivacyNavTitle),
        matching: find.byType(InkWell),
      );

      expect(termsFinder, findsOneWidget);
      expect(privacyFinder, findsOneWidget);

      final termsRect = tester.getRect(termsFinder);
      final privacyRect = tester.getRect(privacyFinder);

      expect(termsRect.height, greaterThanOrEqualTo(48));
      expect(privacyRect.height, greaterThanOrEqualTo(48));
      expect(termsRect.top, greaterThanOrEqualTo(checkboxRect.bottom));
      expect(privacyRect.top, greaterThanOrEqualTo(termsRect.bottom));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Android birth sheet uses Material controls and validates year (P1-5)',
    (tester) async {
      await pumpGate(tester, platform: TargetPlatform.android);
      await openBirthSheet(tester);

      expect(find.byType(ListWheelScrollView), findsNothing);
      expect(find.byType(AppSelectField<int>), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);

      // Nothing is pre-selected: Done stays disabled.
      expect(doneAction(tester), isNull);

      await selectJanuaryDropdown(tester);
      expect(doneAction(tester), isNull, reason: 'month only');

      // Reopening the dialog after selection works cleanly.
      await tester.tap(find.byType(AppSelectField<int>));
      await tester.pumpAndSettle();
      final dialog = tester.widget<Dialog>(find.byType(Dialog));
      expect(dialog.backgroundColor!.a, 1.0);
      await tester.tap(find.text('February').last);
      await tester.pumpAndSettle();

      final minYear = DateTime.now().year - 119;
      final maxYear = DateTime.now().year;

      // Submitting an incomplete 3-digit year shows the validation error.
      await tester.enterText(find.byType(TextField), '200');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(
        find.text(enL10n.onboardingBirthYearRangeError(minYear, maxYear)),
        findsOneWidget,
      );
      expect(doneAction(tester), isNull, reason: 'incomplete year');

      await tester.enterText(find.byType(TextField), '${maxYear + 1}');
      await tester.pump();
      expect(
        find.text(enL10n.onboardingBirthYearRangeError(minYear, maxYear)),
        findsOneWidget,
      );
      expect(doneAction(tester), isNull, reason: 'invalid future year');

      await tester.enterText(find.byType(TextField), '${maxYear - 30}');
      await tester.pump();
      expect(
        find.text(enL10n.onboardingBirthYearRangeError(minYear, maxYear)),
        findsNothing,
      );
      expect(doneAction(tester), isNotNull, reason: 'valid month and year');
    },
  );

  testWidgets(
    'Android birth sheet handles 3.0x text, high contrast dark, reduced motion, and landscape',
    (tester) async {
      await pumpGate(
        tester,
        platform: TargetPlatform.android,
        size: const Size(640, 360),
        textScale: 3.0,
        highContrast: true,
        disableAnimations: true,
        theme: AppTheme.dark(highContrast: true),
      );
      await tester.ensureVisible(ageCard);
      await tester.pump();
      await tester.tap(ageCard);
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(find.byType(AppSelectField<int>), findsOneWidget);
      expect(find.text(enL10n.onboardingBirthYearHint), findsOneWidget);

      await tester.ensureVisible(find.byType(AppSelectField<int>));
      await tester.tap(find.byType(AppSelectField<int>));
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(find.byType(Dialog), findsOneWidget);
      final dialog = tester.widget<Dialog>(find.byType(Dialog));
      final shape = dialog.shape as RoundedRectangleBorder;
      expect(shape.side.width, 1.5);
    },
  );

  testWidgets('iOS birth sheet keeps Cupertino wheels starting blank', (
    tester,
  ) async {
    await pumpGate(tester, platform: TargetPlatform.iOS);
    await openBirthSheet(tester);

    expect(find.byType(ListWheelScrollView), findsNWidgets(2));
    // Nothing is pre-selected: tapping Done straight away must not pass.
    expect(doneAction(tester), isNull);

    await spin(tester, wheel: monthWheel, rows: 1);
    expect(doneAction(tester), isNull, reason: 'month only');

    await spin(tester, wheel: yearWheel, rows: 31);
    expect(doneAction(tester), isNotNull, reason: 'month and year');
  });

  testWidgets('dismissing the sheet untouched leaves the gate closed', (
    tester,
  ) async {
    await pumpGate(tester);
    await agree(tester);

    await openBirthSheet(tester);
    await tester.tapAt(const Offset(180, 20)); // barrier above the sheet
    await tester.pumpAndSettle();

    expect(getStartedAction(tester), isNull);
  });

  testWidgets('under 16 is blocked with an explanation', (tester) async {
    await pumpGate(tester);
    await agree(tester);

    await answerAge(tester, yearsOld: 15);

    expect(find.text(enL10n.onboardingAgeGateUnderageBody), findsOneWidget);
    expect(getStartedAction(tester), isNull);
  });

  testWidgets('16 or older passes regardless of the birth month', (
    tester,
  ) async {
    await pumpGate(tester);
    await agree(tester);

    // 17 years ago is at least 16 even in January (the month is only counted
    // once it has fully passed).
    await answerAge(tester, yearsOld: 17);

    expect(find.text(enL10n.onboardingAgeGateUnderageBody), findsNothing);
    expect(getStartedAction(tester), isNotNull);
  });
}
