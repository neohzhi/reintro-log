import 'package:drift/drift.dart';

import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/drift/tables/trial_tables.dart';
import 'package:reintro_log/data/drift/daos/check_in_mapping.dart';

part 'trial_history_dao.g.dart';

@DriftAccessor(tables: [TrialHistoryTable, CheckIns, CheckInObservationTags])
class TrialHistoryDao extends DatabaseAccessor<AppDatabase>
    with _$TrialHistoryDaoMixin {
  TrialHistoryDao(super.db);

  Future<List<TrialHistoryEntry>> getHistoryForFood(String foodId) => _load(
    (select(trialHistoryTable)
          ..where((t) => t.foodId.equals(foodId))
          ..orderBy([(t) => OrderingTerm.desc(t.endedAt)]))
        .get(),
  );

  Future<List<TrialHistoryEntry>> getAllHistory() async {
    final rows = await (select(
      trialHistoryTable,
    )..orderBy([(t) => OrderingTerm.desc(t.endedAt)])).get();
    if (rows.isEmpty) return const [];

    final checkInRows =
        await (select(checkIns)
              ..where((t) => t.trialHistoryId.isNotNull())
              ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]))
            .get();
    final tagsByCheckInId = await loadAllHistoryCheckInTags(attachedDatabase);
    return _assemble(rows, checkInRows, tagsByCheckInId);
  }

  /// Inserts the history row and reassigns each of [entry.checkIns] from its
  /// current owner (normally the active trial, `trial_history_id IS NULL`) to
  /// this entry: an UPDATE, not a copy.
  Future<void> appendHistory(TrialHistoryEntry entry) => transaction(() async {
    await into(trialHistoryTable).insert(_toCompanion(entry));
    await _reconcileCheckIns(entry.id, entry.checkIns);
  });

  /// Full-replace upsert: [entry] is the complete desired state. A plain UPDATE
  /// would silently do nothing for an unseen id (e.g. the first import on a new
  /// device) and leave `_reconcileCheckIns` without a parent row, violating the
  /// foreign key.
  Future<void> updateHistoryEntry(TrialHistoryEntry entry) =>
      transaction(() async {
        await into(trialHistoryTable)
            .insertOnConflictUpdate(_toCompanion(entry));
        await _reconcileCheckIns(entry.id, entry.checkIns);
      });

  /// Deletes the history row; `onDelete: KeyAction.cascade` removes its
  /// check-ins and their tags. Both run in one transaction regardless.
  Future<void> deleteHistoryEntry(String id) => transaction(() async {
    await (delete(checkIns)..where((t) => t.trialHistoryId.equals(id))).go();
    await (delete(trialHistoryTable)..where((t) => t.id.equals(id))).go();
  });

  Future<List<TrialHistoryEntry>> _load(
    Future<List<TrialHistoryRow>> rowsFuture,
  ) async {
    final rows = await rowsFuture;
    if (rows.isEmpty) return const [];

    final ids = rows.map((r) => r.id).toList();
    final checkInRows = <CheckInRow>[];
    for (final chunk in chunkList(ids)) {
      final batch =
          await (select(checkIns)
                ..where((t) => t.trialHistoryId.isIn(chunk))
                ..orderBy([(t) => OrderingTerm.asc(t.timestamp)]))
              .get();
      checkInRows.addAll(batch);
    }
    checkInRows.sort((a, b) => a.timestamp.compareTo(b.timestamp));

    final tagsByCheckInId = await loadCheckInTags(
      attachedDatabase,
      checkInRows.map((r) => r.id),
    );
    return _assemble(rows, checkInRows, tagsByCheckInId);
  }

  List<TrialHistoryEntry> _assemble(
    List<TrialHistoryRow> rows,
    List<CheckInRow> checkInRows,
    Map<String, List<String>> tagsByCheckInId,
  ) {
    final checkInsByTrialHistoryId = <String, List<WellnessCheckIn>>{};
    for (final row in checkInRows) {
      final list = checkInsByTrialHistoryId[row.trialHistoryId!] ??= [];
      list.add(checkInRowToDomain(row, tagsByCheckInId[row.id] ?? const []));
    }

    return rows
        .map(
          (r) => TrialHistoryEntry(
            id: r.id,
            foodId: r.foodId,
            startedAt: r.startedAt,
            endedAt: r.endedAt,
            outcome: r.outcome,
            checkIns: checkInsByTrialHistoryId[r.id] ?? const [],
          ),
        )
        .toList();
  }

  Future<void> _reconcileCheckIns(
    String trialHistoryId,
    List<WellnessCheckIn> want,
  ) async {
    final existingIds =
        await (select(checkIns)
              ..where((t) => t.trialHistoryId.equals(trialHistoryId)))
            .map((r) => r.id)
            .get();
    final wantIds = want.map((c) => c.id).toSet();

    final toDelete = existingIds.where((id) => !wantIds.contains(id));
    if (toDelete.isNotEmpty) {
      await (delete(checkIns)..where((t) => t.id.isIn(toDelete))).go();
    }

    for (final checkIn in want) {
      await into(checkIns).insertOnConflictUpdate(
        checkInToCompanion(checkIn, trialHistoryId: trialHistoryId),
      );
      await replaceCheckInTags(
        attachedDatabase,
        checkIn.id,
        checkIn.observationTags,
      );
    }
  }

  TrialHistoryTableCompanion _toCompanion(TrialHistoryEntry entry) =>
      TrialHistoryTableCompanion.insert(
        id: entry.id,
        foodId: entry.foodId,
        startedAt: entry.startedAt,
        endedAt: entry.endedAt,
        outcome: entry.outcome,
      );
}
