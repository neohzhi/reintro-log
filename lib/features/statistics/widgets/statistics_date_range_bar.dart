import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/chip_row.dart';
import 'package:reintro_log/core/widgets/selectable_pill.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';

/// Pills for choosing the Statistics time range, in the scrolling content.
class StatisticsDateRangeBar extends ConsumerWidget {
  const StatisticsDateRangeBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final selected = ref.watch(statisticsDateRangeProvider);

    return Semantics(
      container: true,
      label: l10n.statisticsTimeRangeSemantics,
      child: ChipRow(
        children: [
          for (final range in StatisticsDateRange.values)
            SelectablePill(
              label: localizedDateRange(range, l10n),
              selected: selected == range,
              exclusive: true,
              onSelected: (_) =>
                  ref.read(statisticsDateRangeProvider.notifier).select(range),
            ),
        ],
      ),
    );
  }
}
