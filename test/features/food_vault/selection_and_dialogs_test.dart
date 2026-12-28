import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/notification_permission_sheet.dart';
import 'package:reintro_log/core/widgets/selectable_pill.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/repositories/food_repository.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/food_vault/screens/food_vault_screen.dart';
import 'package:reintro_log/features/food_vault/widgets/add_category_dialog.dart';

import '../../l10n/test_l10n_app.dart';

double _luminance(Color c) {
  double ch(double v) =>
      v <= 0.03928 ? v / 12.92 : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
  return 0.2126 * ch(c.r) + 0.7152 * ch(c.g) + 0.0722 * ch(c.b);
}

double _contrast(Color a, Color b) {
  final l1 = math.max(_luminance(a), _luminance(b));
  final l2 = math.min(_luminance(a), _luminance(b));
  return (l1 + 0.05) / (l2 + 0.05);
}

class _SlowFakeFoodRepo implements FoodRepository {
  final List<FoodCategory> categories = [];
  int saveCategoryCalls = 0;

  @override
  Future<List<FoodCategory>> getAllCategories() async =>
      List.unmodifiable(categories);

  @override
  Future<void> saveCategory(FoodCategory category) async {
    saveCategoryCalls++;
    await Future<void>.delayed(const Duration(milliseconds: 50));
    categories.add(category);
  }

  @override
  Future<void> deleteCategory(String id) async {}
  @override
  Future<void> deleteFood(String id) async {}
  @override
  Future<List<Food>> getAllFoods() async => const [];
  @override
  Future<Food?> getFood(String id) async => null;
  @override
  Future<void> saveFood(Food food) async {}
}

void main() {
  testWidgets(
    'FoodVaultScreen Select All selects only visible filtered items (AUDIT-01)',
    (tester) async {
      final foods = [
        const Food(
          id: 'f1',
          name: 'Milk',
          categoryId: 'c1',
          status: FoodStatus.needsReview,
        ),
        const Food(
          id: 'f2',
          name: 'Oats',
          categoryId: 'c1',
          status: FoodStatus.successful,
        ),
        const Food(
          id: 'f3',
          name: 'Apple',
          categoryId: 'c1',
          status: FoodStatus.untested,
        ),
      ];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            allFoodsProvider.overrideWith((ref) async => foods),
            allFoodCategoriesProvider.overrideWith(
              (ref) async => const [FoodCategory(id: 'c1', name: 'All')],
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: kTestLocalizationsDelegates,
            supportedLocales: kSupportedLocales,
            home: const FoodVaultScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Filter to "Needs Review" (1 of 3 foods visible).
      await tester.tap(find.widgetWithText(SelectablePill, 'Needs Review'));
      await tester.pumpAndSettle();
      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Oats'), findsNothing);

      // Long-press Milk to enter selection mode.
      await tester.longPress(find.text('Milk'));
      await tester.pumpAndSettle();
      expect(find.text('1 selected'), findsOneWidget);

      // Select All is already active (1 of 1 visible selected) — never 3!
      expect(find.byTooltip(enL10n.commonDeselectAllTooltip), findsOneWidget);
    },
  );

  testWidgets('AddCategoryDialog ignores double keyboard submit (AUDIT-10)', (
    tester,
  ) async {
    final repo = _SlowFakeFoodRepo();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [foodRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: kTestLocalizationsDelegates,
          supportedLocales: kSupportedLocales,
          home: const Scaffold(body: AddCategoryDialog()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), 'Nightshades');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(repo.saveCategoryCalls, 1);
  });

  testWidgets(
    'confirmDestructiveAction meets WCAG AA contrast in dark mode (AUDIT-14)',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark(),
          localizationsDelegates: kTestLocalizationsDelegates,
          supportedLocales: kSupportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => confirmDestructiveAction(
                  context,
                  title: 'Delete?',
                  message: 'Confirm deletion.',
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final btn = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Delete'),
      );
      final bg = btn.style!.backgroundColor!.resolve({})!;
      final fg = btn.style!.foregroundColor!.resolve({})!;
      expect(_contrast(fg, bg), greaterThanOrEqualTo(4.5));
    },
  );

  testWidgets(
    'NotificationPrimerSheet renders at 2.6x landscape and handles outside tap (AUDIT-15)',
    (tester) async {
      tester.view.physicalSize = const Size(640, 360);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: kTestLocalizationsDelegates,
          supportedLocales: kSupportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2.6)),
            child: child!,
          ),
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => showNotificationPermissionPrimer(context),
                child: const Text('Show'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Tapping outside barrier triggers discard guard hint instead of closing.
      await tester.tapAt(const Offset(10, 10));
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('Tap Enable or Not Now to continue.'), findsOneWidget);

      await tester.ensureVisible(find.text(enL10n.notifPrimerNotNowCta));
      await tester.tap(find.text(enL10n.notifPrimerNotNowCta));
      await tester.pumpAndSettle();
    },
  );
}
