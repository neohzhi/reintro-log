import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/utils/a11y_announce.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/history/application/history_provider.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';
import 'package:reintro_log/features/statistics/widgets/category_performance_chart.dart';
import 'package:reintro_log/features/statistics/widgets/intensity_bar_chart.dart';
import 'package:reintro_log/features/statistics/widgets/outcome_pie_chart.dart';
import 'package:reintro_log/features/statistics/widgets/reaction_timing_donut_chart.dart';
import 'package:reintro_log/features/statistics/widgets/statistics_date_range_bar.dart';
import 'package:reintro_log/features/statistics/widgets/symptom_frequency_chart.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';

/// Aggregate reporting across completed trials (outcome distribution, intensity
/// patterns), computed from [allHistoryWithFoodProvider]. HistoryScreen, opened
/// from the AppBar icon, owns the raw per-trial list.
class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(trialStatisticsProvider);
    final hasHistory = ref.watch(hasTrialHistoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_outlined),
            tooltip: 'Trial History',
            onPressed: () => context.push('/statistics/history'),
          ),
        ],
      ),
      body: StateFade(
        stateKey: statsAsync.when(
          loading: () => 'loading',
          error: (e, st) => 'error',
          data: (_) => hasHistory ? 'data' : 'empty',
        ),
        child: statsAsync.when(
          loading: () => const LoadingStateView(),
          error: (e, st) => ErrorStateView(
            error: e,
            onRetry: () {
              ref.invalidate(allHistoryProvider);
              ref.invalidate(allHistoryWithFoodProvider);
              ref.invalidate(allFoodCategoriesProvider);
              ref.invalidate(allFoodsProvider);
            },
          ),
          data: (stats) {
            if (!hasHistory) {
              return const EmptyStateView(
                icon: Icons.bar_chart_outlined,
                illustrationAsset: 'empty_statistics',
                title: 'No Statistics Yet',
                body: 'Complete a trial to see your results here.',
              );
            }
            return ListView(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.paddingOf(context).bottom + 16,
              ),
              children: [
                const StatisticsDateRangeBar(),
                const SizedBox(height: 16),
                if (stats.isEmpty)
                  const _NoTrialsInRange()
                else ...[
                  _KpiGrid(stats: stats),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: 'Outcome Distribution',
                    child: OutcomePieChart(
                      slices: stats.outcomeDistribution,
                      total: stats.totalTrials,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: 'Intensity by Outcome',
                    subtitle: 'Average of 1–5 ratings',
                    child: IntensityBarChart(data: stats.intensityByOutcome),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: 'Top Reported Observations',
                    subtitle: 'From Needs Review trials',
                    child: SymptomFrequencyChart(data: stats.topSymptoms),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: 'Reaction Timing',
                    subtitle: 'Time after eating, Needs Review trials',
                    child: ReactionTimingDonutChart(data: stats.reactionTiming),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: 'Category Performance',
                    child: CategoryPerformanceChart(
                      data: stats.categoryPerformance,
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _KpiGrid extends StatelessWidget {
  final TrialStatistics stats;

  const _KpiGrid({required this.stats});

  @override
  Widget build(BuildContext context) {
    final cards = [
      _KpiCard(
        icon: Icons.checklist_rtl,
        label: 'Total Trials',
        value: '${stats.totalTrials}',
      ),
      _KpiCard(
        icon: Icons.check_circle_outline,
        label: 'Success Rate',
        value: '${stats.successRatePercent.round()}%',
      ),
      _KpiCard(
        icon: Icons.fact_check_outlined,
        label: 'Check-ins Logged',
        value: '${stats.totalCheckIns}',
      ),
      _KpiCard(
        icon: Icons.equalizer,
        label: 'Avg Check-ins / Trial',
        value: stats.avgCheckInsPerTrial.toStringAsFixed(1),
      ),
    ];

    // Two content-sized rows instead of a fixed-aspect GridView: fixed cell
    // heights overflow at large text sizes. IntrinsicHeight with stretch keeps
    // paired cards equal in height.
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: cards[0]),
              const SizedBox(width: 12),
              Expanded(child: cards[1]),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: cards[2]),
              const SizedBox(width: 12),
              Expanded(child: cards[3]),
            ],
          ),
        ),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _KpiCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: '$label: $value',
      child: ExcludeSemantics(
        child: GlassCard(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // Sized to content so the card grows with large text instead of
              // overflowing.
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: colorScheme.primary, size: 22),
                const SizedBox(height: 12),
                Text(
                  value,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const _SectionCard({required this.title, this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return GlassCard(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SemanticHeading(
              child: Text(
                title,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(
                subtitle!,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 20),
            child,
          ],
        ),
      ),
    );
  }
}

/// Shown in place of the charts when the selected range has no completed
/// trials. The range pills stay above it, and the button is the way back.
class _NoTrialsInRange extends ConsumerWidget {
  const _NoTrialsInRange();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    // A live region, so a screen reader hears the result of pressing a range.
    return Semantics(
      liveRegion: true,
      child: GlassCard(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              SemanticHeading(
                child: Text(
                  UiCopy.statisticsNoTrialsInRangeTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                UiCopy.statisticsNoTrialsInRangeBody,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {
                  // This button disappears as the charts replace it, so say
                  // what happened.
                  announce(context, UiCopy.statisticsShowingAllTime);
                  ref
                      .read(statisticsDateRangeProvider.notifier)
                      .select(StatisticsDateRange.allTime);
                },
                child: const Text(UiCopy.statisticsShowAllTime),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
