import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/features/food_vault/widgets/food_list_tile.dart';

import '../../l10n/test_l10n_app.dart';

const _almonds = Food(
  id: 'f1',
  name: 'Almonds',
  categoryId: 'c-nuts',
  status: FoodStatus.untested,
);

Future<void> _pumpTile(
  WidgetTester tester, {
  VoidCallback? onEdit,
  VoidCallback? onDelete,
  bool isSelecting = false,
}) {
  return tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        theme: AppTheme.dark(),
        localizationsDelegates: kTestLocalizationsDelegates,
        supportedLocales: kSupportedLocales,
        home: Scaffold(
          body: FoodListTile(
            food: _almonds,
            categoryName: 'Nuts',
            onTap: () {},
            onEdit: onEdit,
            onDelete: onDelete,
            isSelecting: isSelecting,
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('overflow menu is named for the food and offers Edit/Delete', (
    tester,
  ) async {
    await _pumpTile(tester, onEdit: () {}, onDelete: () {});

    await tester.tap(find.byTooltip('More options for Almonds'));
    await tester.pumpAndSettle();

    expect(find.text('Edit'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
  });

  testWidgets('Edit and Delete call their callbacks', (tester) async {
    var edited = 0;
    var deleted = 0;
    await _pumpTile(tester, onEdit: () => edited++, onDelete: () => deleted++);

    await tester.tap(find.byTooltip('More options for Almonds'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('More options for Almonds'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(edited, 1);
    expect(deleted, 1);
  });

  testWidgets('only the available actions are listed, with no divider', (
    tester,
  ) async {
    await _pumpTile(tester, onDelete: () {});

    await tester.tap(find.byTooltip('More options for Almonds'));
    await tester.pumpAndSettle();

    expect(find.text('Edit'), findsNothing);
    expect(find.text('Delete'), findsOneWidget);
    expect(find.byType(PopupMenuDivider), findsNothing);
  });

  testWidgets('multi-select mode hides the overflow menu', (tester) async {
    await _pumpTile(tester, onEdit: () {}, onDelete: () {}, isSelecting: true);

    expect(find.byTooltip('More options for Almonds'), findsNothing);
  });
}
