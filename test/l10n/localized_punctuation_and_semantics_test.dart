import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';
import 'package:reintro_log/features/statistics/widgets/category_performance_chart.dart';
import 'package:reintro_log/features/statistics/widgets/outcome_pie_chart.dart';
import 'package:reintro_log/features/statistics/widgets/reaction_timing_donut_chart.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/personal_notes_field.dart';

import '../l10n/test_l10n_app.dart';

Widget _wrap(Locale locale, Widget child) => MaterialApp(
  theme: AppTheme.light(),
  locale: locale,
  supportedLocales: kSupportedLocales,
  localizationsDelegates: kTestLocalizationsDelegates,
  localeListResolutionCallback: resolveAppLocaleList,
  home: Scaffold(body: child),
);

void main() {
  testWidgets(
    'chart semantics use localized list separator in en and zh-Hans',
    (tester) async {
      const hans = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans');
      const slices = [
        OutcomeSlice(status: FoodStatus.successful, count: 2),
        OutcomeSlice(status: FoodStatus.needsReview, count: 1),
      ];
      const timing = [
        ReactionTimingBucket(
          bucket: TimeAfterEating.under30Min,
          count: 1,
          totalRatedReactions: 2,
        ),
        ReactionTimingBucket(
          bucket: TimeAfterEating.oneToTwoHours,
          count: 1,
          totalRatedReactions: 2,
        ),
      ];

      final handle = tester.ensureSemantics();
      try {
        await tester.pumpWidget(
          _wrap(hans, const OutcomePieChart(slices: slices, total: 3)),
        );
        await tester.pumpAndSettle();
        final pieSemantics = tester.getSemantics(find.byType(OutcomePieChart));
        expect(pieSemantics.label, contains('、'));

        await tester.pumpWidget(
          _wrap(hans, const ReactionTimingDonutChart(data: timing)),
        );
        await tester.pumpAndSettle();
        final donutSemantics = tester.getSemantics(
          find.byType(ReactionTimingDonutChart),
        );
        expect(donutSemantics.label, contains('、'));

        await tester.pumpWidget(
          _wrap(
            const Locale('en'),
            const OutcomePieChart(slices: slices, total: 3),
          ),
        );
        await tester.pumpAndSettle();
        final enPieSemantics = tester.getSemantics(
          find.byType(OutcomePieChart),
        );
        expect(enPieSemantics.label, contains(', '));
      } finally {
        handle.dispose();
      }
    },
  );

  testWidgets('CategoryPerformanceChart formats ratio via ARB template', (
    tester,
  ) async {
    const hans = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans');
    const data = [
      CategoryPerformance(
        categoryName: 'Dairy',
        successfulCount: 3,
        needsReviewCount: 1,
      ),
    ];

    await tester.pumpWidget(
      _wrap(hans, const CategoryPerformanceChart(data: data)),
    );
    await tester.pumpAndSettle();
    expect(find.text('（3/4）'), findsOneWidget);

    await tester.pumpWidget(
      _wrap(const Locale('en'), const CategoryPerformanceChart(data: data)),
    );
    await tester.pumpAndSettle();
    expect(find.text('(3/4)'), findsOneWidget);
  });

  testWidgets('PersonalNotesField counter exposes localized semantics label', (
    tester,
  ) async {
    final controller = TextEditingController(
      text: 'a' * (WellnessCheckIn.maxNoteLength - 10),
    );
    addTearDown(controller.dispose);
    final handle = tester.ensureSemantics();
    try {
      await tester.pumpWidget(
        _wrap(const Locale('en'), PersonalNotesField(controller: controller)),
      );
      await tester.pumpAndSettle();

      final expected = enL10n.notesCharacterCounterSemantics(
        DisplayFormat.integer(
          WellnessCheckIn.maxNoteLength - 10,
          const Locale('en'),
        ),
        DisplayFormat.integer(
          WellnessCheckIn.maxNoteLength,
          const Locale('en'),
        ),
      );
      expect(find.bySemanticsLabel(expected), findsOneWidget);
    } finally {
      handle.dispose();
    }
  });
}
