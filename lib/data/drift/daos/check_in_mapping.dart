import 'package:drift/drift.dart';

import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/data/drift/app_database.dart';

WellnessCheckIn checkInRowToDomain(CheckInRow row, List<String> tags) =>
    WellnessCheckIn(
      id: row.id,
      timestamp: row.timestamp,
      mood: row.mood,
      observationTags: tags,
      note: row.note,
      intensity: row.intensity,
      timeAfterEating: row.timeAfterEating,
      stage: row.stage,
      endedTrial: row.endedTrial,
    );

/// Builds the upsert Companion for a check-in owned by [trialHistoryId] (null
/// means the active trial; see [CheckIns]).
CheckInsCompanion checkInToCompanion(
  WellnessCheckIn checkIn, {
  required String? trialHistoryId,
}) => CheckInsCompanion.insert(
  id: checkIn.id,
  trialHistoryId: Value(trialHistoryId),
  timestamp: checkIn.timestamp,
  mood: checkIn.mood,
  note: Value(checkIn.note),
  stage: Value(checkIn.stage),
  endedTrial: Value(checkIn.endedTrial),
  intensity: Value(checkIn.intensity),
  timeAfterEating: Value(checkIn.timeAfterEating),
);

/// Replaces all observation-tag rows for [checkInId] with [tags]; shared by
/// both trial DAOs, which write to the same table.
Future<void> replaceCheckInTags(
  AppDatabase db,
  String checkInId,
  List<String> tags,
) async {
  await (db.delete(
    db.checkInObservationTags,
  )..where((t) => t.checkInId.equals(checkInId))).go();
  if (tags.isEmpty) return;
  final uniqueTags = tags.toSet();
  await db.batch((b) {
    b.insertAll(db.checkInObservationTags, [
      for (final tag in uniqueTags)
        CheckInObservationTagsCompanion.insert(checkInId: checkInId, tag: tag),
    ]);
  });
}

/// Safe batch size below SQLite's historical 999-parameter `IN (...)` limit.
const int sqliteInBatchSize = 500;

/// Yields [items] in slices of at most [batchSize].
Iterable<List<T>> chunkList<T>(
  List<T> items, {
  int batchSize = sqliteInBatchSize,
}) sync* {
  for (var i = 0; i < items.length; i += batchSize) {
    final end = (i + batchSize < items.length) ? i + batchSize : items.length;
    yield items.sublist(i, end);
  }
}

Future<Map<String, List<String>>> loadCheckInTags(
  AppDatabase db,
  Iterable<String> checkInIds,
) async {
  final ids = checkInIds.toList();
  if (ids.isEmpty) return const {};
  final result = <String, List<String>>{};
  for (final chunk in chunkList(ids)) {
    final rows = await (db.select(
      db.checkInObservationTags,
    )..where((t) => t.checkInId.isIn(chunk))).get();
    for (final row in rows) {
      (result[row.checkInId] ??= []).add(row.tag);
    }
  }
  return result;
}

/// Loads tags for every check-in owned by a closed trial using a SQL JOIN so
/// no `IN (...)` parameter list is constructed regardless of history size.
Future<Map<String, List<String>>> loadAllHistoryCheckInTags(
  AppDatabase db,
) async {
  final query = db.select(db.checkInObservationTags).join([
    innerJoin(
      db.checkIns,
      db.checkIns.id.equalsExp(db.checkInObservationTags.checkInId),
    ),
  ])..where(db.checkIns.trialHistoryId.isNotNull());
  final rows = await query.get();
  final result = <String, List<String>>{};
  for (final joined in rows) {
    final row = joined.readTable(db.checkInObservationTags);
    (result[row.checkInId] ??= []).add(row.tag);
  }
  return result;
}
