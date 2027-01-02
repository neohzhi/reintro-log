import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/l10n/locale_controller.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/providers/service_providers.dart';
import 'package:reintro_log/core/utils/id_generator.dart';
import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/history/application/history_provider.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';

/// Owns every rule for moving a trial forward, so screens call a method instead
/// of assembling `ActiveTrial.copyWith`. It:
/// - enforces one running trial at a time
/// - reads Developer Mode to choose real vs. 5-second stages
/// - keeps a food's status in sync with how its trial ends
/// - writes the closed trial into history
/// - schedules and cancels the trial's local notifications
class TrialWorkflowNotifier extends Notifier<AsyncValue<void>> {
  bool _busy = false;

  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<T?> _runExclusive<T>(Future<T> Function() action) async {
    if (_busy) return null;
    _busy = true;
    try {
      return await action();
    } finally {
      _busy = false;
    }
  }

  Future<void> startTrial(String foodId) async {
    if (_busy) return;
    _busy = true;
    try {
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
      // maybePrimeNotificationPermission): the priming sheet needs a
      // BuildContext, which this notifier doesn't have.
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
    } finally {
      _busy = false;
    }
  }

  /// Starts the current stage's timer ("Start 15 Minute Timer" etc.). The only
  /// place stageStartedAt gets a meaningful timestamp, since every real stage
  /// requires a manual start.
  Future<void> startCurrentStageTimer() => _runExclusive(() async {
    final trial = ref.read(activeTrialProvider).value;
    if (trial == null ||
        trial.timerStarted ||
        trial.stageComplete ||
        trial.stage == TrialStage.complete) {
      return;
    }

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
    final l10n = lookupSafeAppLocalizations(
      ref.read(localeControllerProvider).resolvedLocale,
    );
    await notificationService.scheduleStageComplete(
      completesAt: startedAt.add(duration),
      stagePrompt: localizedStagePrompt(trial.stage, l10n),
    );

    if (enteringFiveDayWindow) {
      await notificationService.startDailyReminder(anchorTime: startedAt);
    }
  });

  Future<ActiveTrial?> advanceStage() => _runExclusive<ActiveTrial?>(() async {
    final trial = ref.read(activeTrialProvider).value;
    if (trial == null) return null;
    if (!trial.stageComplete && trial.stageDuration > Duration.zero) {
      return null;
    }

    final next = trial.stage.next;
    if (next == null) return null;

    final previous = trial;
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
    return previous;
  });

  /// Restores [snapshot]'s stage and timer state after an accidental advance,
  /// preserving any check-ins recorded since the snapshot was taken.
  Future<bool> restoreStage(ActiveTrial snapshot) async {
    final restored = await _runExclusive<bool>(() async {
      final current = await ref.read(activeTrialProvider.future);
      if (current == null || current.foodId != snapshot.foodId) return false;

      await ref
          .read(activeTrialProvider.notifier)
          .save(snapshot.copyWith(checkIns: current.checkIns));
      await _cancelAllTrialNotifications();
      await rescheduleActiveTrialNotifications();
      return true;
    });
    return restored ?? false;
  }

  /// Closes the trial atomically in one transaction: sets the food's outcome
  /// status, appends a history entry (including [finalCheckIn] when ending from
  /// a check-in), and clears the active slot so Home returns to its empty
  /// state. Providers invalidate only after the transaction commits.
  Future<void> endTrial(FoodStatus outcome, {WellnessCheckIn? finalCheckIn}) =>
      _runExclusive(() async {
        final trial = await ref.read(activeTrialProvider.future);
        if (trial == null) {
          if (finalCheckIn != null) {
            throw StateError('No active trial is running.');
          }
          return;
        }

        final foodRepository = ref.read(foodRepositoryProvider);
        final trialRepository = ref.read(trialRepositoryProvider);
        final runInTransaction = ref.read(transactionRunnerProvider);
        final checkIns = finalCheckIn == null
            ? trial.checkIns
            : [...trial.checkIns, finalCheckIn];

        await runInTransaction(() async {
          final food = await foodRepository.getFood(trial.foodId);
          if (food != null) {
            await foodRepository.saveFood(food.copyWith(status: outcome));
          }
          await trialRepository.appendHistory(
            TrialHistoryEntry(
              id: generateId(),
              foodId: trial.foodId,
              startedAt: trial.trialStartedAt,
              endedAt: DateTime.now(),
              outcome: outcome,
              checkIns: checkIns,
            ),
          );
          await trialRepository.clearActiveTrial();
        });

        ref.read(activeTrialProvider.notifier).markCleared();
        if (ref.mounted) {
          ref.invalidate(allFoodsProvider);
          ref.invalidate(foodByIdProvider(trial.foodId));
          ref.invalidate(foodHistoryProvider(trial.foodId));
          ref.invalidate(allHistoryProvider);
          ref.invalidate(allHistoryWithFoodProvider);
        }
        await _cancelAllTrialNotifications();
      });

