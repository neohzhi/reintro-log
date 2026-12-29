import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:reintro_log/core/l10n/locale_controller.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/services/export_service.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });

  group('resolveAppLocaleList (script & regional resolution)', () {
    test('maps regional and script locales accurately', () {
      expect(
        resolveAppLocaleList(const [Locale('zh', 'MY')], kSupportedLocales),
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      );
      expect(
        resolveAppLocaleList(const [Locale('zh', 'SG')], kSupportedLocales),
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      );
      expect(
        resolveAppLocaleList(const [Locale('zh', 'CN')], kSupportedLocales),
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      );
      expect(
        resolveAppLocaleList(const [
          Locale.fromSubtags(
            languageCode: 'zh',
            scriptCode: 'Hans',
            countryCode: 'TW',
          ),
        ], kSupportedLocales),
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
      );
      expect(
        resolveAppLocaleList(const [Locale('zh', 'TW')], kSupportedLocales),
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
      );
      expect(
        resolveAppLocaleList(const [Locale('zh', 'HK')], kSupportedLocales),
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
      );
      expect(
        resolveAppLocaleList(const [Locale('zh', 'MO')], kSupportedLocales),
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
      );
      expect(
        resolveAppLocaleList(const [
          Locale.fromSubtags(
            languageCode: 'zh',
            scriptCode: 'Hant',
            countryCode: 'CN',
          ),
        ], kSupportedLocales),
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
      );
      expect(
        resolveAppLocaleList(const [Locale('ms', 'SG')], kSupportedLocales),
        const Locale('ms'),
      );
      expect(
        resolveAppLocaleList(const [Locale('en', 'MY')], kSupportedLocales),
        const Locale('en'),
      );
      expect(
        resolveAppLocaleList(const [Locale('en', 'GB')], kSupportedLocales),
        const Locale('en'),
      );
      expect(
        resolveAppLocaleList(const [Locale('ta', 'SG')], kSupportedLocales),
        const Locale('ta'),
      );
      expect(
        resolveAppLocaleList(const [Locale('fr', 'FR')], kSupportedLocales),
        const Locale('en'),
      );
      expect(
        resolveAppLocaleList(const [], kSupportedLocales),
        const Locale('en'),
      );
      expect(resolveAppLocaleList(null, kSupportedLocales), const Locale('en'));
    });
  });

  group('LocaleController persistence & corrupt storage fallback', () {
    for (final bad in <Object>['xx_BAD', '', 'ja', 123, true]) {
      test('falls back silently to System Default (null) for $bad', () async {
        SharedPreferences.setMockInitialValues({kAppLocalePrefsKey: bad});
        final controller = LocaleController();
        await controller.load(systemLocales: const [Locale('zh', 'MY')]);

        expect(controller.overrideLocale, isNull);
        expect(
          controller.resolvedLocale,
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        );
      });
    }

    test('persists explicit locale override and reloads cleanly', () async {
      SharedPreferences.setMockInitialValues({});
      final controller = LocaleController();
      await controller.load(systemLocales: const [Locale('en')]);

      const traditional = Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
      );
      await controller.setLocale(traditional);
      expect(controller.overrideLocale, traditional);
      expect(controller.resolvedLocale, traditional);

      final reloaded = LocaleController();
      await reloaded.load(systemLocales: const [Locale('en')]);
      expect(reloaded.overrideLocale, traditional);
    });

    test(
      'System Default removes persisted key and tracks live OS updates',
      () async {
        SharedPreferences.setMockInitialValues({kAppLocalePrefsKey: 'ms'});
        final controller = LocaleController();
        await controller.load(systemLocales: const [Locale('en')]);
        expect(controller.overrideLocale, const Locale('ms'));

        await controller.setLocale(null);
        expect(controller.overrideLocale, isNull);
        final prefs = await SharedPreferences.getInstance();
        expect(prefs.containsKey(kAppLocalePrefsKey), isFalse);

        controller.onSystemLocalesChanged(const [Locale('ta', 'MY')]);
        expect(controller.resolvedLocale, const Locale('ta'));
      },
    );
  });

  group('context-free lookupSafeAppLocalizations & DisplayFormat', () {
    test(
      'resolves without BuildContext for all supported and regional locales',
      () {
        for (final locale in [
          ...kSupportedLocales,
          const Locale('zh', 'MY'),
          const Locale('zh', 'TW'),
          const Locale('ms', 'SG'),
          const Locale('fr'),
          null,
        ]) {
          final l10n = lookupSafeAppLocalizations(locale);
          expect(l10n.localeName, isNotEmpty);
        }
      },
    );

    test('formats dates, times, months, and numbers across all 5 locales', () {
      final sample = DateTime(2026, 6, 15, 15, 45);
      for (final locale in kSupportedLocales) {
        expect(intlLocaleTag(locale), isNotEmpty);
        expect(DisplayFormat.date(sample, locale), isNotEmpty);
        expect(DisplayFormat.time(sample, locale), isNotEmpty);
        expect(DisplayFormat.dateTime(sample, locale), contains('·'));
        expect(DisplayFormat.monthName(1, locale), isNotEmpty);
        expect(DisplayFormat.integer(42, locale), isNotEmpty);
        expect(DisplayFormat.decimal(3.4, locale), isNotEmpty);
        expect(DisplayFormat.percent(75, locale), isNotEmpty);
      }
    });
  });

  group('ExportService localization & canonical JSON integrity', () {
    const category = FoodCategory(id: 'k1', name: 'Dairy');
    const food = Food(
      id: 'f1',
      name: 'Cheese',
      categoryId: 'k1',
      status: FoodStatus.needsReview,
    );
    final entry = TrialHistoryEntry(
      id: 'h1',
      foodId: 'f1',
      startedAt: DateTime.utc(2026, 1, 1),
      endedAt: DateTime.utc(2026, 1, 8),
      outcome: FoodStatus.needsReview,
      checkIns: [
        WellnessCheckIn(
          id: 'c1',
          timestamp: DateTime.utc(2026, 1, 2),
          mood: CheckInMood.bad,
          stage: TrialStage.halfTeaspoon,
          observationTags: const ['Digestive Discomfort'],
          note: 'user typed note stays untouched',
          intensity: 3,
          timeAfterEating: TimeAfterEating.thirtyTo60Min,
        ),
      ],
    );

    test('buildCsvExport resolves localized headers & labels per locale', () {
      final enCsv = ExportService.buildCsvExport(
        foods: const [food],
        categories: const [category],
        history: [entry],
        locale: const Locale('en'),
      );
      expect(enCsv, contains('Trial Outcome'));
      expect(enCsv, contains('Needs Review'));
      expect(enCsv, contains('Digestive Discomfort'));
      expect(enCsv, contains('user typed note stays untouched'));

      final msCsv = ExportService.buildCsvExport(
        foods: const [food],
        categories: const [category],
        history: [entry],
        locale: const Locale('ms'),
      );
      expect(msCsv, contains('Keputusan Percubaan'));
      expect(msCsv, contains('Perlu Semakan'));
      expect(msCsv, contains('Ketidakselesaan Pencernaan'));
      expect(msCsv, contains('user typed note stays untouched'));

      final zhCsv = ExportService.buildCsvExport(
        foods: const [food],
        categories: const [category],
        history: [entry],
        locale: const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
        ),
      );
      expect(zhCsv, contains('试吃结果'));
      expect(zhCsv, contains('需要留意'));
      expect(zhCsv, contains('消化不适'));
      expect(zhCsv, contains('user typed note stays untouched'));
    });

    test('buildJsonExport stays canonical regardless of display locale', () {
      final json = ExportService.buildJsonExport(
        foods: const [food],
        categories: const [category],
        history: [entry],
      );
      expect(json, contains('"status": "needsReview"'));
      expect(json, contains('"outcome": "needsReview"'));
      expect(json, contains('"mood": "bad"'));
      expect(json, contains('"stage": "halfTeaspoon"'));
      expect(json, contains('"Digestive Discomfort"'));
    });

    test(
      'buildCsvExport uses localized deleted-food label instead of foodId',
      () {
        final orphanEntry = TrialHistoryEntry(
          id: 'h-orphan',
          foodId: 'deleted-internal-id-123',
          startedAt: DateTime.utc(2026, 2, 1),
          endedAt: DateTime.utc(2026, 2, 6),
          outcome: FoodStatus.needsReview,
          checkIns: const [],
        );
        for (final locale in kSupportedLocales) {
          final l10n = lookupSafeAppLocalizations(locale);
          final csv = ExportService.buildCsvExport(
            foods: const [],
            categories: const [],
            history: [orphanEntry],
            locale: locale,
          );
          expect(csv, contains(l10n.commonDeletedFoodName));
          expect(csv, isNot(contains('deleted-internal-id-123')));
        }
      },
    );
  });

  group('native platform parity', () {
    final expected = {for (final l in kSupportedLocales) l.toLanguageTag()};

    test('Android locales_config.xml, Manifest, and Gradle are aligned', () {
      final xml = File('android/app/src/main/res/xml/locales_config.xml')
          .readAsStringSync();
      final listed = RegExp(r'<locale\s+android:name="([^"]+)"')
          .allMatches(xml)
          .map((m) => m.group(1)!)
          .toSet();
      expect(listed, expected);

      final manifest = File('android/app/src/main/AndroidManifest.xml')
          .readAsStringSync();
      expect(manifest, contains('android:localeConfig="@xml/locales_config"'));

      final gradle = File('android/app/build.gradle.kts').readAsStringSync();
      expect(gradle, isNot(contains('generateLocaleConfig = true')));
    });

    test('iOS Info.plist CFBundleLocalizations matches supported locales', () {
      final plist = File('ios/Runner/Info.plist').readAsStringSync();
      final block = RegExp(
        r'<key>CFBundleLocalizations</key>\s*<array>(.*?)</array>',
        dotAll: true,
      ).firstMatch(plist);
      expect(block, isNotNull);
      final listed = RegExp(r'<string>([^<]+)</string>')
          .allMatches(block!.group(1)!)
          .map((m) => m.group(1)!)
          .toSet();
      expect(listed, expected);
    });
  });
}
