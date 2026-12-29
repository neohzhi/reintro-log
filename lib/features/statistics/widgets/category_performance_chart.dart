import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/animated_stat_bar.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';

class CategoryPerformanceChart extends StatelessWidget {
  final List<CategoryPerformance> data;

  const CategoryPerformanceChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return Text(
        context.l10n.statisticsCategoryPerfEmpty,
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < data.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          _CategoryBarRow(entry: data[i]),
        ],
      ],
    );
  }
}

class _CategoryBarRow extends StatelessWidget {
  final CategoryPerformance entry;

  const _CategoryBarRow({required this.entry});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context);
    final percent = (entry.successRate * 100).round();

    return Semantics(
      label: context.l10n.statisticsCategoryPerfSemantics(
        entry.categoryName,
        percent,
        entry.successfulCount,
        entry.total,
      ),
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    entry.categoryName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  DisplayFormat.percent(percent, locale),
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  context.l10n.statisticsCategoryPerfRatio(
                    DisplayFormat.integer(entry.successfulCount, locale),
                    DisplayFormat.integer(entry.total, locale),
                  ),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            AnimatedStatBar(
              fraction: entry.successRate,
              color: colorScheme.primary,
              minHeight: 8,
            ),
          ],
        ),
      ),
    );
  }
}