  /// Re-schedules local notifications for the currently active trial after OS
  /// notification permission is newly granted or the resolved app locale
  /// changes, preserving scheduled times.
  Future<void> rescheduleActiveTrialNotifications() async {
    final trial = await ref.read(activeTrialProvider.future);
    if (trial == null || trial.stage == TrialStage.complete) return;

    final notificationService = ref.read(notificationServiceProvider);
    if (!trial.timerStarted || trial.stageComplete) return;

    final completesAt = trial.stageStartedAt.add(trial.stageDuration);
    if (!completesAt.isAfter(DateTime.now())) return;

    final l10n = lookupSafeAppLocalizations(
      ref.read(localeControllerProvider).resolvedLocale,
    );
    await notificationService.scheduleStageComplete(
      completesAt: completesAt,
      stagePrompt: localizedStagePrompt(trial.stage, l10n),
    );
    if (trial.stage == TrialStage.fiveDayObservation) {
      await notificationService.startDailyReminder(
        anchorTime: trial.fiveDayWindowStartedAt ?? trial.stageStartedAt,
      );
    }
  }

  /// Discards the active trial: no history entry and no status change. For
  /// "started by mistake"; unlike [endTrial], the attempt never counted.
  Future<void> cancelTrial() => _runExclusive(() async {
    await ref.read(activeTrialProvider.notifier).clear();
    await _cancelAllTrialNotifications();
  });

  /// Permanently drops a closed trial (not just a check-in). If it was the
  /// food's latest, the food's status is recomputed from the remaining trials,
  /// or reset to untested.
  Future<void> deleteHistoryEntry(TrialHistoryEntry entry) async {
    final trialRepository = ref.read(trialRepositoryProvider);
    final runInTransaction = ref.read(transactionRunnerProvider);
    try {
      await runInTransaction(() async {
        await trialRepository.deleteHistoryEntry(entry.id);
        await _recomputeFoodStatus(entry.foodId);
      });
    } finally {
      if (ref.mounted) {
        ref.invalidate(allFoodsProvider);
        ref.invalidate(foodByIdProvider(entry.foodId));
        ref.invalidate(foodHistoryProvider(entry.foodId));
        ref.invalidate(allHistoryProvider);
        ref.invalidate(allHistoryWithFoodProvider);
      }
    }
  }

  /// Bulk [deleteHistoryEntry]: runs atomically in one transaction, recomputes
  /// each affected food once and invalidates providers once.
  Future<void> deleteHistoryEntries(List<TrialHistoryEntry> entries) async {
    if (entries.isEmpty) return;

    final trialRepository = ref.read(trialRepositoryProvider);
    final runInTransaction = ref.read(transactionRunnerProvider);
    final affectedFoodIds = <String>{};

    try {
      await runInTransaction(() async {
        for (final entry in entries) {
          await trialRepository.deleteHistoryEntry(entry.id);
          affectedFoodIds.add(entry.foodId);
        }
        for (final foodId in affectedFoodIds) {
          await _recomputeFoodStatus(foodId);
        }
      });
    } finally {
      if (ref.mounted) {
        ref.invalidate(allFoodsProvider);
        for (final foodId in affectedFoodIds) {
          ref.invalidate(foodByIdProvider(foodId));
          ref.invalidate(foodHistoryProvider(foodId));
        }
        ref.invalidate(allHistoryProvider);
        ref.invalidate(allHistoryWithFoodProvider);
      }
    }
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
