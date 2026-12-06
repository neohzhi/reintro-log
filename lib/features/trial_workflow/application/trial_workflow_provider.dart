import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/repository_providers.dart';
import '../../../core/providers/service_providers.dart';
import '../../../core/utils/id_generator.dart';
import '../../../domain/entities/active_trial.dart';
import '../../../domain/entities/food.dart';
import '../../../domain/entities/trial_history.dart';
import '../../../domain/entities/trial_stage.dart';
import '../../food_vault/application/food_vault_provider.dart';
import '../../history/application/history_provider.dart';
import '../../home/application/active_trial_provider.dart';

/// Owns every rule for moving a trial forward, so screens call a method instead
/// of assembling `ActiveTrial.copyWith`. It:
/// - enforces one running trial at a time
/// - reads Developer Mode to choose real vs. 5-second stages
/// - keeps a food's status in sync with how its trial ends
/// - writes the closed trial into history
/// - schedules and cancels the trial's local notifications
class TrialWorkflowNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> startTrial(String foodId) async {
    // Await the load: `.value` is null while the provider is still loading,
    // which would skip this guard.
    final existing = await ref.read(activeTrialProvider.future);
    if (existing != null) {
      // The UI should prevent this; guard here too rather than trust callers.
      throw StateError(
        'A trial is already active for ${existing.foodId}. '
        'End it before starting a new one.',
      );
    }

    // The caller requests notification permission (see
    // _maybePrimeNotificationPermission in start_trial_screen.dart): the
    // priming sheet needs a BuildContext, which this notifier doesn't have.
    final settings = await ref.read(settingsRepositoryProvider).getSettings();
    const stage = TrialStage.halfTeaspoon;
    final now = DateTime.now();

    final trial = ActiveTrial(
      foodId: foodId,
      trialStartedAt: now,
      stage: stage,
      // Placeholder until timerStarted flips true, so the countdown never
      // appears to run before "Start Timer".
      stageStartedAt: now,
      stageDuration: settings.effectiveDuration(stage.defaultDuration),
      stageComplete: false,
      timerStarted: !stage.requiresManualStart,
    );

