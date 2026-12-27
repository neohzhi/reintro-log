import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/core/widgets/selectable_pill.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';
import 'package:reintro_log/core/widgets/chip_row.dart';

/// Pills for choosing the Statistics time range, in the scrolling content
/// rather than the AppBar, where three labels don't reliably fit at large text
/// sizes. Uses [SelectablePill] and a horizontal [ListView.separated] like the
/// other single-select filter bars.
class StatisticsDateRangeBar extends ConsumerWidget {
  const StatisticsDateRangeBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(statisticsDateRangeProvider);

    return Semantics(
      container: true,
      label: 'Time range filter',
      child: ChipRow(
        children: [
          for (final range in StatisticsDateRange.values)
            SelectablePill(
              label: range.label,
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
