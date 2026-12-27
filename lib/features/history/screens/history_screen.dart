import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/utils/clears_selection_on_tab_change.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/confirm_delete_trial.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/core/widgets/status_pill.dart';
import 'package:reintro_log/core/widgets/swipe_to_delete_background.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/trial_history_detail_sheet.dart';
import 'package:reintro_log/features/history/application/history_provider.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen>
    with ClearsSelectionOnTabChange<HistoryScreen> {
  final Set<String> _selectedIds = {};
  final Set<String> _deletingEntryIds = {};

  final _enteredEntryIds = EnteredIdTracker();

  bool _isBulkDeleting = false;

  @override
  bool get hasActiveSelection => _selectedIds.isNotEmpty;

  @override
  void clearSelectionForTabChange() => _clearSelection();

  void _toggleSelected(String id) {
    HapticFeedback.selectionClick();
    setState(() {
      if (!_selectedIds.remove(id)) _selectedIds.add(id);
    });
  }

  void _clearSelection() {
    setState(() => _selectedIds.clear());
  }

  @override
  Widget build(BuildContext context) {
    final historyAsync = ref.watch(allHistoryWithFoodProvider);
    final items = historyAsync.value ?? const <HistoryEntryWithFood>[];
    final validSelectedIds = _selectedIds.intersection(
      items.map((i) => i.entry.id).toSet(),
    );
    final isSelecting = validSelectedIds.isNotEmpty;
    final allSelected =
        items.isNotEmpty && validSelectedIds.length == items.length;
    final largeScale = MediaQuery.textScalerOf(context).scale(1.0) >= 1.6;
    final brightness = Theme.of(context).brightness;
    final highContrast = MediaQuery.highContrastOf(context);

    return PopScope(
      canPop: !isSelecting,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && isSelecting) {
          _clearSelection();
        }
      },
      child: Scaffold(
        appBar: isSelecting
            ? AppBar(
                leading: IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: UiCopy.cancelSelectionTooltip,
                  onPressed: _clearSelection,
                ),
                title: Text('${validSelectedIds.length} selected'),
                actions: [
                  IconButton(
                    icon: Icon(allSelected ? Icons.deselect : Icons.select_all),
                    tooltip: allSelected
                        ? UiCopy.deselectAllTooltip
                        : UiCopy.selectAllTooltip,
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      setState(() {
                        if (allSelected) {
                          _selectedIds.clear();
                        } else {
                          _selectedIds
                            ..clear()
                            ..addAll(items.map((i) => i.entry.id));
                        }
                      });
                    },
                  ),
                  IconButton(
                    icon: _isBulkDeleting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.delete_outline),
                    tooltip: UiCopy.deleteSelectedTooltip,
                    onPressed: validSelectedIds.isEmpty || _isBulkDeleting
                        ? null
                        : () => _confirmBulkDelete(
                            context,
                            ref,
                            items
                                .where(
                                  (i) => validSelectedIds.contains(i.entry.id),
                                )
                                .map((i) => i.entry)
                                .toList(),
                          ),
                  ),
                ],
              )
            : AppBar(title: const Text(UiCopy.trialHistoryTitle)),
        body: StateFade(
          stateKey: historyAsync.when(
            loading: () => 'loading',
            error: (e, st) => 'error',
            data: (_) => 'data',
          ),
          child: historyAsync.when(
            loading: () => const LoadingStateView(),
            error: (e, st) => ErrorStateView(
              error: e,
              onRetry: () {
                ref.invalidate(allHistoryProvider);
                ref.invalidate(allHistoryWithFoodProvider);
                ref.invalidate(allFoodsProvider);
              },
            ),
            data: (_) {
              if (items.isEmpty) {
                return const EmptyStateView(
                  icon: Icons.history,
                  illustrationAsset: 'empty_history',
                  title: 'No Completed Trials Yet',
                  body: 'Finished trials appear here with their outcome.',
                );
              }
              return ListView.builder(
                padding: EdgeInsets.fromLTRB(
                  0,
                  8,
                  0,
                  MediaQuery.paddingOf(context).bottom + 16,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  final id = item.entry.id;
                  final foodName = item.food?.name ?? UiCopy.deletedFoodName;
                  final selected = validSelectedIds.contains(id);

                  final row = GlassCard(
                    margin: EdgeInsets.zero,
                    child: ListTile(
                      dense: !largeScale,
                      visualDensity: largeScale
                          ? VisualDensity.standard
                          : VisualDensity.compact,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      leading: isSelecting
                          ? Checkbox(
                              key: ValueKey('checkbox-$id'),
                              value: selected,
                              onChanged: (_) => _toggleSelected(id),
                            )
                          : null,
                      title: Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            foodName,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: glassCardTextColor(context)),
                          ),
                          _CheckInCountBadge(count: item.entry.checkIns.length),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _formatCompleted(item.entry.endedAt),
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                          ),
                          if (item.food == null) ...[
                            const SizedBox(height: 2),
                            Text(
                              'Food deleted — history kept',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppTheme.destructiveText(
                                      brightness,
                                      highContrast: highContrast,
                                    ),
                                  ),
                            ),
                          ],
                          if (largeScale) ...[
                            const SizedBox(height: 6),
                            StatusPill(status: item.entry.outcome),
                          ],
                        ],
                      ),
                      trailing: largeScale
                          ? (isSelecting
                                ? null
                                : const Icon(Icons.chevron_right))
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                StatusPill(status: item.entry.outcome),
                                if (!isSelecting) ...[
                                  const SizedBox(width: 4),
                                  const Icon(Icons.chevron_right),
                                ],
                              ],
                            ),
                      minVerticalPadding: 10,
                      selected: selected,
                      selectedTileColor: Theme.of(context)
                          .colorScheme
                          .primaryContainer
                          .withValues(alpha: 0.3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppTheme.radiusControl,
                        ),
                      ),
                      onTap: isSelecting
                          ? () => _toggleSelected(id)
                          : () => TrialHistoryDetailSheet.show(
                              context,
                              foodId: item.entry.foodId,
                              foodName: foodName,
                              trialId: item.entry.id,
                            ),
                      onLongPress: () => _toggleSelected(id),
                    ),
                  );

                  const rowPadding = EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  );

                  Future<bool> confirmAndDelete() async {
                    if (_deletingEntryIds.contains(id)) return false;
                    final confirmed = await confirmDeleteTrial(
                      context,
                      foodName,
                    );
                    if (!confirmed || !mounted) return false;
                    setState(() => _deletingEntryIds.add(id));
                    try {
                      await ref
                          .read(trialWorkflowProvider.notifier)
                          .deleteHistoryEntry(item.entry);
                      if (!mounted) return false;
                      try {
                        final _ = await ref.refresh(
                          allHistoryWithFoodProvider.future,
                        );
                      } catch (_) {}
                      return true;
                    } catch (e) {
                      if (mounted && context.mounted) {
                        AppSnackBar.error(
                          context,
                          'Couldn\'t delete this trial. Please try again.',
                          error: e,
                        );
                      }
                      return false;
                    } finally {
                      if (mounted) {
                        setState(() => _deletingEntryIds.remove(id));
                      }
                    }
                  }

                  // Same subtree whether or not selecting (see
                  // FoodVaultScreen's itemBuilder).
                  return EntranceFade(
                    key: ValueKey('history-entrance-$id'),
                    play:
                        index < 8 && _enteredEntryIds.markAndCheckFirstTime(id),
                    delay: index < 8
                        ? AppMotion.staggerFor(index)
                        : Duration.zero,
                    child: Padding(
                      padding: rowPadding,
                      child: Semantics(
                        onDismiss: isSelecting
                            ? null
                            : () => confirmAndDelete(),
                        // Labeled actions for screen reader users; swipe and
                        // long-press have no other discoverable equivalent.
                        customSemanticsActions: isSelecting
                            ? null
                            : {
                                const CustomSemanticsAction(
                                  label: 'Select',
                                ): () =>
                                    _toggleSelected(id),
                                const CustomSemanticsAction(
                                  label: 'Delete trial',
                                ): () =>
                                    confirmAndDelete(),
                              },
                        child: Dismissible(
                          key: ValueKey(id),
                          direction: isSelecting
                              ? DismissDirection.none
                              : DismissDirection.endToStart,
                          background: const SwipeToDeleteBackground(),
                          confirmDismiss: isSelecting
                              ? null
                              : (_) => confirmAndDelete(),
                          child: row,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _confirmBulkDelete(
    BuildContext context,
    WidgetRef ref,
    List<TrialHistoryEntry> entries,
  ) async {
    final count = entries.length;
    final confirmed = await confirmDestructiveAction(
      context,
      title: 'Delete $count trial${count == 1 ? '' : 's'}?',
      message:
          'Removes the selected trial${count == 1 ? '' : 's'} and '
          'check-ins. This can\'t be undone.',
    );

    if (confirmed != true) return;
    if (!mounted) return;

    setState(() => _isBulkDeleting = true);

    try {
      await ref
          .read(trialWorkflowProvider.notifier)
          .deleteHistoryEntries(entries);
    } catch (e) {
      if (mounted && context.mounted) {
        AppSnackBar.error(
          context,
          'Couldn\'t delete the selected trials. Please try again.',
          error: e,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isBulkDeleting = false;
          _selectedIds.clear();
        });
      }
    }
  }

  String _formatCompleted(DateTime endedAt) {
    final now = DateTime.now();
    final local = endedAt.toLocal();
    // UTC midnight deltas avoid 23h/25h DST truncation errors.
    final endedDay = DateTime.utc(local.year, local.month, local.day);
    final today = DateTime.utc(now.year, now.month, now.day);
    final dayDiff = today.difference(endedDay).inDays;

    if (dayDiff == 0) return 'Today at ${_formatTime(local)}';
    if (dayDiff == 1) return 'Yesterday at ${_formatTime(local)}';
    if (dayDiff > 1 && dayDiff < 7) return '$dayDiff days ago';
    return DisplayFormat.date(local);
  }

  String _formatTime(DateTime d) {
    final hour12 = d.hour % 12 == 0 ? 12 : d.hour % 12;
    final minute = d.minute.toString().padLeft(2, '0');
    final period = d.hour >= 12 ? 'PM' : 'AM';
    return '$hour12:$minute $period';
  }
}

class _CheckInCountBadge extends StatelessWidget {
  final int count;

  const _CheckInCountBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: '$count check-in${count == 1 ? '' : 's'}',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.fact_check_outlined,
              size: 12,
              color: colorScheme.primary,
            ),
            const SizedBox(width: 4),
            Text(
              '$count',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
