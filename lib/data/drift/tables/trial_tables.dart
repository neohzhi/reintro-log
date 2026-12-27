import 'package:drift/drift.dart';

import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/data/drift/converters.dart';

/// The single in-progress trial, if any. A singleton: [primaryKey] is always
/// [ActiveTrialTable.singletonId] (0). Mirrors `ActiveTrial` minus `checkIns`,
/// which live in [CheckIns].
@DataClassName('ActiveTrialRow')
class ActiveTrialTable extends Table {
  static const singletonId = 0;

  /// Always [singletonId]; a real column so the table behaves like any other
  /// Drift table.
  IntColumn get id =>
      integer().withDefault(const Constant(ActiveTrialTable.singletonId))();

  /// Deliberately not a foreign key into [Foods]: a trial stays readable if its
  /// food is deleted, and trials never block food deletion.
  TextColumn get foodId => text()();

  DateTimeColumn get trialStartedAt => dateTime()();

  /// Stored as the stage name, not its index, so reordering or extending
  /// [TrialStage] is safe.
  TextColumn get stage =>
      text().map(const EnumNameConverter(TrialStage.values))();

  DateTimeColumn get stageStartedAt => dateTime()();

  /// Whole milliseconds (Drift has no Duration column type).
  IntColumn get stageDurationMillis => integer()();

  BoolColumn get stageComplete => boolean()();
  BoolColumn get timerStarted => boolean()();
  DateTimeColumn get fiveDayWindowStartedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TrialHistoryRow')
class TrialHistoryTable extends Table {
  TextColumn get id => text()();

  /// Deliberately not a foreign key into [Foods] (see
  /// [ActiveTrialTable.foodId]): deleting a food leaves its history behind,
  /// shown as "Deleted Food". A foreign key would either block deletion or
  /// force a nullable column.
  TextColumn get foodId => text()();

  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime()();

  TextColumn get outcome =>
      text().map(const EnumNameConverter(FoodStatus.values))();

  @override
  Set<Column> get primaryKey => {id};
}

/// One check-in. [trialHistoryId] says who owns it: NULL for the single active
/// trial, otherwise a [TrialHistoryTable.id].
///
/// Ending a trial reassigns the active rows to the new history id (see
/// [TrialHistoryDao.appendHistory]), never copying; cancelling deletes the NULL
/// rows. `onDelete: KeyAction.cascade` removes a history entry's check-ins with
/// it.
@DataClassName('CheckInRow')
class CheckIns extends Table {
  TextColumn get id => text()();

  TextColumn get trialHistoryId => text().nullable().references(
    TrialHistoryTable,
    #id,
    onDelete: KeyAction.cascade,
  )();

  DateTimeColumn get timestamp => dateTime()();

  TextColumn get mood =>
      text().map(const EnumNameConverter(CheckInMood.values))();

  TextColumn get note => text().nullable()();

  /// Nullable not because it's expected to be missing, but so
  /// [NullableEnumNameConverter] can read back `null` instead of throwing if a
  /// stored name stops matching a [TrialStage] value.
  TextColumn get stage => text().nullable().map(
    const NullableEnumNameConverter(TrialStage.values),
  )();

  BoolColumn get endedTrial => boolean().withDefault(const Constant(false))();

  /// Optional 1–5 rating; never set for "Felt Good".
  IntColumn get intensity => integer().nullable()();

  /// Optional time bucket; uses [NullableEnumNameConverter] for the same reason
  /// as [stage].
  TextColumn get timeAfterEating => text().nullable().map(
    const NullableEnumNameConverter(TimeAfterEating.values),
  )();

  @override
  Set<Column> get primaryKey => {id};
}

/// One observation tag on one check-in, in a junction table rather than a
/// serialized column. Tags are only read per check-in, so this is about
/// normalization, not query needs.
class CheckInObservationTags extends Table {
  TextColumn get checkInId =>
      text().references(CheckIns, #id, onDelete: KeyAction.cascade)();
  TextColumn get tag => text()();

  @override
  Set<Column> get primaryKey => {checkInId, tag};
}
