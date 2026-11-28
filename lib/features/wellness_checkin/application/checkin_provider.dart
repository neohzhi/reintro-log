import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/id_generator.dart';
import '../../../core/providers/repository_providers.dart';
import '../../../domain/entities/food.dart';
import '../../../domain/entities/trial_history.dart';
import '../../../domain/entities/wellness_checkin.dart';
import '../../food_vault/application/food_vault_provider.dart';
import '../../history/application/history_provider.dart';
import '../../home/application/active_trial_provider.dart';
import '../../trial_workflow/application/trial_workflow_provider.dart';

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
    final trial = ref.read(activeTrialProvider).value;
    if (trial == null) return;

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

    await ref.read(activeTrialProvider.notifier).save(
          trial.copyWith(checkIns: [...trial.checkIns, checkIn]),
        );

    if (endTrial) {
      await ref
          .read(trialWorkflowProvider.notifier)
          .endTrial(FoodStatus.needsReview);
    }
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
    final activeTrial = ref.read(activeTrialProvider).value;
    if (activeTrial != null &&
        activeTrial.foodId == foodId &&
        activeTrial.checkIns.any((c) => c.id == checkInId)) {
      await ref.read(activeTrialProvider.notifier).save(
            activeTrial.copyWith(checkIns: apply(activeTrial.checkIns)),
          );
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
        ref.invalidate(foodHistoryProvider(foodId));
        ref.invalidate(allHistoryWithFoodProvider);
        return;
      }
    }
  }
}

final checkInProvider = NotifierProvider<CheckInNotifier, AsyncValue<void>>(
  CheckInNotifier.new,
);
