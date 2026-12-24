import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/selectable_pill.dart';
import '../../../domain/entities/wellness_checkin.dart';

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
    return Semantics(
      container: true,
      label:
          'Time after eating, optional'
          '${value == null ? '' : ', currently ${value!.chipLabel}'}',
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final bucket in TimeAfterEating.values)
            SelectablePill(
              label: bucket.chipLabel,
              selected: value == bucket,
              exclusive: true,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              onSelected: (_) => onChanged(value == bucket ? null : bucket),
            ),
        ],
      ),
    );
  }
}
