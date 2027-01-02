import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/checkin_timeline_sheet.dart'
    show CheckInCard, groupCheckInsByStage;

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
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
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
              padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 8),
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
                            padding: const EdgeInsetsDirectional.only(top: 2),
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
                                    l10n.trialHistoryDetailDeletedFood,
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(color: destructiveColor),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (entry != null)
                          Text(
                            l10n.trialHistoryOutcomeDateSummary(
                              DisplayFormat.outcomeLabel(entry.outcome, l10n),
                              DisplayFormat.date(entry.startedAt, locale),
                              DisplayFormat.date(entry.endedAt, locale),
                            ),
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
                    tooltip: l10n.commonClose,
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
                  padding: EdgeInsetsDirectional.only(bottom: bottomInset),
                  child: const LoadingStateView(),
                ),
                error: (e, st) => SingleChildScrollView(
                  controller: scrollController,
                  padding: EdgeInsetsDirectional.only(bottom: bottomInset),
                  child: InlineErrorState(
                    error: e,
                    message: l10n.trialHistoryDetailLoadError,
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
                      padding: EdgeInsetsDirectional.all(24 + bottomInset),
                      child: Center(
                        child: Text(l10n.trialHistoryDetailUnavailable),
                      ),
                    );
                  }
                  if (resolved.checkIns.isEmpty) {
                    return SingleChildScrollView(
                      controller: scrollController,
                      padding: EdgeInsetsDirectional.only(bottom: bottomInset),
                      child: EmptyStateView(
                        icon: Icons.favorite_border,
                        illustrationAsset: 'empty_checkins',
                        title: l10n.trialHistoryDetailEmpty,
                      ),
                    );
                  }
                  final items = <Object>[];
                  for (final (label, checkIns) in groupCheckInsByStage(
                    resolved.checkIns,
                    l10n,
                  )) {
                    items.add(label);
                    final sorted = [...checkIns]
                      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
                    items.addAll(sorted);
                  }
                  return ListView.builder(
                    controller: scrollController,
                    padding: EdgeInsetsDirectional.fromSTEB(
                      16,
                      16,
                      16,
                      16 + bottomInset,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      if (item is String) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: SemanticHeading(
                            child: Text(
                              item,
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                            ),
                          ),
                        );
                      }
                      return CheckInCard(
                        foodId: foodId,
                        checkIn: item as WellnessCheckIn,
                      );
                    },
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
