import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';

abstract class TrialRepository {
  Future<ActiveTrial?> getActiveTrial();
  Future<void> saveActiveTrial(ActiveTrial trial);

  /// Atomically sets `stageComplete = true` on the active trial only if it is
  /// still on [expectedStage], started, and not already complete — without
  /// rewriting live check-ins. Returns whether a row was updated.
  Future<bool> markStageComplete(TrialStage expectedStage);

  Future<void> clearActiveTrial();

  Future<List<TrialHistoryEntry>> getHistoryForFood(String foodId);
  Future<void> appendHistory(TrialHistoryEntry entry);

  /// Every closed trial across all foods, so a full export doesn't query per
  /// food.
  Future<List<TrialHistoryEntry>> getAllHistory();

  /// Upserts a history entry by id: overwrites if present, creates otherwise.
  /// Used for check-in edits/deletes on closed trials and for backup imports.
  Future<void> updateHistoryEntry(TrialHistoryEntry entry);

  /// Permanently removes one closed trial. Unlike deleting a food, which keeps
  /// its history.
  Future<void> deleteHistoryEntry(String id);
}
