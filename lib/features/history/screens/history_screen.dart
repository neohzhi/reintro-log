import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/animation/motion.dart';
import '../../../core/constants/ui_copy.dart';
import '../../../core/utils/clears_selection_on_tab_change.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/confirm_delete_trial.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/status_pill.dart';
import '../../../core/widgets/swipe_to_delete_background.dart';
import '../../../domain/entities/trial_history.dart';
import '../../trial_workflow/application/trial_workflow_provider.dart';
import '../../wellness_checkin/widgets/trial_history_detail_sheet.dart';
import '../application/history_provider.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen>
    with ClearsSelectionOnTabChange<HistoryScreen> {
  final Set<String> _selectedIds = {};

  final _enteredEntryIds = EnteredIdTracker();

  bool _isBulkDeleting = false;
  bool get _isSelecting => _selectedIds.isNotEmpty;

  @override
  bool get hasActiveSelection => _isSelecting;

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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final allSelected =
        items.isNotEmpty && validSelectedIds.length == items.length;

    return PopScope(
      canPop: !_isSelecting,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _isSelecting) {
          _clearSelection();
        }
      },
      child: Scaffold(
        appBar: _isSelecting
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
              onRetry: () => ref.invalidate(allHistoryWithFoodProvider),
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
                key: ValueKey(isDark),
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
                      dense: true,
                      visualDensity: VisualDensity.compact,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      leading: _isSelecting
                          ? Checkbox(
                              key: ValueKey('checkbox-$id'),
                              value: selected,
                              onChanged: (_) => _toggleSelected(id),
                            )
                          : null,
                      title: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              foodName,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: glassCardTextColor(context),
                                  ),
                            ),
                          ),
                          if (item.food == null) ...[
                            const SizedBox(width: 6),
                            Tooltip(
                              message: 'This food was deleted, but its history is kept.',
                              triggerMode: TooltipTriggerMode.tap,
                              showDuration: const Duration(seconds: 6),
                              child: Icon(
                                Icons.info_outline,
                                size: 16,
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ],
                          const SizedBox(width: 8),
                          _CheckInCountBadge(count: item.entry.checkIns.length),
                        ],
                      ),
                      subtitle: Text(
                        _formatCompleted(item.entry.endedAt),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          StatusPill(status: item.entry.outcome),
                          if (!_isSelecting) ...[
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
                      onTap: _isSelecting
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
                    final confirmed = await confirmDeleteTrial(
                      context,
                      foodName,
                    );
                    if (!confirmed) return false;
                    if (!mounted) return false;
                    await ref
                        .read(trialWorkflowProvider.notifier)
                        .deleteHistoryEntry(item.entry);
                    return true;
                  }

                  // Same subtree whether or not selecting (see
                  // FoodVaultScreen's itemBuilder).
                  return EntranceFade(
                    key: ValueKey('history-entrance-$id'),
                    play: _enteredEntryIds.markAndCheckFirstTime(id),
                    delay: AppMotion.staggerFor(index),
                    child: Padding(
                      padding: rowPadding,
                      child: Semantics(
                        onDismiss: _isSelecting
                            ? null
                            : () => confirmAndDelete(),
                        // Labeled actions for screen reader users; swipe and
                        // long-press have no other discoverable equivalent.
                        customSemanticsActions: _isSelecting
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
                          direction: _isSelecting
                              ? DismissDirection.none
                              : DismissDirection.endToStart,
                          background: const SwipeToDeleteBackground(),
                          confirmDismiss: _isSelecting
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
    final endedDay = DateTime(endedAt.year, endedAt.month, endedAt.day);
    final today = DateTime(now.year, now.month, now.day);
    final dayDiff = today.difference(endedDay).inDays;

    if (dayDiff == 0) return 'Today at ${_formatTime(endedAt)}';
    if (dayDiff == 1) return 'Yesterday at ${_formatTime(endedAt)}';
    if (dayDiff < 7) return '$dayDiff days ago';
    return '${endedAt.month}/${endedAt.day}/${endedAt.year}';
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
