// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trial_history_dao.dart';

// ignore_for_file: type=lint
mixin _$TrialHistoryDaoMixin on DatabaseAccessor<AppDatabase> {
  $TrialHistoryTableTable get trialHistoryTable =>
      attachedDatabase.trialHistoryTable;
  $CheckInsTable get checkIns => attachedDatabase.checkIns;
  $CheckInObservationTagsTable get checkInObservationTags =>
      attachedDatabase.checkInObservationTags;
  TrialHistoryDaoManager get managers => TrialHistoryDaoManager(this);
}

class TrialHistoryDaoManager {
  final _$TrialHistoryDaoMixin _db;
  TrialHistoryDaoManager(this._db);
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
