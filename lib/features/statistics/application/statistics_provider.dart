import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/history/application/history_provider.dart';

/// Window of completed trials the Statistics screen reports on. A display
/// filter only; storage is untouched.
enum StatisticsDateRange { last30Days, last6Months, allTime }

extension StatisticsDateRangeCopy on StatisticsDateRange {
  String get label => switch (this) {
    StatisticsDateRange.last30Days => 'Last 30 Days',
    StatisticsDateRange.last6Months => '6 Months',
    StatisticsDateRange.allTime => 'All Time',
  };

  /// Earliest `endedAt` that still counts, or null for no bound. End date is
  /// used because it reflects recent progress, not when a long-finished trial
  /// started.
  DateTime? cutoff(DateTime now) {
    switch (this) {
      case StatisticsDateRange.last30Days:
        // Local calendar start-of-day avoids ±1h DST drift.
        return DateTime(now.year, now.month, now.day - 30);
      case StatisticsDateRange.last6Months:
        final monthIndex = (now.year * 12 + (now.month - 1)) - 6;
        final targetYear = monthIndex ~/ 12;
        final targetMonth = (monthIndex % 12) + 1;
        // Clamp day to the target month's length (e.g. Aug 31 -> Feb 28).
        final lastDay = DateTime(targetYear, targetMonth + 1, 0).day;
        return DateTime(targetYear, targetMonth, math.min(now.day, lastDay));
      case StatisticsDateRange.allTime:
        return null;
    }
  }
}

/// Selected range. Not persisted: it resets to All Time on app restart, but
/// survives tab switches because the Statistics tab stays mounted. A
/// [Notifier] because flutter_riverpod 3.x no longer ships StateProvider.
class StatisticsDateRangeNotifier extends Notifier<StatisticsDateRange> {
  @override
  StatisticsDateRange build() => StatisticsDateRange.allTime;

  void select(StatisticsDateRange range) => state = range;
}

final statisticsDateRangeProvider =
    NotifierProvider<StatisticsDateRangeNotifier, StatisticsDateRange>(
      StatisticsDateRangeNotifier.new,
    );

class OutcomeSlice {
  final FoodStatus status;
  final int count;

  const OutcomeSlice({required this.status, required this.count});
}

/// Average intensity by trial outcome, using only check-ins that have a rating
/// (unrated ones don't drag the average to zero).
///
/// There is one entry per outcome with at least one completed trial, even if
/// unrated ([average] null, [sampleSize] 0), so this stays in sync with
/// [TrialStatistics.outcomeDistribution].
class IntensityByOutcome {
  final FoodStatus status;
  final double? average;
  final int sampleSize;

  const IntensityByOutcome({
    required this.status,
    required this.average,
    required this.sampleSize,
  });

  bool get hasData => sampleSize > 0;
}

/// How often an observation tag was logged on check-ins of "Needs Review"
/// trials; tags from trials that ended Successful aren't reactions.
class SymptomFrequency {
  final String tag;
  final int count;

  const SymptomFrequency({required this.tag, required this.count});
}

/// Count of "Needs Review" check-ins in a [TimeAfterEating] window, out of all
/// rated reaction check-ins.
class ReactionTimingBucket {
  final TimeAfterEating bucket;
  final int count;
  final int totalRatedReactions;

  const ReactionTimingBucket({
    required this.bucket,
    required this.count,
    required this.totalRatedReactions,
  });

  double get fraction =>
      totalRatedReactions == 0 ? 0 : count / totalRatedReactions;
}

/// Success rate for one food category (e.g. "Tree Nuts: 3 of 4 successful").
/// Counts only trials whose food still exists, since a deleted food has no
/// category.
class CategoryPerformance {
  final String categoryName;
  final int successfulCount;
  final int needsReviewCount;

  const CategoryPerformance({
    required this.categoryName,
    required this.successfulCount,
    required this.needsReviewCount,
  });

  int get total => successfulCount + needsReviewCount;

  double get successRate => total == 0 ? 0 : successfulCount / total;
}

class TrialStatistics {
  final int totalTrials;
  final int totalCheckIns;
  final List<OutcomeSlice> outcomeDistribution;
  final List<IntensityByOutcome> intensityByOutcome;
  final List<SymptomFrequency> topSymptoms;
  final List<ReactionTimingBucket> reactionTiming;
  final List<CategoryPerformance> categoryPerformance;

  const TrialStatistics({
    required this.totalTrials,
    required this.totalCheckIns,
    required this.outcomeDistribution,
    required this.intensityByOutcome,
    required this.topSymptoms,
    required this.reactionTiming,
    required this.categoryPerformance,
  });

  int get successfulCount => outcomeDistribution
      .where((s) => s.status == FoodStatus.successful)
      .fold(0, (sum, s) => sum + s.count);

  /// 0–100; zero (not NaN) when there are no completed trials, so downstream
  /// code needn't guard.
  double get successRatePercent =>
      totalTrials == 0 ? 0 : (successfulCount / totalTrials) * 100;

  double get avgCheckInsPerTrial =>
      totalTrials == 0 ? 0 : totalCheckIns / totalTrials;

  bool get isEmpty => totalTrials == 0;

  static const empty = TrialStatistics(
    totalTrials: 0,
    totalCheckIns: 0,
    outcomeDistribution: [],
    intensityByOutcome: [],
    topSymptoms: [],
    reactionTiming: [],
    categoryPerformance: [],
  );
}

