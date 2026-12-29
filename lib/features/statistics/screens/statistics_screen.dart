import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/a11y_announce.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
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

/// Aggregate reporting across completed trials (outcome distribution, intensity
/// patterns), computed from [allHistoryWithFoodProvider]. HistoryScreen, opened
/// from the AppBar icon, owns the raw per-trial list.
class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final statsAsync = ref.watch(trialStatisticsProvider);
    final hasHistory = ref.watch(hasTrialHistoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.statisticsTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_outlined),
            tooltip: l10n.foodDetailHistoryTitle,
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
              return EmptyStateView(
                icon: Icons.bar_chart_outlined,
                illustrationAsset: 'empty_statistics',
                title: l10n.statisticsEmptyTitle,
                body: l10n.statisticsEmptyBody,
              );
            }
            return ListView(
              padding: EdgeInsetsDirectional.fromSTEB(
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
                    title: l10n.statisticsOutcomeDistributionTitle,
                    child: OutcomePieChart(
                      slices: stats.outcomeDistribution,
                      total: stats.totalTrials,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: l10n.statisticsIntensityTitle,
                    subtitle: l10n.statisticsIntensitySubtitle,
                    child: IntensityBarChart(data: stats.intensityByOutcome),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: l10n.statisticsTopObservationsTitle,
                    subtitle: l10n.statisticsTopObservationsSubtitle,
                    child: SymptomFrequencyChart(data: stats.topSymptoms),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: l10n.statisticsReactionTimingTitle,
                    subtitle: l10n.statisticsReactionTimingSubtitle,
                    child: ReactionTimingDonutChart(data: stats.reactionTiming),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    title: l10n.statisticsCategoryPerfTitle,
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
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final cards = [
      _KpiCard(
        icon: Icons.checklist_rtl,
        label: l10n.statisticsKpiTotalTrials,
        value: DisplayFormat.integer(stats.totalTrials, locale),
      ),
      _KpiCard(
        icon: Icons.check_circle_outline,
        label: l10n.statisticsKpiSuccessRate,
        value: DisplayFormat.percent(stats.successRatePercent.round(), locale),
      ),
      _KpiCard(
        icon: Icons.fact_check_outlined,
        label: l10n.statisticsKpiCheckInsLogged,
        value: DisplayFormat.integer(stats.totalCheckIns, locale),
      ),
      _KpiCard(
        icon: Icons.equalizer,
        label: l10n.statisticsKpiAvgCheckIns,
        value: DisplayFormat.decimal(stats.avgCheckInsPerTrial, locale),
      ),
    ];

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
      label: context.l10n.statisticsKpiSemantics(label, value),
      child: ExcludeSemantics(
        child: GlassCard(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
        padding: const EdgeInsetsDirectional.all(16),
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
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      liveRegion: true,
      child: GlassCard(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsetsDirectional.all(20),
          child: Column(
            children: [
              SemanticHeading(
                child: Text(
                  l10n.statisticsNoTrialsInRangeTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.statisticsNoTrialsInRangeBody,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {
                  announce(context, l10n.statisticsShowingAllTime);
                  ref
                      .read(statisticsDateRangeProvider.notifier)
                      .select(StatisticsDateRange.allTime);
                },
                child: Text(
                  l10n.statisticsShowAllTime,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
