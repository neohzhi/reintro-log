import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/app/bootstrap.dart';
import 'package:reintro_log/app/startup_error_app.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/utils/error_reporting.dart';

void main() {
  late ErrorSink originalSink;
  late List<String> reportedSources;

  setUp(() {
    originalSink = errorSink;
    reportedSources = [];
    errorSink = (error, stack, source) => reportedSources.add(source);
  });

  tearDown(() => errorSink = originalSink);

  group('bootstrap', () {
    test('runs the app when startup succeeds', () async {
      const app = SizedBox();
      final ran = <Widget>[];

      await bootstrap(build: () async => app, run: ran.add);

      expect(ran, [app]);
      expect(reportedSources, isEmpty);
    });

    test('shows the startup error screen when startup throws', () async {
      final ran = <Widget>[];

      await bootstrap(
        build: () async => throw StateError('db would not open'),
        run: ran.add,
      );

      expect(ran, hasLength(1));
      expect(ran.single, isA<StartupErrorApp>());
      expect(reportedSources, ['startup']);
    });

    test('Retry runs the app once startup works again', () async {
      final ran = <Widget>[];
      var attempts = 0;
      const app = SizedBox();

      await bootstrap(
        build: () async {
          attempts++;
          if (attempts == 1) throw StateError('first attempt fails');
          return app;
        },
        run: ran.add,
      );
      final errorApp = ran.single as StartupErrorApp;
      await errorApp.onRetry();

      expect(attempts, 2);
      expect(ran, [errorApp, app]);
    });

    test('Retry shows the error screen again if it still fails', () async {
      final ran = <Widget>[];

      await bootstrap(
        build: () async => throw StateError('still broken'),
        run: ran.add,
      );
      await (ran.single as StartupErrorApp).onRetry();

      expect(ran, hasLength(2));
      expect(ran.last, isA<StartupErrorApp>());
      expect(reportedSources, ['startup', 'startup']);
    });
  });

  group('StartupErrorApp', () {
    testWidgets('explains the problem and never shows the raw error', (
      tester,
    ) async {
      await tester.pumpWidget(
        StartupErrorApp(
          error: StateError('secret internal detail'),
          onRetry: () async {},
        ),
      );

      expect(find.text(StartupErrorApp.title), findsOneWidget);
      expect(find.text(StartupErrorApp.body), findsOneWidget);
      expect(find.textContaining('secret internal detail'), findsNothing);
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('Try again calls onRetry and disables the button meanwhile', (
      tester,
    ) async {
      var calls = 0;
      final gate = Future<void>.delayed(const Duration(seconds: 1));
      await tester.pumpWidget(
        StartupErrorApp(
          error: StateError('x'),
          onRetry: () {
            calls++;
            return gate;
          },
        ),
      );

      await tester.tap(find.text('Try again'));
      await tester.pump();

      expect(calls, 1);
      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(button.onPressed, isNull, reason: 'no double-tap while retrying');

      await tester.pump(const Duration(seconds: 2));
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('Copy details puts the error on the clipboard', (tester) async {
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

      await tester.pumpWidget(
        StartupErrorApp(error: StateError('boom'), onRetry: () async {}),
      );
      await tester.tap(find.text('Copy details'));
      await tester.pump();

      expect(copied, contains('boom'));
      expect(find.text('Details copied'), findsOneWidget);
    });

    testWidgets(
      'uses opaque scaffoldBackgroundColor in light and dark modes (P0-1)',
      (tester) async {
        for (final brightness in [Brightness.light, Brightness.dark]) {
          tester.binding.platformDispatcher.platformBrightnessTestValue =
              brightness;
          addTearDown(
            tester.binding.platformDispatcher.clearPlatformBrightnessTestValue,
          );

          await tester.pumpWidget(
            StartupErrorApp(error: StateError('db fail'), onRetry: () async {}),
          );
          await tester.pumpAndSettle();

          final scaffoldContext = tester.element(find.byType(Scaffold));
          final theme = Theme.of(scaffoldContext);
          expect(theme.scaffoldBackgroundColor.a, 1.0);
          expect(theme.scaffoldBackgroundColor, theme.colorScheme.surface);
          expect(theme.canvasColor, theme.colorScheme.surface);
        }
      },
    );

    testWidgets(
      'resolves OS locale when locale is null and updates on live OS locale change',
      (tester) async {
        tester.binding.platformDispatcher.localesTestValue = const [
          Locale('ms', 'MY'),
        ];
        addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);

        final msL10n = lookupSafeAppLocalizations(const Locale('ms'));
        final hansL10n = lookupSafeAppLocalizations(
          const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
        );

        await tester.pumpWidget(
          StartupErrorApp(error: StateError('db fail'), onRetry: () async {}),
        );
        await tester.pumpAndSettle();

        expect(find.text(msL10n.startupErrorTitle), findsOneWidget);
        expect(find.text(msL10n.startupErrorTryAgain), findsOneWidget);

        await tester.binding.setLocales(const [Locale('zh', 'CN')]);
        await tester.pumpAndSettle();

        expect(find.text(hansL10n.startupErrorTitle), findsOneWidget);
        expect(find.text(hansL10n.startupErrorTryAgain), findsOneWidget);
      },
    );
  });

  group('reportError', () {
    test('forwards to the sink and never throws', () {
      reportError(StateError('a'), null, source: 'test');
      expect(reportedSources, ['test']);

      errorSink = (a, b, c) => throw StateError('sink is broken');
      expect(
        () => reportError(StateError('b'), null, source: 'test'),
        returnsNormally,
      );
    });
  });
}