/// Whether any completed trial exists, whatever range is selected. Lets the
/// screen tell "nothing yet" from "nothing in this range", so a range with no
/// trials never takes the range filter away.
final hasTrialHistoryProvider = Provider<bool>(
  (ref) => ref.watch(allHistoryWithFoodProvider).value?.isNotEmpty ?? false,
);

final trialStatisticsProvider = Provider<AsyncValue<TrialStatistics>>((ref) {
  final historyAsync = ref.watch(allHistoryWithFoodProvider);
  final categoriesAsync = ref.watch(allFoodCategoriesProvider);
  final dateRange = ref.watch(statisticsDateRangeProvider);

  return historyAsync.whenData((allItems) {
    final cutoff = dateRange.cutoff(DateTime.now());
    final items = cutoff == null
        ? allItems
        : allItems.where((i) => !i.entry.endedAt.isBefore(cutoff)).toList();

    if (items.isEmpty) return TrialStatistics.empty;

    // Categories may still be loading (or errored); leave category performance
    // empty instead of fabricating an "Uncategorized" bucket.
    final loadedCategories = categoriesAsync.value;
    final categoryNameById = loadedCategories == null
        ? const <String, String>{}
        : {for (final c in loadedCategories) c.id: c.name};

    final byStatus = <FoodStatus, int>{};
    // Raw sums and counts per outcome, so the average is computed once at the
    // end without accumulated rounding error.
    final intensitySums = <FoodStatus, int>{};
    final intensityCounts = <FoodStatus, int>{};
    final tagCounts = <String, int>{};
    final timingCounts = <TimeAfterEating, int>{};
    var totalRatedReactions = 0;
    var totalCheckIns = 0;
    final categorySuccess = <String, int>{};
    final categoryReview = <String, int>{};

    for (final item in items) {
      final outcome = item.entry.outcome;
      byStatus.update(outcome, (n) => n + 1, ifAbsent: () => 1);
      totalCheckIns += item.entry.checkIns.length;

      final categoryId = item.food?.categoryId;
      final categoryName = categoryId == null
          ? null
          : categoryNameById[categoryId];
      if (categoryName != null) {
        if (outcome == FoodStatus.successful) {
          categorySuccess.update(categoryName, (n) => n + 1, ifAbsent: () => 1);
        } else if (outcome == FoodStatus.needsReview) {
          categoryReview.update(categoryName, (n) => n + 1, ifAbsent: () => 1);
        }
      }

      for (final checkIn in item.entry.checkIns) {
        final WellnessCheckIn(:intensity, :timeAfterEating, :observationTags) =
            checkIn;

        if (intensity != null) {
          intensitySums.update(
            outcome,
            (n) => n + intensity,
            ifAbsent: () => intensity,
          );
          intensityCounts.update(outcome, (n) => n + 1, ifAbsent: () => 1);
        }

        // Symptom frequency and reaction timing only cover Needs Review trials
        // (what reactions look like), not tags from Successful ones.
        if (outcome != FoodStatus.needsReview) continue;

        for (final tag in observationTags) {
          tagCounts.update(tag, (n) => n + 1, ifAbsent: () => 1);
        }
        if (timeAfterEating != null) {
          timingCounts.update(timeAfterEating, (n) => n + 1, ifAbsent: () => 1);
          totalRatedReactions++;
        }
      }
    }

    // Fixed display order, successes first to match the headline success rate,
    // rather than map insertion order.
    const displayOrder = [
      FoodStatus.successful,
      FoodStatus.needsReview,
      FoodStatus.untested,
    ];

    final topSymptoms =
        (tagCounts.entries.toList()..sort((a, b) {
              final byCount = b.value.compareTo(a.value);
              // Alphabetical tie-break so the top-5 list doesn't jitter between
              // rebuilds.
              return byCount != 0 ? byCount : a.key.compareTo(b.key);
            }))
            .take(5)
            .map((e) => SymptomFrequency(tag: e.key, count: e.value))
            .toList();

    final reactionTiming = [
      for (final bucket in TimeAfterEating.values)
        if (timingCounts.containsKey(bucket))
          ReactionTimingBucket(
            bucket: bucket,
            count: timingCounts[bucket]!,
            totalRatedReactions: totalRatedReactions,
          ),
    ];

    final categoryNames = {...categorySuccess.keys, ...categoryReview.keys};
    final categoryPerformance =
        categoryNames
            .map(
              (name) => CategoryPerformance(
                categoryName: name,
                successfulCount: categorySuccess[name] ?? 0,
                needsReviewCount: categoryReview[name] ?? 0,
              ),
            )
            .toList()
          ..sort((a, b) {
            // Lowest success rate first, so the category most worth a look surfaces
            // at the top.
            final byRate = a.successRate.compareTo(b.successRate);
            return byRate != 0 ? byRate : b.total.compareTo(a.total);
          });

    return TrialStatistics(
      totalTrials: items.length,
      totalCheckIns: totalCheckIns,
      outcomeDistribution: [
        for (final status in displayOrder)
          if (byStatus.containsKey(status))
            OutcomeSlice(status: status, count: byStatus[status]!),
      ],
      // Every outcome with a completed trial gets a row, even if unrated, so
      // this matches outcomeDistribution (see [IntensityByOutcome]).
      intensityByOutcome: [
        for (final status in displayOrder)
          if (byStatus.containsKey(status))
            IntensityByOutcome(
              status: status,
              average: intensityCounts.containsKey(status)
                  ? intensitySums[status]! / intensityCounts[status]!
                  : null,
              sampleSize: intensityCounts[status] ?? 0,
            ),
      ],
      topSymptoms: topSymptoms,
      reactionTiming: reactionTiming,
      categoryPerformance: categoryPerformance,
    );
  });
});
