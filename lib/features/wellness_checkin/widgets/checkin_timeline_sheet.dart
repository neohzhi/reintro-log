import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/core/widgets/swipe_to_delete_background.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/wellness_checkin/application/checkin_provider.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/confirm_delete_checkin.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/edit_checkin_dialog.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/mood_presentation.dart';
import 'package:reintro_log/l10n/app_localizations.dart';

class CheckInTimelineSheet extends ConsumerWidget {
  final String foodId;
  final String foodName;

  const CheckInTimelineSheet({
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
          CheckInTimelineSheet(foodId: foodId, foodName: foodName),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(foodHistoryProvider(foodId));
    final activeTrial = ref.watch(activeTrialProvider).value;
    final hasLiveTrialForFood =
        activeTrial != null && activeTrial.foodId == foodId;

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        final bottomInset = MediaQuery.paddingOf(context).bottom;
        final l10n = context.l10n;
        final locale = Localizations.localeOf(context);
        return Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 8),
              child: Row(
                children: [
                  Expanded(
                    child: SemanticHeading(
                      child: Text(
                        l10n.timelineSheetTitle(foodName),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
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
                    message: l10n.timelineLoadError,
                    onRetry: () => ref.invalidate(foodHistoryProvider(foodId)),
                  ),
                ),
                data: (pastEntries) {
                  final sortedPastEntries = [...pastEntries]
                    ..sort((a, b) => b.startedAt.compareTo(a.startedAt));
                  final isEmpty =
                      !hasLiveTrialForFood && sortedPastEntries.isEmpty;

                  if (isEmpty) {
                    return SingleChildScrollView(
                      controller: scrollController,
                      padding: EdgeInsetsDirectional.only(bottom: bottomInset),
                      child: EmptyStateView(
                        icon: Icons.favorite_border,
                        title: l10n.timelineEmptyTitle,
                        body: l10n.timelineEmptyBody,
                      ),
                    );
                  }
                  final items = <_TimelineItem>[];
                  if (hasLiveTrialForFood) {
                    items.add(
                      _CurrentTrialHeaderItem(
                        l10n.timelineCurrentTrialTitle(
                          DisplayFormat.date(
                            activeTrial.trialStartedAt,
                            locale,
                          ),
                        ),
                      ),
                    );
                    final stageGroups = groupCheckInsByStage(
                      activeTrial.checkIns,
                      l10n,
                    );
                    if (stageGroups.isEmpty) {
                      items.add(const _CurrentTrialEmptyItem());
                    } else {
                      for (final (label, groupCheckIns) in stageGroups) {
                        items.add(_StageHeaderItem(label));
                        final sorted = [...groupCheckIns]
                          ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
                        for (final checkIn in sorted) {
                          items.add(_CheckInItem(checkIn));
                        }
                      }
                    }
                  }
                  for (final entry in sortedPastEntries) {
                    items.add(_PastTrialItem(entry));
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
                    itemBuilder: (context, index) => switch (items[index]) {
                      _CurrentTrialHeaderItem(:final title) => Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          4,
                          0,
                          4,
                          8,
                        ),
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                      _CurrentTrialEmptyItem() => Padding(
                        padding: const EdgeInsetsDirectional.only(bottom: 16),
                        child: InlineEmptyState(
                          icon: Icons.favorite_border,
                          label: l10n.timelineCurrentTrialEmpty,
                        ),
                      ),
                      _StageHeaderItem(:final label) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: SemanticHeading(
                          child: Text(
                            label,
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                          ),
                        ),
                      ),
                      _CheckInItem(:final checkIn) => CheckInCard(
                        foodId: foodId,
                        checkIn: checkIn,
                      ),
                      _PastTrialItem(:final entry) => _PastTrialSection(
                        foodId: foodId,
                        entry: entry,
                      ),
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

List<(String, List<WellnessCheckIn>)> groupCheckInsByStage(
  List<WellnessCheckIn> checkIns,
  AppLocalizations l10n,
) {
  final byStage = <TrialStage, List<WellnessCheckIn>>{};
  final untagged = <WellnessCheckIn>[];
  for (final c in checkIns) {
    if (c.stage == null) {
      untagged.add(c);
    } else {
      byStage.putIfAbsent(c.stage!, () => []).add(c);
    }
  }

  final groups = <(String, List<WellnessCheckIn>)>[
    for (final stage in TrialStage.values)
      if (byStage[stage] != null)
        (
          l10n.stageGroupHeader(
            stage.ordinal,
            localizedStageShortLabel(stage, l10n),
          ),
          byStage[stage]!,
        ),
  ];
  if (untagged.isNotEmpty) {
    groups.add((l10n.stageOtherCheckIns, untagged));
  }
  return groups;
}

sealed class _TimelineItem {
  const _TimelineItem();
}

class _CurrentTrialHeaderItem extends _TimelineItem {
  final String title;
  const _CurrentTrialHeaderItem(this.title);
}

class _CurrentTrialEmptyItem extends _TimelineItem {
  const _CurrentTrialEmptyItem();
}

class _StageHeaderItem extends _TimelineItem {
  final String label;
  const _StageHeaderItem(this.label);
}

class _CheckInItem extends _TimelineItem {
  final WellnessCheckIn checkIn;
  const _CheckInItem(this.checkIn);
}

class _PastTrialItem extends _TimelineItem {
  final TrialHistoryEntry entry;
  const _PastTrialItem(this.entry);
}

/// A closed trial's check-ins in a collapsed accordion, keeping the current
/// trial the focus.
class _PastTrialSection extends StatelessWidget {
  final String foodId;
  final TrialHistoryEntry entry;

  const _PastTrialSection({required this.foodId, required this.entry});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final stageGroups = groupCheckInsByStage(entry.checkIns, l10n);
    final textTheme = Theme.of(context).textTheme;

    return GlassCard(
      margin: const EdgeInsetsDirectional.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        // Drop ExpansionTile's default divider; it clashes with the Card edge.
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Text(
            l10n.timelinePreviousTrialTitle(
              DisplayFormat.date(entry.startedAt, locale),
              DisplayFormat.date(entry.endedAt, locale),
            ),
            style: textTheme.titleSmall,
          ),
          subtitle: Text(
            DisplayFormat.outcomeLabel(entry.outcome, l10n),
            style: textTheme.bodySmall,
          ),
          childrenPadding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 12),
          children: [
            if (stageGroups.isEmpty)
              InlineEmptyState(
                icon: Icons.favorite_border,
                label: l10n.timelinePreviousTrialEmpty,
              )
            else
              for (final (label, groupCheckIns) in stageGroups)
                StageGroup(
                  foodId: foodId,
                  label: label,
                  checkIns: groupCheckIns,
                ),
          ],
        ),
      ),
    );
  }
}

class StageGroup extends StatelessWidget {
  final String foodId;
  final String label;
  final List<WellnessCheckIn> checkIns;

  const StageGroup({
    super.key,
    required this.foodId,
    required this.label,
    required this.checkIns,
  });

  @override
  Widget build(BuildContext context) {
    final sorted = [...checkIns]
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: SemanticHeading(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          for (final checkIn in sorted)
            CheckInCard(foodId: foodId, checkIn: checkIn),
        ],
      ),
    );
  }
}