    await ref.read(activeTrialProvider.notifier).save(trial);
    // halfTeaspoon needs a manual start; [startCurrentStageTimer] schedules it.
  }

  /// Starts the current stage's timer ("Start 15 Minute Timer" etc.). The only
  /// place stageStartedAt gets a meaningful timestamp, since every real stage
  /// requires a manual start.
  Future<void> startCurrentStageTimer() async {
    final trial = ref.read(activeTrialProvider).value;
    if (trial == null) return;

    final settings = await ref.read(settingsRepositoryProvider).getSettings();
    final duration = settings.effectiveDuration(trial.stage.defaultDuration);
    final startedAt = DateTime.now();
    final enteringFiveDayWindow = trial.stage == TrialStage.fiveDayObservation;

    await ref
        .read(activeTrialProvider.notifier)
        .save(
          trial.copyWith(
            stageStartedAt: startedAt,
            stageDuration: duration,
            timerStarted: true,
            fiveDayWindowStartedAt: enteringFiveDayWindow
                ? startedAt
                : trial.fiveDayWindowStartedAt,
          ),
        );

    final notificationService = ref.read(notificationServiceProvider);
    await notificationService.scheduleStageComplete(
      completesAt: startedAt.add(duration),
      stagePrompt: trial.stage.prompt,
    );

    if (enteringFiveDayWindow) {
      await notificationService.startDailyReminder();
    }
  }

  Future<void> advanceStage() async {
    final trial = ref.read(activeTrialProvider).value;
    if (trial == null) return;

    final next = trial.stage.next;
    if (next == null) return;

    final settings = await ref.read(settingsRepositoryProvider).getSettings();
    final now = DateTime.now();
    final duration = settings.effectiveDuration(next.defaultDuration);

    await ref
        .read(activeTrialProvider.notifier)
        .save(
          trial.copyWith(
            stage: next,
            stageStartedAt: now,
            stageDuration: duration,
            stageComplete: false,
            // Every real stage, including fiveDayObservation, waits for a
            // "Start Timer" tap (see [startCurrentStageTimer]); only
            // [TrialStage.complete] has nothing to start.
            timerStarted: !next.requiresManualStart,
          ),
        );

    if (next == TrialStage.complete) {
      // The 5-day window ended: no more daily nudges, and [TrialStage.complete]
      // has no timer to notify about.
      final notificationService = ref.read(notificationServiceProvider);
      await notificationService.cancelDailyReminder();
      await notificationService.cancelStageComplete();
    }
  }

  /// Closes the trial: sets the food's outcome status, appends a history entry
  /// for the full span, and clears the active slot so Home returns to its empty
  /// state.
  Future<void> endTrial(FoodStatus outcome) async {
    final trial = ref.read(activeTrialProvider).value;
    if (trial == null) return;

    final foodRepository = ref.read(foodRepositoryProvider);
    final food = await foodRepository.getFood(trial.foodId);
    if (food != null) {
      await foodRepository.saveFood(food.copyWith(status: outcome));
    }
    // The food's status changed on disk; invalidate cached providers so Food
    // Vault and the detail screen update immediately.
    ref.invalidate(allFoodsProvider);
    ref.invalidate(foodByIdProvider(trial.foodId));

    await ref
        .read(trialRepositoryProvider)
        .appendHistory(
          TrialHistoryEntry(
            id: generateId(),
            foodId: trial.foodId,
            startedAt: trial.trialStartedAt,
            endedAt: DateTime.now(),
            outcome: outcome,
            checkIns: trial.checkIns,
          ),
        );
    // History gained an entry; invalidate so the Check-In History sheet doesn't
    // show the list from before this trial ended.
    ref.invalidate(foodHistoryProvider(trial.foodId));

    await ref.read(activeTrialProvider.notifier).clear();
    await _cancelAllTrialNotifications();
  }

  /// Discards the active trial: no history entry and no status change. For
  /// "started by mistake"; unlike [endTrial], the attempt never counted.
  Future<void> cancelTrial() async {
    await ref.read(activeTrialProvider.notifier).clear();
    await _cancelAllTrialNotifications();
  }

  /// Permanently drops a closed trial (not just a check-in). If it was the
  /// food's latest, the food's status is recomputed from the remaining trials,
  /// or reset to untested.
  Future<void> deleteHistoryEntry(TrialHistoryEntry entry) async {
    final trialRepository = ref.read(trialRepositoryProvider);
    await trialRepository.deleteHistoryEntry(entry.id);
    await _recomputeFoodStatus(entry.foodId);

    ref.invalidate(allFoodsProvider);
    ref.invalidate(foodByIdProvider(entry.foodId));
    ref.invalidate(foodHistoryProvider(entry.foodId));
    ref.invalidate(allHistoryWithFoodProvider);
  }

  /// Bulk [deleteHistoryEntry]: recomputes each affected food once and
  /// invalidates providers once, so deleting 10 trials is one refetch, not ten.
  Future<void> deleteHistoryEntries(List<TrialHistoryEntry> entries) async {
    if (entries.isEmpty) return;

    final trialRepository = ref.read(trialRepositoryProvider);

    final affectedFoodIds = <String>{};
    for (final entry in entries) {
      await trialRepository.deleteHistoryEntry(entry.id);
      affectedFoodIds.add(entry.foodId);
    }

    for (final foodId in affectedFoodIds) {
      await _recomputeFoodStatus(foodId);
    }

    ref.invalidate(allFoodsProvider);
    for (final foodId in affectedFoodIds) {
      ref.invalidate(foodByIdProvider(foodId));
      ref.invalidate(foodHistoryProvider(foodId));
    }
    ref.invalidate(allHistoryWithFoodProvider);
  }

  /// Recomputes a food's status from its remaining history after a deletion:
  /// the latest remaining outcome, or untested if none. Shared by both delete
  /// methods; no-op if the food was deleted.
  Future<void> _recomputeFoodStatus(String foodId) async {
    final foodRepository = ref.read(foodRepositoryProvider);
    final food = await foodRepository.getFood(foodId);
    if (food == null) return;

    final remaining = await ref
        .read(trialRepositoryProvider)
        .getHistoryForFood(foodId);
    final mostRecent = remaining.isEmpty
        ? null
        : remaining.reduce((a, b) => a.endedAt.isAfter(b.endedAt) ? a : b);
    await foodRepository.saveFood(
      food.copyWith(status: mostRecent?.outcome ?? FoodStatus.untested),
    );
  }

  Future<void> _cancelAllTrialNotifications() async {
    final notificationService = ref.read(notificationServiceProvider);
    await notificationService.cancelStageComplete();
    await notificationService.cancelDailyReminder();
  }
}

final trialWorkflowProvider =
    NotifierProvider<TrialWorkflowNotifier, AsyncValue<void>>(
      TrialWorkflowNotifier.new,
    );
