import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/labeled_stat_bar_row.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';

class SymptomFrequencyChart extends StatelessWidget {
  final List<SymptomFrequency> data;

  const SymptomFrequencyChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return _NoReactionDataNote(
        text: context.l10n.statisticsTopObservationsEmpty,
      );
    }

    final maxCount = data.first.count; // list is pre-sorted, descending
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < data.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          _SymptomBarRow(entry: data[i], maxCount: maxCount),
        ],
      ],
    );
  }
}

class _SymptomBarRow extends StatelessWidget {
  final SymptomFrequency entry;
  final int maxCount;

  const _SymptomBarRow({required this.entry, required this.maxCount});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final localizedTag = localizedObservationTag(entry.tag, l10n);
    final fraction = maxCount == 0 ? 0.0 : entry.count / maxCount;

    return LabeledStatBarRow(
      label: localizedTag,
      labelWidth: 132,
      fraction: fraction,
      barColor: AppTheme.warning,
      trailing: DisplayFormat.integer(entry.count, locale),
      trailingWidth: 20,
      semanticsLabel: l10n.statisticsObservationLoggedSemantics(
        localizedTag,
        entry.count,
      ),
    );
  }
}

class _NoReactionDataNote extends StatelessWidget {
  final String text;
  const _NoReactionDataNote({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodySmall
          ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
    );
  }
}
