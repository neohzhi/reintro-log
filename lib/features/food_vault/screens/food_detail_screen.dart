import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/confirm_delete_food.dart';
import 'package:reintro_log/core/widgets/confirm_delete_trial.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/notification_permission_sheet.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/core/widgets/status_pill.dart';
import 'package:reintro_log/core/widgets/swipe_to_delete_background.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/food_vault/widgets/add_food_dialog.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';
import 'package:reintro_log/features/trial_workflow/widgets/past_trial_summary_dialog.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/checkin_timeline_sheet.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/trial_history_detail_sheet.dart';

class FoodDetailScreen extends ConsumerStatefulWidget {
  final String foodId;

  const FoodDetailScreen({super.key, required this.foodId});

  @override
  ConsumerState<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends ConsumerState<FoodDetailScreen> {
  bool _deleting = false;

  @override
  Widget build(BuildContext context) {
    final foodAsync = ref.watch(foodByIdProvider(widget.foodId));
    final food = foodAsync.value;
    final activeTrial = ref.watch(activeTrialProvider).value;
    final hasActiveTrial = activeTrial?.foodId == widget.foodId;

    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.foodDetailTitle),
        actions: food == null
            ? null
            : [
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: l10n.foodDetailEditTooltip,
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (context) => AddFoodDialog(existing: food),
                  ),
                ),
                IconButton(
                  icon: _deleting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator.adaptive(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.delete_outline),
                  tooltip: hasActiveTrial
                      ? l10n.foodDetailDeleteBlockedTooltip
                      : l10n.foodDetailDeleteTooltip,
                  onPressed: (_deleting || hasActiveTrial)
                      ? null
                      : () => _confirmDelete(food.name),
                ),
              ],
      ),
      body: foodAsync.when(
        loading: () => const LoadingStateView(),
        error: (e, st) => ErrorStateView(
          error: e,
          onRetry: () => ref.invalidate(foodByIdProvider(widget.foodId)),
        ),
        data: (food) {
          if (food == null) {
            return Center(child: Text(l10n.foodDetailMissing));
          }
          return _FoodDetailBody(food: food);
        },
      ),
    );
  }

  Future<void> _confirmDelete(String foodName) async {
    if (_deleting) return;
    final confirmed = await confirmDeleteFood(context, foodName);
    if (confirmed != true) return;
    if (!mounted) return;

    setState(() => _deleting = true);
    try {
      final deleted = await ref
          .read(foodVaultProvider.notifier)
          .deleteFood(widget.foodId);
      if (!mounted) return;
      if (!deleted) {
        AppSnackBar.show(context, context.l10n.foodDeleteActiveTrialBlocked);
        return;
      }
      context.pop();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          context.l10n.foodDetailDeleteError,
          error: e,
        );
      }
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }
}

class _FoodDetailBody extends ConsumerStatefulWidget {
  final Food food;

  const _FoodDetailBody({required this.food});

  @override
  ConsumerState<_FoodDetailBody> createState() => _FoodDetailBodyState();
}

class _FoodDetailBodyState extends ConsumerState<_FoodDetailBody> {
  bool _startingTrial = false;
  final Set<String> _deletingEntryIds = {};

