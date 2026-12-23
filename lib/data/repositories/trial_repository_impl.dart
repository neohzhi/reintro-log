import '../../domain/entities/active_trial.dart';
import '../../domain/entities/trial_history.dart';
import '../../domain/entities/trial_stage.dart';
import '../../domain/repositories/trial_repository.dart';
import '../drift/daos/active_trial_dao.dart';
import '../drift/daos/trial_history_dao.dart';

class TrialRepositoryImpl implements TrialRepository {
  final ActiveTrialDao _activeTrialDao;
  final TrialHistoryDao _historyDao;

  TrialRepositoryImpl(this._activeTrialDao, this._historyDao);

  @override
  Future<ActiveTrial?> getActiveTrial() => _activeTrialDao.getActiveTrial();

  @override
  Future<void> saveActiveTrial(ActiveTrial trial) =>
      _activeTrialDao.saveActiveTrial(trial);

  @override
  Future<bool> markStageComplete(TrialStage expectedStage) =>
      _activeTrialDao.markStageComplete(expectedStage);

  @override
  Future<void> clearActiveTrial() => _activeTrialDao.clearActiveTrial();

  @override
  Future<List<TrialHistoryEntry>> getHistoryForFood(String foodId) =>
      _historyDao.getHistoryForFood(foodId);

  @override
  Future<void> appendHistory(TrialHistoryEntry entry) =>
      _historyDao.appendHistory(entry);

  @override
  Future<List<TrialHistoryEntry>> getAllHistory() =>
      _historyDao.getAllHistory();

  @override
  Future<void> updateHistoryEntry(TrialHistoryEntry entry) =>
      _historyDao.updateHistoryEntry(entry);

  @override
  Future<void> deleteHistoryEntry(String id) =>
      _historyDao.deleteHistoryEntry(id);
}
