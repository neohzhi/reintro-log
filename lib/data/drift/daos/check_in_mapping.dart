import 'package:drift/drift.dart';

import '../../../domain/entities/wellness_checkin.dart';
import '../app_database.dart';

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
}) =>
    CheckInsCompanion.insert(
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
  await (db.delete(db.checkInObservationTags)
        ..where((t) => t.checkInId.equals(checkInId)))
      .go();
  if (tags.isEmpty) return;
  await db.batch((b) {
    b.insertAll(
      db.checkInObservationTags,
      [
        for (final tag in tags)
          CheckInObservationTagsCompanion.insert(
            checkInId: checkInId,
            tag: tag,
          ),
      ],
    );
  });
}

Future<Map<String, List<String>>> loadCheckInTags(
  AppDatabase db,
  Iterable<String> checkInIds,
) async {
  final ids = checkInIds.toList();
  if (ids.isEmpty) return const {};
  final rows = await (db.select(db.checkInObservationTags)
        ..where((t) => t.checkInId.isIn(ids)))
      .get();
  final result = <String, List<String>>{};
  for (final row in rows) {
    (result[row.checkInId] ??= []).add(row.tag);
  }
  return result;
}
