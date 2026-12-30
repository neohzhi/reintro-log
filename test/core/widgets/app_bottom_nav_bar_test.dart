import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/main_shell.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/widgets/app_bottom_nav_bar.dart';

import '../../l10n/test_l10n_app.dart';

List<AppBottomNavDestination> _localizedDestinations(Locale locale) {
  final l10n = lookupSafeAppLocalizations(locale);
  return [
    AppBottomNavDestination(
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      label: l10n.navActiveTrial,
    ),
    AppBottomNavDestination(
      icon: Icons.inventory_2_outlined,
      selectedIcon: Icons.inventory_2,
      label: l10n.navFoodVault,
    ),
    AppBottomNavDestination(
      icon: Icons.bar_chart_outlined,
      selectedIcon: Icons.bar_chart,
      label: l10n.navStatistics,
    ),
    AppBottomNavDestination(
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
      label: l10n.navSettings,
    ),
  ];
}

Future<void> _pumpNavBar(
  WidgetTester tester, {
  required List<AppBottomNavDestination> destinations,
  int selectedIndex = 0,
  ValueChanged<int>? onDestinationSelected,
  Locale locale = const Locale('en'),
  ThemeData? theme,
  double textScale = 1.0,
  bool boldText = false,
  bool highContrast = false,
  TextDirection? textDirection,
  EdgeInsets padding = EdgeInsets.zero,
  EdgeInsets? viewPadding,
  EdgeInsets viewInsets = EdgeInsets.zero,
  Size size = const Size(320, 640),
  Widget body = const Center(child: Text('Body Text')),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final effectiveTheme = theme ?? AppTheme.light(highContrast: highContrast);

  await tester.pumpWidget(
    MaterialApp(
      theme: effectiveTheme,
      locale: locale,
      supportedLocales: kSupportedLocales,
      localizationsDelegates: kTestLocalizationsDelegates,
      builder: (context, child) {
        final mq = MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
          boldText: boldText,
          highContrast: highContrast,
          padding: padding,
          viewPadding: viewPadding ?? padding,
          viewInsets: viewInsets,
        );
        final wrapped = MediaQuery(data: mq, child: child!);
        if (textDirection != null) {
          return Directionality(textDirection: textDirection, child: wrapped);
        }
        return wrapped;
      },
      home: ColoredBox(
        color: effectiveTheme.colorScheme.surface,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: body,
          bottomNavigationBar: AppBottomNavBar(
            destinations: destinations,
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected ?? (_) {},
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void _expectCleanSingleLineAndBounds(
  WidgetTester tester,
  List<AppBottomNavDestination> destinations,
) {
  expect(tester.takeException(), isNull);

  final barFinder = find.byType(NavigationBar);
  expect(barFinder, findsOneWidget);
  final barWidget = tester.widget<NavigationBar>(barFinder);
  expect(
    barWidget.labelBehavior,
    NavigationDestinationLabelBehavior.alwaysShow,
  );
  final barRect = tester.getRect(barFinder);

  final destFinder = find.byType(NavigationDestination);
  expect(destFinder, findsNWidgets(destinations.length));

  for (var i = 0; i < destinations.length; i++) {
    final dest = destinations[i];
    final singleDestFinder = destFinder.at(i);
    final destRect = tester.getRect(singleDestFinder);

    // Minimum 48x48 logical px tap target.
    expect(
      destRect.width,
      greaterThanOrEqualTo(48.0),
      reason: 'Tab "${dest.label}" width ${destRect.width} < 48dp',
    );
    expect(
      destRect.height,
      greaterThanOrEqualTo(48.0),
      reason: 'Tab "${dest.label}" height ${destRect.height} < 48dp',
    );

    // Full-label tooltip preserved.
    final destWidget = tester.widget<NavigationDestination>(singleDestFinder);
    expect(destWidget.tooltip, dest.tooltip ?? dest.label);

    // Label stays visible on strictly one ellipsized line inside bounds.
    final labelFinder = find.descendant(
      of: singleDestFinder,
      matching: find.text(dest.label),
    );
    expect(labelFinder, findsOneWidget);

    final renderParagraph = tester.renderObject<RenderParagraph>(
      find.descendant(of: labelFinder, matching: find.byType(RichText)),
    );
    expect(renderParagraph.maxLines, 1);
    expect(renderParagraph.overflow, TextOverflow.ellipsis);
    expect(renderParagraph.softWrap, isFalse);

    final labelRect = tester.getRect(labelFinder);
    expect(labelRect.top, greaterThanOrEqualTo(barRect.top - 0.5));
    expect(labelRect.bottom, lessThanOrEqualTo(barRect.bottom + 0.5));
    expect(labelRect.left, greaterThanOrEqualTo(destRect.left - 0.5));
    expect(labelRect.right, lessThanOrEqualTo(destRect.right + 0.5));

    final iconFinder = find.descendant(
      of: singleDestFinder,
      matching: find.byType(Icon),
    );
    expect(iconFinder, findsOneWidget);
    final iconRect = tester.getRect(iconFinder);
    expect(iconRect.top, greaterThanOrEqualTo(barRect.top - 0.5));
    expect(iconRect.bottom, lessThanOrEqualTo(barRect.bottom + 0.5));
  }
}

void main() {
  group('AppBottomNavBar layout & overflow guards', () {
    for (final locale in kSupportedLocales) {
      final tag = locale.toLanguageTag();
      for (final width in const [320.0, 360.0]) {
        for (final scale in const [1.0, 1.5, 2.0]) {
          testWidgets(
            '$tag at ${width.toInt()}dp and ${scale}x text scale renders without overflow or clipping',
            (tester) async {
              final destinations = _localizedDestinations(locale);
              await _pumpNavBar(
                tester,
                destinations: destinations,
                locale: locale,
                textScale: scale,
                boldText: scale >= 1.5,
                size: Size(width, 640),
              );

              _expectCleanSingleLineAndBounds(tester, destinations);
            },
          );
        }
      }
    }

    testWidgets(
      'extra-long labels at 320dp, 2.0x scale, and bold text truncate cleanly with intact semantics',
      (tester) async {
        final handle = tester.ensureSemantics();
        try {
          int? tapped;
          const longDestinations = [
            AppBottomNavDestination(
              icon: Icons.home_outlined,
              selectedIcon: Icons.home,
              label: 'Active Reintroduction Observation Trial',
            ),
            AppBottomNavDestination(
              icon: Icons.inventory_2_outlined,
              selectedIcon: Icons.inventory_2,
              label: 'Comprehensive Personal Food Vault',
            ),
            AppBottomNavDestination(
              icon: Icons.bar_chart_outlined,
              selectedIcon: Icons.bar_chart,
              label: 'Longitudinal Symptom Statistics',
            ),
            AppBottomNavDestination(
              icon: Icons.settings_outlined,
              selectedIcon: Icons.settings,
              label: 'Application Accessibility Settings',
            ),
          ];

          await _pumpNavBar(
            tester,
            destinations: longDestinations,
            selectedIndex: 1,
            textScale: 2.0,
            boldText: true,
            highContrast: true,
            size: const Size(320, 640),
            onDestinationSelected: (i) => tapped = i,
          );

          _expectCleanSingleLineAndBounds(tester, longDestinations);

          final destFinder = find.byType(NavigationDestination);
          final materialL10n = MaterialLocalizations.of(
            tester.element(destFinder.first),
          );
          for (var i = 0; i < longDestinations.length; i++) {
            final expectedTab = materialL10n.tabLabel(
              tabIndex: i + 1,
              tabCount: longDestinations.length,
            );
            expect(
              tester.getSemantics(destFinder.at(i)),
              matchesSemantics(
                label: '${longDestinations[i].label}\n$expectedTab',
                isSelected: i == 1,
                isButton: true,
                isEnabled: true,
                hasEnabledState: true,
                hasSelectedState: true,
                hasTapAction: true,
                hasFocusAction: true,
                isFocusable: true,
              ),
            );
          }

          await tester.tap(destFinder.at(3));
          await tester.pump();
          expect(tapped, 3);
        } finally {
          handle.dispose();
        }
      },
    );
  });

  group('computeLabelScaleCap', () {
    // In flutter_test (Ahem font), each glyph is a square of fontSize * scale.
    const style = TextStyle(
      fontFamily: 'Ahem',
      fontSize: 12,
      fontWeight: FontWeight.w700,
    );
    const labels = ['Trial', 'Statistics'];

    Future<double> capFor(
      WidgetTester tester, {
      required double maxLabelWidth,
      double userScale = 2.0,
    }) async {
      late double cap;
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(userScale)),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Builder(
              builder: (context) {
                cap = AppBottomNavBar.computeLabelScaleCap(
                  context: context,
                  labels: labels,
                  maxLabelWidth: maxLabelWidth,
                  style: style,
                );
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
      return cap;
    }

    testWidgets('uses full 1.3x cap when width permits', (tester) async {
      // "Statistics" = 10 * 12 * 1.3 = 156 -> fits in 160dp.
      expect(
        await capFor(tester, maxLabelWidth: 160),
        AppBottomNavBar.maxLabelScale,
      );
    });

    testWidgets('steps down smoothly between 1.0x and 1.3x', (tester) async {
      // 10 * 12 * 1.0 = 120dp, 10 * 12 * 1.3 = 156dp -> fits in 140dp.
      final cap = await capFor(tester, maxLabelWidth: 140);
      expect(cap, greaterThan(AppBottomNavBar.minLabelScale));
      expect(cap, lessThan(AppBottomNavBar.maxLabelScale));
    });

    testWidgets('clamps at 1.0x floor when even normal size overflows', (
      tester,
    ) async {
      // 10 * 12 = 120dp > 60dp -> stays at 1.0x (never hides labels).
      expect(
        await capFor(tester, maxLabelWidth: 60),
        AppBottomNavBar.minLabelScale,
      );
    });
  });

  group('AppBottomNavBar local text scaling', () {
    testWidgets(
      'clamps nav label scaling locally without disabling body text scaling',
      (tester) async {
        late TextScaler bodyScaler;
        final destinations = _localizedDestinations(const Locale('en'));

        await _pumpNavBar(
          tester,
          destinations: destinations,
          textScale: 2.0,
          body: Builder(
            builder: (context) {
              bodyScaler = MediaQuery.textScalerOf(context);
              return const Text('Body Text');
            },
          ),
        );

        final navLabelScaler = MediaQuery.textScalerOf(
          tester.element(find.text(destinations.first.label)),
        );

        expect(bodyScaler.scale(16), 32.0);
        expect(
          navLabelScaler.scale(10),
          lessThanOrEqualTo(10 * AppBottomNavBar.maxLabelScale + 0.001),
        );
        _expectCleanSingleLineAndBounds(tester, destinations);
      },
    );
  });

  group('AppBottomNavBar RTL, SafeArea, keyboard & dynamic height', () {
    testWidgets(
      'handles RTL, bold text, and bottom gesture-bar SafeArea inset',
      (tester) async {
        int? tapped;
        final destinations = _localizedDestinations(const Locale('ms'));
        const bottomInset = 34.0;
        const topInset = 44.0;

        await _pumpNavBar(
          tester,
          destinations: destinations,
          locale: const Locale('ms'),
          textScale: 2.0,
          boldText: true,
          textDirection: TextDirection.rtl,
          padding: const EdgeInsets.only(top: topInset, bottom: bottomInset),
          size: const Size(360, 780),
          onDestinationSelected: (index) => tapped = index,
        );

        _expectCleanSingleLineAndBounds(tester, destinations);

        final barRect = tester.getRect(find.byType(AppBottomNavBar));
        final destFinder = find.byType(NavigationDestination);
        final firstRect = tester.getRect(destFinder.at(0));
        final lastRect = tester.getRect(destFinder.at(3));

        // In RTL, index 0 sits on the right side and index 3 on the left.
        expect(firstRect.left, greaterThan(lastRect.left));
        // Background extends to bottom edge; destinations stay clear of inset.
        expect(barRect.bottom, 780.0);
        expect(
          barRect.bottom - firstRect.bottom,
          greaterThanOrEqualTo(bottomInset),
        );
        // Top status-bar padding must not be injected inside the bottom bar.
        expect(firstRect.top - barRect.top, lessThan(4.0));

        await tester.tap(destFinder.at(2));
        await tester.pump();
        expect(tapped, 2);
      },
    );

    testWidgets('maintains bottom viewPadding when keyboard consumes padding', (
      tester,
    ) async {
      final destinations = _localizedDestinations(const Locale('en'));

      await _pumpNavBar(
        tester,
        destinations: destinations,
        textScale: 1.5,
        padding: const EdgeInsets.only(top: 44, bottom: 0),
        viewPadding: const EdgeInsets.only(top: 44, bottom: 34),
        viewInsets: const EdgeInsets.only(bottom: 280),
        size: const Size(360, 780),
      );

      _expectCleanSingleLineAndBounds(tester, destinations);

      final barRect = tester.getRect(find.byType(AppBottomNavBar));
      final firstRect = tester.getRect(
        find.byType(NavigationDestination).first,
      );
      expect(barRect.bottom - firstRect.bottom, greaterThanOrEqualTo(34));
    });

    testWidgets(
      'expands height smoothly when label line height requires room',
      (tester) async {
        final destinations = _localizedDestinations(const Locale('zh'));
        final baseTheme = AppTheme.light();
        final tallLabelTheme = baseTheme.copyWith(
          navigationBarTheme: baseTheme.navigationBarTheme.copyWith(
            labelTextStyle: const WidgetStatePropertyAll(
              TextStyle(fontSize: 20, height: 1.8, fontWeight: FontWeight.w700),
            ),
          ),
        );

        await _pumpNavBar(
          tester,
          destinations: destinations,
          locale: const Locale('zh'),
          textScale: 1.5,
          theme: tallLabelTheme,
          size: const Size(412, 800),
        );

        _expectCleanSingleLineAndBounds(tester, destinations);
        final barHeight = tester.getRect(find.byType(NavigationBar)).height;
        expect(barHeight, greaterThan(AppBottomNavBar.baseHeight));
      },
    );
  });

  group('MainShell integration', () {
    testWidgets(
      'renders localized Tamil destinations, keeps semantics, and switches tabs at 320dp and 2.0x',
      (tester) async {
        final handle = tester.ensureSemantics();
        try {
          tester.view.physicalSize = const Size(320, 640);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.reset);

          final router = GoRouter(
            initialLocation: '/a',
            routes: [
              StatefulShellRoute.indexedStack(
                builder: (context, state, shell) =>
                    MainShell(navigationShell: shell),
                branches: [
                  StatefulShellBranch(
                    routes: [
                      GoRoute(
                        path: '/a',
                        builder: (_, _) => const Center(child: Text('Tab A')),
                      ),
                    ],
                  ),
                  StatefulShellBranch(
                    routes: [
                      GoRoute(
                        path: '/b',
                        builder: (_, _) => const Center(child: Text('Tab B')),
                      ),
                    ],
                  ),
                  StatefulShellBranch(
                    routes: [
                      GoRoute(
                        path: '/c',
                        builder: (_, _) => const Center(child: Text('Tab C')),
                      ),
                    ],
                  ),
                  StatefulShellBranch(
                    routes: [
                      GoRoute(
                        path: '/d',
                        builder: (_, _) => const Center(child: Text('Tab D')),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          );
          addTearDown(router.dispose);

          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp.router(
                theme: AppTheme.light(),
                locale: const Locale('ta'),
                supportedLocales: kSupportedLocales,
                localizationsDelegates: kTestLocalizationsDelegates,
                routerConfig: router,
                builder: (context, child) => MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaler: const TextScaler.linear(2.0),
                    boldText: true,
                    padding: const EdgeInsets.only(bottom: 24),
                    viewPadding: const EdgeInsets.only(bottom: 24),
                  ),
                  child: child!,
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          final taDestinations = _localizedDestinations(const Locale('ta'));
          _expectCleanSingleLineAndBounds(tester, taDestinations);
          expect(find.text('Tab A'), findsOneWidget);

          final destFinder = find.byType(NavigationDestination);
          final materialL10n = MaterialLocalizations.of(
            tester.element(destFinder.first),
          );
          for (var i = 0; i < taDestinations.length; i++) {
            final expectedTab = materialL10n.tabLabel(
              tabIndex: i + 1,
              tabCount: taDestinations.length,
            );
            final node = tester.getSemantics(destFinder.at(i));
            expect(node.label, '${taDestinations[i].label}\n$expectedTab');
          }

          await tester.tap(destFinder.at(2));
          await tester.pumpAndSettle();

          expect(find.text('Tab C'), findsOneWidget);
          expect(tester.takeException(), isNull);
        } finally {
          handle.dispose();
        }
      },
    );
  });

  group('Flutter accessibility guidelines', () {
    for (final entry in {
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
      'light highContrast': AppTheme.light(highContrast: true),
      'dark highContrast': AppTheme.dark(highContrast: true),
    }.entries) {
      testWidgets(
        '${entry.key} theme meets Flutter a11y guidelines at 320dp and 1.5x',
        (tester) async {
          final handle = tester.ensureSemantics();
          try {
            final destinations = _localizedDestinations(const Locale('en'));
            await _pumpNavBar(
              tester,
              destinations: destinations,
              theme: entry.value,
              highContrast: entry.key.contains('highContrast'),
              textScale: 1.5,
              size: const Size(320, 640),
            );

            await expectLater(
              tester,
              meetsGuideline(androidTapTargetGuideline),
            );
            await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
            await expectLater(
              tester,
              meetsGuideline(labeledTapTargetGuideline),
            );
            await expectLater(tester, meetsGuideline(textContrastGuideline));
          } finally {
            handle.dispose();
          }
        },
      );
    }
  });
}
