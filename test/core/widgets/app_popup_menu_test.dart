import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/navigation_shell_provider.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/widgets/app_popup_menu.dart';

enum _Action { edit, delete }

/// WCAG 2.x contrast ratio between two opaque colors.
double _contrast(Color a, Color b) {
  double lum(Color c) {
    double ch(double v) => v <= 0.03928
        ? v / 12.92
        : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
    return 0.2126 * ch(c.r) + 0.7152 * ch(c.g) + 0.0722 * ch(c.b);
  }

  final l1 = lum(a);
  final l2 = lum(b);
  return (math.max(l1, l2) + 0.05) / (math.min(l1, l2) + 0.05);
}

const _buttonKey = ValueKey('menu-button-page');

/// Pumps a root page, then pushes a second page holding the menu button on top
/// of it, so a stray extra `pop()` would visibly remove the button's page.
Future<ProviderContainer> _pumpMenu(
  WidgetTester tester, {
  ThemeData? theme,
  ValueChanged<_Action>? onSelected,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        theme: theme ?? AppTheme.dark(),
        home: const Scaffold(body: Text('root page')),
      ),
    ),
  );

  tester
      .state<NavigatorState>(find.byType(Navigator))
      .push(
        MaterialPageRoute<void>(
          builder: (_) => Scaffold(
            key: _buttonKey,
            body: Center(
              child: AppPopupMenuButton<_Action>(
                tooltip: 'More options',
                onSelected: onSelected,
                itemBuilder: (_) => [
                  appMenuItem(
                    value: _Action.edit,
                    label: 'Edit',
                    icon: Icons.edit_outlined,
                  ),
                  appMenuDivider,
                  appMenuItem(
                    value: _Action.delete,
                    label: 'Delete',
                    icon: Icons.delete_outline,
                    destructive: true,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
  await tester.pumpAndSettle();

  return ProviderScope.containerOf(
    tester.element(find.byType(AppPopupMenuButton<_Action>)),
  );
}

Future<void> _openMenu(WidgetTester tester) async {
  await tester.tap(find.byTooltip('More options'));
  await tester.pumpAndSettle();
}

void main() {
  group('AppPopupMenuButton', () {
    testWidgets('opens below the trigger with 48dp-tall rows', (tester) async {
      await _pumpMenu(tester);
      await _openMenu(tester);

      expect(find.text('Edit'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);

      final buttonBottom = tester
          .getBottomLeft(find.byType(PopupMenuButton<_Action>))
          .dy;
      expect(
        tester.getTopLeft(find.text('Edit')).dy,
        greaterThan(buttonBottom),
      );

      for (final label in ['Edit', 'Delete']) {
        final row = find.widgetWithText(PopupMenuItem<_Action>, label);
        expect(
          tester.getSize(row).height,
          greaterThanOrEqualTo(kMinInteractiveDimension),
          reason: '$label row tap target',
        );
      }
    });

    testWidgets('a destructive row carries an icon, not only a color', (
      tester,
    ) async {
      await _pumpMenu(tester);
      await _openMenu(tester);

      expect(find.byIcon(Icons.delete_outline), findsOneWidget);
      expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
    });

    testWidgets('selecting a row reports it and closes the menu', (
      tester,
    ) async {
      final selected = <_Action>[];
      await _pumpMenu(tester, onSelected: selected.add);
      await _openMenu(tester);

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(selected, [_Action.delete]);
      expect(find.text('Delete'), findsNothing);
    });

    testWidgets('closes when the bottom-nav tab changes, keeping the page', (
      tester,
    ) async {
      final container = await _pumpMenu(tester);
      await _openMenu(tester);
      expect(find.text('Edit'), findsOneWidget);

      container.read(activeShellBranchIndexProvider.notifier).set(1);
      await tester.pumpAndSettle();

      expect(find.text('Edit'), findsNothing);
      expect(find.byKey(_buttonKey), findsOneWidget);
    });

    testWidgets('tab changes with no menu open do not pop the page', (
      tester,
    ) async {
      final container = await _pumpMenu(tester);
      final notifier = container.read(activeShellBranchIndexProvider.notifier);

      notifier.set(1);
      await tester.pumpAndSettle();
      notifier.set(0);
      await tester.pumpAndSettle();

      expect(find.byKey(_buttonKey), findsOneWidget);
    });

    testWidgets(
      'a second tab change after auto-dismiss does not pop the page',
      (tester) async {
        final container = await _pumpMenu(tester);
        final notifier = container.read(
          activeShellBranchIndexProvider.notifier,
        );
        await _openMenu(tester);

        notifier.set(1); // dismisses the menu
        await tester.pumpAndSettle();
        notifier.set(0); // must not pop anything
        await tester.pumpAndSettle();

        expect(find.byKey(_buttonKey), findsOneWidget);
      },
    );

    testWidgets('the menu can be reopened after a tab-change dismissal', (
      tester,
    ) async {
      final container = await _pumpMenu(tester);
      await _openMenu(tester);
      container.read(activeShellBranchIndexProvider.notifier).set(1);
      await tester.pumpAndSettle();

      await _openMenu(tester);
      expect(find.text('Edit'), findsOneWidget);
    });
  });

  group('menu contrast', () {
    final themes = <String, ThemeData>{
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
      'light high contrast': AppTheme.light(highContrast: true),
      'dark high contrast': AppTheme.dark(highContrast: true),
    };

    for (final entry in themes.entries) {
      test('row text is legible on the menu surface: ${entry.key}', () {
        final theme = entry.value;
        final surface = theme.popupMenuTheme.color!;
        final highContrast = entry.key.contains('high contrast');

        expect(surface.a, 1.0, reason: 'menu surface must be opaque');
        expect(
          _contrast(theme.colorScheme.onSurface, surface),
          greaterThanOrEqualTo(4.5),
          reason: 'normal row label',
        );
        expect(
          _contrast(
            AppTheme.destructiveText(
              theme.brightness,
              highContrast: highContrast,
            ),
            surface,
          ),
          greaterThanOrEqualTo(4.5),
          reason: 'destructive row label',
        );
      });
    }
  });
}
