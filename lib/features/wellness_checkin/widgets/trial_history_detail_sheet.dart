import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/checkin_timeline_sheet.dart'
    show StageGroup, groupCheckInsByStage;
import 'package:reintro_log/core/widgets/semantic_heading.dart';

class TrialHistoryDetailSheet extends ConsumerWidget {
  final String foodId;
  final String foodName;
  final String trialId;

  const TrialHistoryDetailSheet({
    super.key,
    required this.foodId,
    required this.foodName,
    required this.trialId,
  });

  static Future<void> show(
    BuildContext context, {
    required String foodId,
    required String foodName,
    required String trialId,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => TrialHistoryDetailSheet(
        foodId: foodId,
        foodName: foodName,
        trialId: trialId,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(foodHistoryProvider(foodId));
    final foodAsync = ref.watch(foodByIdProvider(foodId));
    final isDeletedFood = foodAsync.maybeWhen(
      data: (f) => f == null,
      orElse: () => false,
    );

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        final bottomInset = MediaQuery.paddingOf(context).bottom;
        final brightness = Theme.of(context).brightness;
        final highContrast = MediaQuery.highContrastOf(context);
        final destructiveColor = AppTheme.destructiveText(
          brightness,
          highContrast: highContrast,
        );
        final entry = historyAsync.value
            ?.where((e) => e.id == trialId)
            .firstOrNull;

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
                            foodName,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        if (isDeletedFood)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 14,
                                  color: destructiveColor,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    'Removed from Food Vault — history '
                                    'preserved',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(color: destructiveColor),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (entry != null)
                          Text(
                            '${DisplayFormat.outcomeLabel(entry.outcome)} · '
                            '${DisplayFormat.date(entry.startedAt)} – '
                            '${DisplayFormat.date(entry.endedAt)}',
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
            Expanded(
              child: historyAsync.when(
                loading: () => SingleChildScrollView(
                  controller: scrollController,
                  padding: EdgeInsets.only(bottom: bottomInset),
                  child: const LoadingStateView(),
                ),
                error: (e, st) => SingleChildScrollView(
                  controller: scrollController,
                  padding: EdgeInsets.only(bottom: bottomInset),
                  child: InlineErrorState(
                    error: e,
                    message: 'This trial\'s history couldn\'t be loaded.',
                    onRetry: () => ref.invalidate(foodHistoryProvider(foodId)),
                  ),
                ),
                data: (entries) {
                  TrialHistoryEntry? resolved;
                  for (final e in entries) {
                    if (e.id == trialId) {
                      resolved = e;
                      break;
                    }
                  }
                  if (resolved == null) {
                    return SingleChildScrollView(
                      controller: scrollController,
                      padding: EdgeInsets.all(24 + bottomInset),
                      child: const Center(
                        child: Text('This trial is no longer available.'),
                      ),
                    );
                  }
                  if (resolved.checkIns.isEmpty) {
                    return SingleChildScrollView(
                      controller: scrollController,
                      padding: EdgeInsets.only(bottom: bottomInset),
                      child: const EmptyStateView(
                        icon: Icons.favorite_border,
                        illustrationAsset: 'empty_checkins',
                        title: 'No check-ins logged',
                      ),
                    );
                  }
                  return ListView(
                    controller: scrollController,
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottomInset),
                    children: [
                      for (final (label, checkIns) in groupCheckInsByStage(
                        resolved.checkIns,
                      ))
                        StageGroup(
                          foodId: foodId,
                          label: label,
                          checkIns: checkIns,
                        ),
                    ],
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
