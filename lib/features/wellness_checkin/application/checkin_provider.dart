import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/core/utils/id_generator.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/history/application/history_provider.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';

/// Submits, edits and deletes check-ins. A check-in lives either in the open
/// active trial or in a closed trial in history, so each mutation checks both.
class CheckInNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> submitCheckIn({
    required CheckInMood mood,
    required List<String> observationTags,
    String? note,
    int? intensity,
    TimeAfterEating? timeAfterEating,
    bool endTrial = false,
  }) async {
    final trial = await ref.read(activeTrialProvider.future);
    if (trial == null) {
      throw StateError('No active trial is running.');
    }

    final checkIn = WellnessCheckIn(
      id: generateId(),
      timestamp: DateTime.now(),
      mood: mood,
      observationTags: observationTags,
      note: WellnessCheckIn.normalizeNote(note),
      intensity: intensity,
      timeAfterEating: timeAfterEating,
      stage: trial.stage,
      endedTrial: endTrial,
    );

    if (endTrial) {
      await ref
          .read(trialWorkflowProvider.notifier)
          .endTrial(FoodStatus.needsReview, finalCheckIn: checkIn);
      return;
    }

    await ref
        .read(activeTrialProvider.notifier)
        .save(trial.copyWith(checkIns: [...trial.checkIns, checkIn]));
  }

  Future<void> updateCheckIn({
    required String foodId,
    required String checkInId,
    required List<String> observationTags,
    String? note,
    int? intensity,
    TimeAfterEating? timeAfterEating,
  }) {
    return _mutateCheckIn(
      foodId: foodId,
      checkInId: checkInId,
      apply: (checkIns) => [
        for (final c in checkIns)
          if (c.id == checkInId)
            WellnessCheckIn(
              id: c.id,
              timestamp: c.timestamp,
              mood: c.mood,
              observationTags: observationTags,
              note: WellnessCheckIn.normalizeNote(note),
              intensity: intensity,
              timeAfterEating: timeAfterEating,
              stage: c.stage,
              endedTrial: c.endedTrial,
            )
          else
            c,
      ],
    );
  }

  Future<void> deleteCheckIn({
    required String foodId,
    required String checkInId,
  }) {
    return _mutateCheckIn(
      foodId: foodId,
      checkInId: checkInId,
      apply: (checkIns) => checkIns.where((c) => c.id != checkInId).toList(),
    );
  }

  /// Shared by [updateCheckIn] and [deleteCheckIn]: finds [checkInId] in the
  /// active trial or in history and passes that trial's check-ins to [apply],
  /// which returns the full replacement list.
  Future<void> _mutateCheckIn({
    required String foodId,
    required String checkInId,
    required List<WellnessCheckIn> Function(List<WellnessCheckIn> checkIns)
    apply,
  }) async {
    ActiveTrial? activeTrial;
    try {
      activeTrial = await ref.read(activeTrialProvider.future);
    } catch (_) {
      // Fall through to history so an active-trial load error does not block
      // editing or deleting a past-trial check-in.
    }
    if (activeTrial != null &&
        activeTrial.foodId == foodId &&
        activeTrial.checkIns.any((c) => c.id == checkInId)) {
      await ref
          .read(activeTrialProvider.notifier)
          .save(activeTrial.copyWith(checkIns: apply(activeTrial.checkIns)));
      return;
    }

    // Not in the active trial, so it must belong to a closed one.
    final trialRepository = ref.read(trialRepositoryProvider);
    final pastEntries = await trialRepository.getHistoryForFood(foodId);
    for (final entry in pastEntries) {
      if (entry.checkIns.any((c) => c.id == checkInId)) {
        await trialRepository.updateHistoryEntry(
          TrialHistoryEntry(
            id: entry.id,
            foodId: entry.foodId,
            startedAt: entry.startedAt,
            endedAt: entry.endedAt,
            outcome: entry.outcome,
            checkIns: apply(entry.checkIns),
          ),
        );
        if (ref.mounted) {
          ref.invalidate(foodHistoryProvider(foodId));
          ref.invalidate(allHistoryProvider);
          ref.invalidate(allHistoryWithFoodProvider);
        }
        return;
      }
    }
    throw StateError('Check-in $checkInId not found.');
  }
}

final checkInProvider = NotifierProvider<CheckInNotifier, AsyncValue<void>>(
  CheckInNotifier.new,
);