class CheckInCard extends ConsumerStatefulWidget {
  final String foodId;
  final WellnessCheckIn checkIn;

  const CheckInCard({super.key, required this.foodId, required this.checkIn});

  @override
  ConsumerState<CheckInCard> createState() => _CheckInCardState();
}

class _CheckInCardState extends ConsumerState<CheckInCard> {
  bool _deleting = false;

  @override
  Widget build(BuildContext context) {
    final foodId = widget.foodId;
    final checkIn = widget.checkIn;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final brightness = Theme.of(context).brightness;
    final highContrast = MediaQuery.highContrastOf(context);
    final icon = checkIn.mood.icon;
    final color = AppTheme.moodTextColor(
      brightness,
      colorScheme,
      checkIn.mood,
      highContrast: highContrast,
    );
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final label = DisplayFormat.moodLabel(
      checkIn.mood,
      l10n,
      endedTrial: checkIn.endedTrial,
    );

    Future<bool> confirmAndDelete() async {
      if (_deleting) return false;
      final confirmed = await confirmDeleteCheckIn(context);
      if (!confirmed || !mounted) return false;
      setState(() => _deleting = true);
      try {
        await ref
            .read(checkInProvider.notifier)
            .deleteCheckIn(foodId: foodId, checkInId: checkIn.id);
        if (!mounted) return false;
        final activeTrial = ref.read(activeTrialProvider).value;
        final isLiveCheckIn =
            activeTrial != null &&
            activeTrial.foodId == foodId &&
            activeTrial.checkIns.any((c) => c.id == checkIn.id);
        if (!isLiveCheckIn) {
          // Await reload so the dismissed ValueKey leaves the tree before
          // Dismissible completes its resize animation.
          try {
            final _ = await ref.refresh(foodHistoryProvider(foodId).future);
          } catch (_) {}
        }
        return true;
      } catch (e) {
        if (mounted && context.mounted) {
          AppSnackBar.error(context, context.l10n.checkInDeleteError, error: e);
        }
        return false;
      } finally {
        if (mounted) setState(() => _deleting = false);
      }
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: Semantics(
        onDismiss: () => confirmAndDelete(),
        customSemanticsActions: {
          CustomSemanticsAction(label: l10n.checkInEditAction): () =>
              showDialog<void>(
                context: context,
                builder: (context) =>
                    EditCheckInDialog(foodId: foodId, checkIn: checkIn),
              ),
          CustomSemanticsAction(label: l10n.checkInDeleteAction): () =>
              confirmAndDelete(),
        },
        child: Dismissible(
          key: ValueKey(checkIn.id),
          direction: DismissDirection.endToStart,
          confirmDismiss: (_) => confirmAndDelete(),
          background: const SwipeToDeleteBackground(margin: EdgeInsets.zero),
          child: Material(
            color: colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppTheme.radiusControl),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => showDialog<void>(
                context: context,
                builder: (context) =>
                    EditCheckInDialog(foodId: foodId, checkIn: checkIn),
              ),
              borderRadius: BorderRadius.circular(AppTheme.radiusControl),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(icon, color: color, size: 22),
                        const SizedBox(width: 8),
                        // Label and timestamp share a Wrap: side by side when
                        // they fit, the date drops to its own line otherwise (a
                        // Row overflowed at large text sizes).
                        Expanded(
                          child: Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8,
                            runSpacing: 2,
                            children: [
                              Text(label, style: textTheme.titleSmall),
                              Text(
                                DisplayFormat.dateTime(
                                  checkIn.timestamp,
                                  locale,
                                ),
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.edit_outlined,
                          size: 16,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ],
                    ),
                    if (checkIn.observationTags.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: checkIn.observationTags
                            .map(
                              (t) => Chip(
                                label: Text(localizedObservationTag(t, l10n)),
                                visualDensity: VisualDensity.compact,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ),
                            )
                            .toList(),
                      ),
                    ],
                    if (checkIn.intensity != null ||
                        checkIn.timeAfterEating != null) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (checkIn.intensity != null)
                            _MetaBadge(
                              icon: Icons.speed_outlined,
                              label: l10n.checkInIntensityBadge(
                                checkIn.intensity!,
                              ),
                              color: color,
                            ),
                          if (checkIn.timeAfterEating != null)
                            _MetaBadge(
                              icon: Icons.schedule_outlined,
                              label: localizedTimeAfterEatingDisplay(
                                checkIn.timeAfterEating!,
                                l10n,
                              ),
                              color: colorScheme.onSurfaceVariant,
                            ),
                        ],
                      ),
                    ],
                    if (checkIn.note != null && checkIn.note!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(checkIn.note!, style: textTheme.bodyMedium),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small icon + label pill for optional intensity/timing metadata, lighter than
/// a tag chip so it doesn't compete with observations.
class _MetaBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _MetaBadge({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: color, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
