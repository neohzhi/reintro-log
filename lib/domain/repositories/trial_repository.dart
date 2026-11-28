import '../entities/active_trial.dart';
import '../entities/trial_history.dart';

abstract class TrialRepository {
  Future<ActiveTrial?> getActiveTrial();
  Future<void> saveActiveTrial(ActiveTrial trial);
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
