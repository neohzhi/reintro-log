import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/constants/legal_copy.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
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

  testWidgets('English-only notice banner is hidden in en', (tester) async {
    await _pump(
      tester,
      LegalDocumentType.termsOfService,
      locale: const Locale('en'),
    );
    expect(find.text(enL10n.legalEnglishOnlyNotice), findsNothing);
  });

  for (final locale in kSupportedLocales.where((l) => l.languageCode != 'en')) {
    for (final dark in [false, true]) {
      testWidgets(
        'English-only notice banner renders in ${locale.toLanguageTag()} '
        '(${dark ? 'dark' : 'light'}) at 2.0x text without overflow',
        (tester) async {
          await _pump(
            tester,
            LegalDocumentType.termsOfService,
            locale: locale,
            textScale: 2.0,
            theme: dark ? AppTheme.dark() : AppTheme.light(),
          );
          final l10n = lookupSafeAppLocalizations(locale);
          expect(tester.takeException(), isNull);
          expect(find.text(l10n.legalEnglishOnlyNotice), findsOneWidget);
        },
      );
    }
  }
}
