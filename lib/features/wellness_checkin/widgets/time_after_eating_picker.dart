import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/selectable_pill.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';

class TimeAfterEatingPicker extends StatelessWidget {
  final TimeAfterEating? value;
  final ValueChanged<TimeAfterEating?> onChanged;

  const TimeAfterEatingPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final containerLabel = value == null
        ? l10n.timeAfterSemanticsUnset
        : l10n.timeAfterSemanticsSet(
            localizedTimeAfterEatingChip(value!, l10n),
          );

    return Semantics(
      container: true,
      label: containerLabel,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final bucket in TimeAfterEating.values)
            SelectablePill(
              label: localizedTimeAfterEatingChip(bucket, l10n),
              selected: value == bucket,
              exclusive: true,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              onSelected: (_) => onChanged(value == bucket ? null : bucket),
            ),
        ],
      ),
    );
  }
}
