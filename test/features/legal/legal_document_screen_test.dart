import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/constants/legal_copy.dart';
import 'package:reintro_log/features/legal/screens/legal_document_screen.dart';

Future<void> _pump(
  WidgetTester tester,
  LegalDocumentType type, {
  double textScale = 1,
  ThemeData? theme,
}) async {
  tester.view.physicalSize = const Size(360, 640);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      theme: theme ?? AppTheme.light(),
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
        testWidgets(
            '$type renders without overflow at 360dp, ${scale}x text, '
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

  testWidgets(
      'actions are at least 48dp and copy puts the document on the '
      'clipboard', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied = (call.arguments as Map)['text'] as String?;
      }
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));

    await _pump(tester, LegalDocumentType.privacyPolicy);

    for (final tooltip in ['Copy text', 'Email support']) {
      final size = tester.getSize(find.byTooltip(tooltip));
      expect(size.width, greaterThanOrEqualTo(48), reason: tooltip);
      expect(size.height, greaterThanOrEqualTo(48), reason: tooltip);
    }

    await tester.tap(find.byTooltip('Copy text'));
    await tester.pump();

    expect(copied, contains(LegalCopy.privacyPolicyTitle));
    expect(copied, contains(LegalCopy.privacyPolicy.first.heading));
    expect(find.text('Copied to clipboard.'), findsOneWidget);
  });
}
