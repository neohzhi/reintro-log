import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/constants/legal_copy.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/features/legal/localized_legal_content.dart';
import 'package:reintro_log/features/legal/screens/legal_document_screen.dart';

import '../../l10n/test_l10n_app.dart';

Future<void> _pump(
  WidgetTester tester,
  LegalDocumentType type, {
  Locale locale = const Locale('en'),
  double textScale = 1,
  ThemeData? theme,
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
      home: LegalDocumentScreen(type: type),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  for (final type in LegalDocumentType.values) {
    for (final scale in [1.0, 2.0]) {
      for (final dark in [false, true]) {
        testWidgets('$type renders without overflow at 360dp, ${scale}x text, '
            '${dark ? 'dark' : 'light'}', (tester) async {
          await _pump(
            tester,
            type,
            textScale: scale,
            theme: dark ? AppTheme.dark() : AppTheme.light(),
          );

          expect(tester.takeException(), isNull);
          expect(find.textContaining('Last updated'), findsOneWidget);
          expect(find.byType(SelectionArea), findsOneWidget);
        });
      }
    }
  }

  testWidgets('app bar actions are at least 48dp', (tester) async {
    await _pump(tester, LegalDocumentType.privacyPolicy);

    for (final tooltip in ['Copy text', 'Email support']) {
      final tooltipFinder = find.byTooltip(tooltip);
      // Fails with a clear message if the tooltip matches 0 or 2+ widgets.
      expect(tooltipFinder, findsOneWidget, reason: tooltip);
      final buttonFinder = find.ancestor(
        of: tooltipFinder,
        matching: find.byType(IconButton),
      );
      expect(buttonFinder, findsOneWidget, reason: '$tooltip IconButton');
      final size = tester.getSize(buttonFinder);
      expect(size.width, greaterThanOrEqualTo(48), reason: tooltip);
      expect(size.height, greaterThanOrEqualTo(48), reason: tooltip);
    }
  });

  testWidgets('copy puts the document on the clipboard', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );

    await _pump(tester, LegalDocumentType.privacyPolicy);

    await tester.tap(find.byTooltip('Copy text'));
    // Let the mocked channel round trip finish, then build the SnackBar.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(copied, isNotNull, reason: 'Clipboard.setData was never called');
    expect(copied, contains(enL10n.aboutPrivacyNavTitle));
    expect(copied, contains(LegalCopy.privacyPolicy.first.heading));
    expect(find.text('Copied to clipboard.'), findsOneWidget);
  });

  test('English ARB legal copy matches canonical LegalCopy verbatim', () {
    final terms = localizedTermsOfService(enL10n);
    expect(terms.length, LegalCopy.termsOfService.length);
    for (var i = 0; i < terms.length; i++) {
      expect(terms[i].heading, LegalCopy.termsOfService[i].heading);
      expect(terms[i].body, LegalCopy.termsOfService[i].body);
    }

    final privacy = localizedPrivacyPolicy(enL10n);
    expect(privacy.length, LegalCopy.privacyPolicy.length);
    for (var i = 0; i < privacy.length; i++) {
      expect(privacy[i].heading, LegalCopy.privacyPolicy[i].heading);
      expect(privacy[i].body, LegalCopy.privacyPolicy[i].body);
    }
  });

  test(
    'Chinese scripts resolve to distinct Simplified vs Traditional legal copy',
    () {
      final zhCn = lookupSafeAppLocalizations(const Locale('zh', 'CN'));
      final zhMy = lookupSafeAppLocalizations(const Locale('zh', 'MY'));
      final zhTw = lookupSafeAppLocalizations(const Locale('zh', 'TW'));
      expect(
        localizedTermsOfService(zhCn).first.heading,
        localizedTermsOfService(zhMy).first.heading,
      );
      expect(
        localizedTermsOfService(zhCn).first.heading,
        isNot(localizedTermsOfService(zhTw).first.heading),
      );
      expect(
        localizedPrivacyPolicy(zhCn).first.body,
        isNot(localizedPrivacyPolicy(zhTw).first.body),
      );
    },
  );

  for (final locale in kSupportedLocales.where((l) => l.languageCode != 'en')) {
    for (final dark in [false, true]) {
      for (final type in LegalDocumentType.values) {
        testWidgets('$type renders localized copy in ${locale.toLanguageTag()} '
            '(${dark ? 'dark' : 'light'}) at 2.0x text without overflow', (
          tester,
        ) async {
          await _pump(
            tester,
            type,
            locale: locale,
            textScale: 2.0,
            theme: dark ? AppTheme.dark() : AppTheme.light(),
          );
          final l10n = lookupSafeAppLocalizations(locale);
          final expected = type == LegalDocumentType.termsOfService
              ? localizedTermsOfService(l10n)
              : localizedPrivacyPolicy(l10n);
          expect(tester.takeException(), isNull);
          expect(find.text(expected.first.heading), findsOneWidget);
          expect(find.text(expected.first.body), findsOneWidget);
        });
      }
    }
  }

  testWidgets(
    'updates legal copy and date live when locale changes mid-session',
    (tester) async {
      final localeNotifier = ValueNotifier<Locale>(const Locale('en'));
      addTearDown(localeNotifier.dispose);

      await tester.pumpWidget(
        ValueListenableBuilder<Locale>(
          valueListenable: localeNotifier,
          builder: (_, locale, _) => MaterialApp(
            theme: AppTheme.light(),
            locale: locale,
            localizationsDelegates: kTestLocalizationsDelegates,
            supportedLocales: kSupportedLocales,
            localeListResolutionCallback: resolveAppLocaleList,
            home: const LegalDocumentScreen(
              type: LegalDocumentType.termsOfService,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(LegalCopy.termsOfService.first.heading), findsOneWidget);

      const zhHant = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
      localeNotifier.value = zhHant;
      await tester.pumpAndSettle();
      final zhHantL10n = lookupSafeAppLocalizations(zhHant);
      expect(
        find.text(localizedTermsOfService(zhHantL10n).first.heading),
        findsOneWidget,
      );
      expect(
        find.text(
          zhHantL10n.legalLastUpdated(
            DisplayFormat.longDate(LegalCopy.lastUpdatedDate, zhHant),
          ),
        ),
        findsOneWidget,
      );

      const ms = Locale('ms');
      localeNotifier.value = ms;
      await tester.pumpAndSettle();
      final msL10n = lookupSafeAppLocalizations(ms);
      expect(
        find.text(localizedTermsOfService(msL10n).first.heading),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'copy puts localized document text on clipboard in non-English locale',
    (tester) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );

      const ms = Locale('ms');
      final msL10n = lookupSafeAppLocalizations(ms);
      await _pump(tester, LegalDocumentType.privacyPolicy, locale: ms);
      await tester.tap(find.byTooltip(msL10n.legalCopyTextTooltip));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(copied, contains(localizedPrivacyPolicy(msL10n).first.heading));
      expect(copied, contains(localizedPrivacyPolicy(msL10n).first.body));
    },
  );
}
