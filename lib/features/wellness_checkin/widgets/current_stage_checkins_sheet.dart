import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/checkin_timeline_sheet.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';

class CurrentStageCheckInsSheet extends ConsumerWidget {
  final String foodId;
  final String foodName;

  const CurrentStageCheckInsSheet({
    super.key,
    required this.foodId,
    required this.foodName,
  });

  static Future<void> show(
    BuildContext context, {
    required String foodId,
    required String foodName,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) =>
          CurrentStageCheckInsSheet(foodId: foodId, foodName: foodName),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trial = ref.watch(activeTrialProvider).value;
    // The trial may end or move to another stage/food while the sheet is open;
    // fall back to an empty list.
    final matchesFood = trial != null && trial.foodId == foodId;
    final stageLabel = matchesFood ? trial.stage.shortLabel : null;
    final checkIns = matchesFood
        ? trial.currentStageCheckIns
        : const <WellnessCheckIn>[];

    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SemanticHeading(
                          child: Text(
                            UiCopy.currentStageCheckInsTitle,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        if (stageLabel != null)
                          Text(
                            stageLabel,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 2, 12, 2),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    CheckInTimelineSheet.show(
                      context,
                      foodId: foodId,
                      foodName: foodName,
                    );
                  },
                  child: const Text(UiCopy.viewFullHistoryCta),
                ),
              ),
            ),
            Expanded(
              child: checkIns.isEmpty
                  ? const EmptyStateView(
                      icon: Icons.favorite_border,
                      title: 'No check-ins for this stage',
                      body: 'Check-ins for this stage appear here.',
                    )
                  : ListView(
                      controller: scrollController,
                      padding: EdgeInsets.fromLTRB(
                        16,
                        16,
                        16,
                        16 + MediaQuery.paddingOf(context).bottom,
                      ),
                      children: [
                        for (final checkIn in checkIns)
                          CheckInCard(foodId: foodId, checkIn: checkIn),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }
}