  @override
  Widget build(BuildContext context) {
    final food = widget.food;
    final textTheme = Theme.of(context).textTheme;
    final categoriesAsync = ref.watch(allFoodCategoriesProvider);
    final historyAsync = ref.watch(foodHistoryProvider(food.id));
    final activeTrial = ref.watch(activeTrialProvider).value;
    final canStartTrial = activeTrial == null && !_startingTrial;
    final isThisFoodsTrial = activeTrial?.foodId == food.id;

    final categoryName = categoriesAsync.maybeWhen(
      data: (categories) {
        for (final c in categories) {
          if (c.id == food.categoryId) return c.name;
        }
        return null;
      },
      orElse: () => null,
    );

    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final bottomPadding = MediaQuery.paddingOf(context).bottom + 32;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(food.name, style: textTheme.headlineMedium),
                if (categoryName != null) ...[
                  const SizedBox(height: 4),
                  Text(categoryName, style: textTheme.bodyLarge),
                ],
                const SizedBox(height: 10),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: StatusPill(status: food.status),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: canStartTrial ? () => _startTrial(food) : null,
                    child: _startingTrial
                        // A spinner needs a label, or the disabled button is announced
                        // with no name.
                        ? Semantics(
                            label: l10n.foodDetailStartingTrialSemantics,
                            child: const ExcludeSemantics(
                              child: SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator.adaptive(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                          )
                        : Text(
                            activeTrial == null
                                ? l10n.homeStartTrialCta
                                : isThisFoodsTrial
                                ? l10n.foodDetailTrialOngoing
                                : l10n.foodDetailFinishCurrentFirst,
                            textAlign: TextAlign.center,
                          ),
                  ),
                ),
                const SizedBox(height: 32),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SemanticHeading(
                      child: Text(
                        l10n.foodDetailHistoryTitle,
                        style: textTheme.titleLarge,
                      ),
                    ),
                    TextButton(
                      onPressed: () => CheckInTimelineSheet.show(
                        context,
                        foodId: food.id,
                        foodName: food.name,
                      ),
                      child: Text(l10n.foodDetailViewFullHistory),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
        ...historyAsync.when<List<Widget>>(
          loading: () => [
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(
                16,
                16,
                16,
                bottomPadding,
              ),
              sliver: SliverToBoxAdapter(
                child: Center(
                  child: Semantics(
                    label: l10n.foodDetailLoadingHistorySemantics,
                    liveRegion: true,
                    child: const CircularProgressIndicator.adaptive(),
                  ),
                ),
              ),
            ),
          ],
          error: (e, st) => [
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(16, 0, 16, bottomPadding),
              sliver: SliverToBoxAdapter(
                child: InlineErrorRow(
                  error: e,
                  message: l10n.foodDetailHistoryLoadError,
                  onRetry: () => ref.invalidate(foodHistoryProvider(food.id)),
                ),
              ),
            ),
          ],
          data: (entries) {
            if (entries.isEmpty) {
              return [
                SliverPadding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    16,
                    0,
                    16,
                    bottomPadding,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: EmptyStateView(
                      icon: Icons.history,
                      illustrationAsset: 'empty_food_trials',
                      title: l10n.foodDetailNoPastTrialsTitle,
                      body: l10n.foodDetailNoPastTrialsBody,
                    ),
                  ),
                ),
              ];
            }
            return [
              SliverPadding(
                padding: EdgeInsetsDirectional.only(bottom: bottomPadding),
                sliver: SliverList.separated(
                  itemCount: entries.length,
                  separatorBuilder: (context, _) => Divider(
                    height: 1,
                    thickness: 1,
                    indent: 16,
                    endIndent: 16,
                    color: Theme.of(context).colorScheme.outlineVariant
                        .withValues(alpha: 0.4),
                  ),
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    // Shared by the swipe's confirmDismiss and the accessible
                    // Semantics.onDismiss action.
                    Future<bool> confirmAndDelete() async {
                      if (_deletingEntryIds.contains(entry.id)) return false;
                      final confirmed = await confirmDeleteTrial(
                        context,
                        food.name,
                      );
                      if (!confirmed || !mounted) return false;
                      setState(() => _deletingEntryIds.add(entry.id));
                      try {
                        // Awaited here rather than in onDismissed (see
                        // CheckInCard.build).
                        await ref
                            .read(trialWorkflowProvider.notifier)
                            .deleteHistoryEntry(entry);
                        if (!mounted) return false;
                        try {
                          final _ = await ref.refresh(
                            foodHistoryProvider(food.id).future,
                          );
                        } catch (_) {}
                        return true;
                      } catch (e) {
                        if (mounted && context.mounted) {
                          AppSnackBar.error(
                            context,
                            context.l10n.historyDeleteTrialError,
                            error: e,
                          );
                        }
                        return false;
                      } finally {
                        if (mounted) {
                          setState(() => _deletingEntryIds.remove(entry.id));
                        }
                      }
                    }

                    return Semantics(
                      onDismiss: () => confirmAndDelete(),
                      customSemanticsActions: {
                        CustomSemanticsAction(
                          label: l10n.foodDetailDeleteTrialAction,
                        ): () =>
                            confirmAndDelete(),
                      },
                      child: Dismissible(
                        key: ValueKey(entry.id),
                        direction: DismissDirection.endToStart,
                        background: const SwipeToDeleteBackground(
                          borderRadius: BorderRadius.zero,
                        ),
                        confirmDismiss: (_) => confirmAndDelete(),
                        child: Material(
                          type: MaterialType.transparency,
                          child: ListTile(
                            contentPadding:
                                const EdgeInsetsDirectional.symmetric(
                                  horizontal: 16,
                                  vertical: 4,
                                ),
                            title: Text(
                              DisplayFormat.outcomeLabel(entry.outcome, l10n),
                            ),
                            subtitle: Text(
                              l10n.commonDateRange(
                                DisplayFormat.date(entry.startedAt, locale),
                                DisplayFormat.date(entry.endedAt, locale),
                              ),
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => TrialHistoryDetailSheet.show(
                              context,
                              foodId: food.id,
                              foodName: food.name,
                              trialId: entry.id,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ];
          },
        ),
      ],
    );
  }

  Future<void> _startTrial(Food food) async {
    if (_startingTrial) return;

    setState(() => _startingTrial = true);
    try {
      final proceed = await PastTrialSummaryDialog.maybeShow(
        context,
        ref: ref,
        food: food,
      );
      if (!proceed || !mounted) return;

      await maybePrimeNotificationPermission(context, ref);
      if (!mounted) return;

      await ref.read(trialWorkflowProvider.notifier).startTrial(food.id);
      if (!mounted) return;
      context.go('/');
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(context, context.l10n.couldntStartTrial, error: e);
      }
    } finally {
      if (mounted) setState(() => _startingTrial = false);
    }
  }
}
