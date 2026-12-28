import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/history/application/history_provider.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';
import 'package:reintro_log/features/statistics/screens/statistics_screen.dart';
import 'package:reintro_log/features/statistics/widgets/statistics_date_range_bar.dart';

import '../../l10n/test_l10n_app.dart';

HistoryEntryWithFood _trial(String id, {required int endedDaysAgo}) {
  final now = DateTime.now();
  return HistoryEntryWithFood(
    entry: TrialHistoryEntry(
      id: id,
      foodId: 'food-$id',
      startedAt: now.subtract(Duration(days: endedDaysAgo + 5)),
      endedAt: now.subtract(Duration(days: endedDaysAgo)),
      outcome: FoodStatus.successful,
      checkIns: const [],
    ),
    food: Food(
      id: 'food-$id',
      name: 'Food $id',
      categoryId: 'category',
      status: FoodStatus.successful,
    ),
  );
}

void main() {
  Future<void> pumpScreen(
    WidgetTester tester,
    List<HistoryEntryWithFood> history,
  ) async {
    tester.view.physicalSize = const Size(360, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          allHistoryWithFoodProvider.overrideWith((ref) async => history),
          allFoodCategoriesProvider.overrideWith(
            (ref) async => const <FoodCategory>[],
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: kTestLocalizationsDelegates,
          supportedLocales: kSupportedLocales,
          // Announcements are skipped on platforms that don't support them.
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(supportsAnnounce: true),
            child: child!,
          ),
          home: const StatisticsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('no trials at all: the empty state, and no range filter yet', (
    tester,
  ) async {
    await pumpScreen(tester, const []);

    expect(find.text('No Statistics Yet'), findsOneWidget);
    expect(find.byType(StatisticsDateRangeBar), findsNothing);
  });

  testWidgets('a range with no trials keeps the filter and a way back', (
    tester,
  ) async {
    // The only trial finished 90 days ago, so it is outside "Last 30 Days".
    await pumpScreen(tester, [_trial('old', endedDaysAgo: 90)]);
    expect(find.text('Total Trials'), findsOneWidget);

    await tester.tap(find.text('Last 30 Days'));
    await tester.pumpAndSettle();

    // Not the "nothing yet" screen: trials exist, just not in this range.
    expect(find.text('No Statistics Yet'), findsNothing);
    expect(find.byType(StatisticsDateRangeBar), findsOneWidget);
    expect(find.text(enL10n.statisticsNoTrialsInRangeTitle), findsOneWidget);
    expect(find.text('Total Trials'), findsNothing);

    await tester.tap(find.text(enL10n.statisticsShowAllTime));
    await tester.pumpAndSettle();

    expect(find.text('Total Trials'), findsOneWidget);
    expect(find.text(enL10n.statisticsNoTrialsInRangeTitle), findsNothing);
  });

  testWidgets('a range that contains a trial shows its statistics', (
    tester,
  ) async {
    await pumpScreen(tester, [
      _trial('recent', endedDaysAgo: 3),
      _trial('old', endedDaysAgo: 90),
    ]);

    await tester.tap(find.text('Last 30 Days'));
    await tester.pumpAndSettle();

    expect(find.text(enL10n.statisticsNoTrialsInRangeTitle), findsNothing);
    expect(find.text('Total Trials'), findsOneWidget);
  });

  testWidgets('Show All Time announces what happened', (tester) async {
    final spoken = <String>[];
    tester.binding.defaultBinaryMessenger.setMockDecodedMessageHandler<dynamic>(
      SystemChannels.accessibility,
      (message) async {
        final data = (message as Map)['data'];
        if (data is Map && data['message'] is String) {
          spoken.add(data['message'] as String);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger
          .setMockDecodedMessageHandler<dynamic>(
            SystemChannels.accessibility,
            null,
          ),
    );

    await pumpScreen(tester, [_trial('old', endedDaysAgo: 90)]);
    await tester.tap(find.text('Last 30 Days'));
    await tester.pumpAndSettle();
    expect(
      spoken,
      isEmpty,
      reason: 'choosing a range alone says nothing extra',
    );

    await tester.tap(find.text(enL10n.statisticsShowAllTime));
    await tester.pumpAndSettle();

    expect(spoken, [enL10n.statisticsShowingAllTime]);
  });

  test('last6Months cutoff clamps month-end dates (AUDIT-20)', () {
    final cutoff = StatisticsDateRange.last6Months.cutoff(
      DateTime(2026, 8, 31),
    );
    expect(cutoff, DateTime(2026, 2, 28));
  });

  testWidgets('Try Again on error invalidates upstream history (AUDIT-07)', (
    tester,
  ) async {
    var fail = true;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          allHistoryProvider.overrideWith((ref) async {
            if (fail) throw StateError('boom');
            return [_trial('ok', endedDaysAgo: 2).entry];
          }),
          allFoodsProvider.overrideWith(
            (ref) async => [_trial('ok', endedDaysAgo: 2).food!],
          ),
          allFoodCategoriesProvider.overrideWith(
            (ref) async => const <FoodCategory>[],
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: kTestLocalizationsDelegates,
          supportedLocales: kSupportedLocales,
          home: const StatisticsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Try Again'), findsOneWidget);
    fail = false;
    await tester.tap(find.text('Try Again'));
    await tester.pumpAndSettle();

    expect(find.text('Total Trials'), findsOneWidget);
  });
}
