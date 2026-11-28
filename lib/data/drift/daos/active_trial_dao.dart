import 'package:drift/drift.dart';

import '../../../domain/entities/active_trial.dart';
import '../../../domain/entities/wellness_checkin.dart';
import '../app_database.dart';
import '../tables/trial_tables.dart';
import 'check_in_mapping.dart';

part 'active_trial_dao.g.dart';

/// Reads and writes the single active trial and its live check-ins; backs the
/// active half of `TrialRepositoryImpl`.
///
/// [saveActiveTrial] receives the complete check-in list each time, so it
/// reconciles it with existing rows (insert new, update changed, delete
/// missing) instead of appending.
@DriftAccessor(tables: [ActiveTrialTable, CheckIns, CheckInObservationTags])
class ActiveTrialDao extends DatabaseAccessor<AppDatabase>
    with _$ActiveTrialDaoMixin {
  ActiveTrialDao(super.db);

  Future<ActiveTrial?> getActiveTrial() async {
    final row = await (select(activeTrialTable)
          ..where((t) => t.id.equals(ActiveTrialTable.singletonId)))
        .getSingleOrNull();
    if (row == null) return null;

    final checkIns = await _liveCheckIns();
    return ActiveTrial(
      foodId: row.foodId,
      trialStartedAt: row.trialStartedAt,
      stage: row.stage,
      stageStartedAt: row.stageStartedAt,
      stageDuration: Duration(milliseconds: row.stageDurationMillis),
      stageComplete: row.stageComplete,
      timerStarted: row.timerStarted,
      fiveDayWindowStartedAt: row.fiveDayWindowStartedAt,
      checkIns: checkIns,
    );
  }

  Future<void> saveActiveTrial(ActiveTrial trial) => transaction(() async {
        await into(activeTrialTable).insertOnConflictUpdate(
          ActiveTrialTableCompanion.insert(
            id: const Value(ActiveTrialTable.singletonId),
            foodId: trial.foodId,
            trialStartedAt: trial.trialStartedAt,
            stage: trial.stage,
            stageStartedAt: trial.stageStartedAt,
            stageDurationMillis: trial.stageDuration.inMilliseconds,
            stageComplete: trial.stageComplete,
            timerStarted: trial.timerStarted,
            fiveDayWindowStartedAt: Value(trial.fiveDayWindowStartedAt),
          ),
        );
        await _reconcileLiveCheckIns(trial.checkIns);
      });

  /// Clears the active-trial slot and deletes still-unowned check-ins: a
  /// cancelled trial has no history entry to adopt them. After a normal end,
  /// [TrialHistoryDao.appendHistory] has already reassigned them, so this is a
  /// no-op.
  Future<void> clearActiveTrial() => transaction(() async {
        await (delete(activeTrialTable)
              ..where((t) => t.id.equals(ActiveTrialTable.singletonId)))
            .go();
        await (delete(checkIns)..where((t) => t.trialHistoryId.isNull())).go();
      });

  /// Not used by any provider yet (ActiveTrialNotifier updates its own state).
  /// Re-runs [getActiveTrial] on any table write, a deliberately simple choice
  /// since an active trial spans three tables; narrow with
  /// `tableUpdates(TableUpdateQuery.onTableName(...))` if needed.
  Stream<ActiveTrial?> watchActiveTrial() async* {
    yield await getActiveTrial();
    yield* attachedDatabase.tableUpdates().asyncMap((_) => getActiveTrial());
  }

  Future<List<WellnessCheckIn>> _liveCheckIns() async {
    final rows = await (select(checkIns)
          ..where((t) => t.trialHistoryId.isNull())
          ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]))
        .get();
    final tagsByCheckInId =
        await loadCheckInTags(attachedDatabase, rows.map((r) => r.id));
    return rows
        .map((r) => checkInRowToDomain(r, tagsByCheckInId[r.id] ?? const []))
        .toList();
  }

  Future<void> _reconcileLiveCheckIns(List<WellnessCheckIn> want) async {
    final existingIds = await (select(checkIns)
          ..where((t) => t.trialHistoryId.isNull()))
        .map((r) => r.id)
        .get();
    final wantIds = want.map((c) => c.id).toSet();

    final toDelete = existingIds.where((id) => !wantIds.contains(id));
    if (toDelete.isNotEmpty) {
      await (delete(checkIns)..where((t) => t.id.isIn(toDelete))).go();
    }

    for (final checkIn in want) {
      await into(checkIns).insertOnConflictUpdate(
        checkInToCompanion(checkIn, trialHistoryId: null),
      );
      await replaceCheckInTags(
        attachedDatabase,
        checkIn.id,
        checkIn.observationTags,
      );
    }
  }
}
