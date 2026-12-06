// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_trial_dao.dart';

// ignore_for_file: type=lint
mixin _$ActiveTrialDaoMixin on DatabaseAccessor<AppDatabase> {
  $ActiveTrialTableTable get activeTrialTable =>
      attachedDatabase.activeTrialTable;
  $TrialHistoryTableTable get trialHistoryTable =>
      attachedDatabase.trialHistoryTable;
  $CheckInsTable get checkIns => attachedDatabase.checkIns;
  $CheckInObservationTagsTable get checkInObservationTags =>
      attachedDatabase.checkInObservationTags;
  ActiveTrialDaoManager get managers => ActiveTrialDaoManager(this);
}

class ActiveTrialDaoManager {
  final _$ActiveTrialDaoMixin _db;
  ActiveTrialDaoManager(this._db);
  $$ActiveTrialTableTableTableManager get activeTrialTable =>
      $$ActiveTrialTableTableTableManager(
        _db.attachedDatabase,
        _db.activeTrialTable,
      );
  $$TrialHistoryTableTableTableManager get trialHistoryTable =>
      $$TrialHistoryTableTableTableManager(
        _db.attachedDatabase,
        _db.trialHistoryTable,
      );
  $$CheckInsTableTableManager get checkIns =>
      $$CheckInsTableTableManager(_db.attachedDatabase, _db.checkIns);
  $$CheckInObservationTagsTableTableManager get checkInObservationTags =>
      $$CheckInObservationTagsTableTableManager(
        _db.attachedDatabase,
        _db.checkInObservationTags,
      );
}
