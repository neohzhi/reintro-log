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
  double textScale = 1.0,
  bool boldText = false,
  bool highContrast = false,
  TextDirection? textDirection,
  EdgeInsets padding = EdgeInsets.zero,
  Size size = const Size(320, 640),
  Widget body = const Center(child: Text('Body Text')),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(highContrast: highContrast),
      locale: locale,
      supportedLocales: kSupportedLocales,
      localizationsDelegates: kTestLocalizationsDelegates,
      builder: (context, child) {
        final mq = MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
          boldText: boldText,
          highContrast: highContrast,
          padding: padding,
          viewPadding: padding,
        );
        final wrapped = MediaQuery(data: mq, child: child!);
        if (textDirection != null) {
          return Directionality(textDirection: textDirection, child: wrapped);
        }
        return wrapped;
      },
      home: Scaffold(
        body: body,
        bottomNavigationBar: AppBottomNavBar(
          destinations: destinations,
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected ?? (_) {},
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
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

              expect(tester.takeException(), isNull);

              final barRect = tester.getRect(find.byType(AppBottomNavBar));
              final inkWells = find.descendant(
                of: find.byType(AppBottomNavBar),
                matching: find.byType(InkWell),
              );
              expect(inkWells, findsNWidgets(destinations.length));

              for (var i = 0; i < destinations.length; i++) {
                final tileRect = tester.getRect(inkWells.at(i));
                // Minimum 48x48dp touch target guarantee.
                expect(tileRect.width, greaterThanOrEqualTo(48));
                expect(tileRect.height, greaterThanOrEqualTo(48));
                // Tile sits strictly inside the bar bounds.
                expect(tileRect.top, greaterThanOrEqualTo(barRect.top));
                expect(tileRect.bottom, lessThanOrEqualTo(barRect.bottom));

                final labelFinder = find.text(destinations[i].label);
                expect(labelFinder, findsOneWidget);
                final textWidget = tester.widget<Text>(labelFinder);
                expect(textWidget.maxLines, 1);
                expect(textWidget.overflow, TextOverflow.ellipsis);

                final labelRect = tester.getRect(labelFinder);
                expect(labelRect.top, greaterThanOrEqualTo(tileRect.top));
                expect(labelRect.bottom, lessThanOrEqualTo(tileRect.bottom));
                expect(labelRect.left, greaterThanOrEqualTo(tileRect.left));
                expect(labelRect.right, lessThanOrEqualTo(tileRect.right));
              }
            },
          );
        }
      }
    }

    testWidgets(
      'extra-long labels at 320dp, 2.0x scale, and bold text truncate cleanly without overflow',
      (tester) async {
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
          textScale: 2.0,
          boldText: true,
          highContrast: true,
          size: const Size(320, 640),
        );

        expect(tester.takeException(), isNull);
        for (final dest in longDestinations) {
          expect(
            find.byWidgetPredicate(
              (w) => w is Tooltip && w.message == dest.label,
            ),
            findsOneWidget,
          );
        }
      },
    );
  });

  group('AppBottomNavBar local text scaling', () {
    testWidgets(
      'clamps nav label scaling locally without disabling body text scaling',
      (tester) async {
        TextScaler? bodyScaler;
        TextScaler? navLabelScaler;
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

        final labelContext = tester.element(
          find.text(destinations.first.label),
        );
        navLabelScaler = MediaQuery.textScalerOf(labelContext);

        expect(bodyScaler?.scale(10), 20.0);
        expect(
          navLabelScaler.scale(10),
          closeTo(10 * AppBottomNavBar.maxLabelScale, 0.001),
        );
      },
    );
  });

  group('AppBottomNavBar semantics, tooltips, and interaction', () {
    testWidgets(
      'exposes intact non-duplicated tab semantics, selected state, and tap callbacks',
      (tester) async {
        final handle = tester.ensureSemantics();
        try {
          int? tapped;
          final destinations = _localizedDestinations(const Locale('en'));

          await _pumpNavBar(
            tester,
            destinations: destinations,
            selectedIndex: 1,
            textScale: 2.0,
            onDestinationSelected: (index) => tapped = index,
          );

          final inkWells = find.descendant(
            of: find.byType(AppBottomNavBar),
            matching: find.byType(InkWell),
          );

          for (var i = 0; i < destinations.length; i++) {
            final label = destinations[i].label;
            // Exact label + tab position, never duplicated.
            expect(
              tester.getSemantics(inkWells.at(i)),
              matchesSemantics(
                label: '$label\nTab ${i + 1} of 4',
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

          await tester.tap(inkWells.at(3));
          await tester.pump();
          expect(tapped, 3);
        } finally {
          handle.dispose();
        }
      },
    );
  });

  group('AppBottomNavBar RTL and SafeArea insets', () {
    testWidgets('mirrors tab order cleanly in RTL without overflow', (
      tester,
    ) async {
      int? tapped;
      final destinations = _localizedDestinations(const Locale('ms'));

      await _pumpNavBar(
        tester,
        destinations: destinations,
        locale: const Locale('ms'),
        textScale: 2.0,
        boldText: true,
        textDirection: TextDirection.rtl,
        size: const Size(320, 640),
        onDestinationSelected: (index) => tapped = index,
      );

      expect(tester.takeException(), isNull);

      final inkWells = find.descendant(
        of: find.byType(AppBottomNavBar),
        matching: find.byType(InkWell),
      );
      final firstRect = tester.getRect(inkWells.at(0));
      final lastRect = tester.getRect(inkWells.at(3));
      // In RTL, index 0 sits on the right side and index 3 on the left.
      expect(firstRect.left, greaterThan(lastRect.left));

      await tester.tap(inkWells.at(2));
      await tester.pump();
      expect(tapped, 2);
    });

    testWidgets(
      'respects bottom gesture-bar SafeArea inset and ignores top inset',
      (tester) async {
        final destinations = _localizedDestinations(const Locale('en'));
        const bottomInset = 34.0;
        const topInset = 44.0;

        await _pumpNavBar(
          tester,
          destinations: destinations,
          textScale: 1.5,
          padding: const EdgeInsets.only(top: topInset, bottom: bottomInset),
          size: const Size(360, 780),
        );

        expect(tester.takeException(), isNull);

        final barRect = tester.getRect(find.byType(AppBottomNavBar));
        final firstTileRect = tester.getRect(
          find
              .descendant(
                of: find.byType(AppBottomNavBar),
                matching: find.byType(InkWell),
              )
              .first,
        );

        // Bar background extends to bottom edge of screen; interactive tile
        // stays clear of the 34dp gesture bar inset.
        expect(barRect.bottom, 780.0);
        expect(
          barRect.bottom - firstTileRect.bottom,
          greaterThanOrEqualTo(bottomInset),
        );
        // Top status-bar padding must not be injected inside the bottom bar.
        expect(firstTileRect.top - barRect.top, lessThan(8.0));
        expect(firstTileRect.height, greaterThanOrEqualTo(48.0));
      },
    );
  });

  group('MainShell integration', () {
    testWidgets(
      'renders localized destinations and switches tabs at 320dp and 2.0x scale',
      (tester) async {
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

        expect(tester.takeException(), isNull);
        expect(find.text('Tab A'), findsOneWidget);

        final inkWells = find.descendant(
          of: find.byType(AppBottomNavBar),
          matching: find.byType(InkWell),
        );
        await tester.tap(inkWells.at(2));
        await tester.pumpAndSettle();

        expect(find.text('Tab C'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
