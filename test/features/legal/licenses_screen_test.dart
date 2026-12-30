import 'package:drift/native.dart';
import 'package:flutter/foundation.dart'
    show LicenseEntryWithLineBreaks, LicenseRegistry;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:reintro_log/app/router.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/package_info_provider.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/repositories/settings_repository_impl.dart';
import 'package:reintro_log/features/legal/licenses_screen.dart';
import 'package:reintro_log/features/settings/screens/about_screen.dart';

import '../../l10n/test_l10n_app.dart';

Future<void> _pumpLicenses(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  ThemeData? theme,
  double textScale = 1.0,
}) async {
  tester.view.physicalSize = const Size(360, 640);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      theme: theme ?? AppTheme.light(),
      locale: locale,
      localizationsDelegates: kTestLocalizationsDelegates,
      supportedLocales: kSupportedLocales,
      localeListResolutionCallback: resolveAppLocaleList,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: const LicensesScreen(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('license header lines are not treated as package names', () {
    for (final junk in [
      '',
      'Apache License',
      'Version 2.0, January 2004',
      'http://www.apache.org/licenses/',
      '## License',
      'MIT License',
    ]) {
      expect(isPlausiblePackageName(junk), isFalse, reason: '"$junk"');
    }
    for (final real in [
      'abseil-cpp',
      '_fe_analyzer_shared',
      'flutter',
      'angle',
    ]) {
      expect(isPlausiblePackageName(real), isTrue, reason: real);
    }
  });

  test('junk-only entries go to "other"; no license text is dropped', () {
    final grouped = groupLicenses([
      const LicenseEntryWithLineBreaks([
        '',
        'Apache License',
      ], 'junk-only text'),
      const LicenseEntryWithLineBreaks([
        '  zeta ',
        'Apache License',
      ], 'zeta text'),
      const LicenseEntryWithLineBreaks(['alpha', 'zeta'], 'shared text'),
    ]);

    expect(grouped.byPackage.keys.toList(), ['alpha', 'zeta']);
    expect(grouped.byPackage['zeta']!.length, 2);
    expect(grouped.other.length, 1);
  });

  testWidgets(
    'opens LicensesScreen from AboutScreen and shows license detail',
    (tester) async {
      LicenseRegistry.addLicense(() async* {
        yield const LicenseEntryWithLineBreaks(<String>[
          'test-sample-pkg',
        ], 'Sample license body for widget test.');
      });

      final storage = StorageService(
        database: AppDatabase.forTesting(NativeDatabase.memory()),
      );
      await storage.init();
      addTearDown(storage.close);

      final router = GoRouter(
        initialLocation: '/settings/about',
        routes: [
          GoRoute(
            path: '/settings/about',
            builder: (_, _) => const AboutScreen(),
          ),
          GoRoute(
            path: '/legal/licenses',
            name: legalLicensesRouteName,
            builder: (_, _) => const LicensesScreen(),
          ),
        ],
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            storageServiceProvider.overrideWithValue(storage),
            settingsRepositoryProvider.overrideWithValue(
              SettingsRepositoryImpl(storage.settingsDao),
            ),
            packageInfoProvider.overrideWith(
              (_) async => PackageInfo(
                appName: 'Reintro Log',
                packageName: 'com.neohkaizhi.reintro_log',
                version: '1.0.0',
                buildNumber: '1',
              ),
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

      final licensesRow = find.text('Open-Source Licenses');
      await tester.scrollUntilVisible(licensesRow, 300);
      await tester.pumpAndSettle();
      await tester.tap(licensesRow);
      await tester.pumpAndSettle();

      expect(find.byType(LicensesScreen), findsOneWidget);
      expect(tester.takeException(), isNull);

      final pkgTile = find.text('test-sample-pkg');
      await tester.scrollUntilVisible(
        pkgTile,
        300,
        scrollable: find.byType(Scrollable),
      );
      await tester.pumpAndSettle();
      await tester.tap(pkgTile);
      await tester.pumpAndSettle();

      expect(find.text('Sample license body for widget test.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  for (final locale in kSupportedLocales) {
    for (final dark in [false, true]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets(
          'LicensesScreen renders without overflow in '
          '${locale.toLanguageTag()} (${dark ? 'dark' : 'light'}, ${scale}x)',
          (tester) async {
            final l10n = lookupSafeAppLocalizations(locale);
            await _pumpLicenses(
              tester,
              locale: locale,
              theme: dark ? AppTheme.dark() : AppTheme.light(),
              textScale: scale,
            );
            expect(find.text(l10n.aboutLicensesNavTitle), findsOneWidget);
            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  }
}
