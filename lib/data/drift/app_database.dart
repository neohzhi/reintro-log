import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

// Needed by the generated app_database.g.dart, a `part of` this file that only
// sees this file's imports.
import 'package:reintro_log/domain/entities/app_settings.dart'
    show AppThemeMode;
import 'package:reintro_log/domain/entities/food.dart' show FoodStatus;
import 'package:reintro_log/domain/entities/trial_stage.dart' show TrialStage;
import 'package:reintro_log/domain/entities/wellness_checkin.dart'
    show CheckInMood, TimeAfterEating;
import 'package:reintro_log/data/drift/converters.dart'
    show NullableEnumNameConverter;
import 'package:reintro_log/data/drift/daos/active_trial_dao.dart';
import 'package:reintro_log/data/drift/daos/food_dao.dart';
import 'package:reintro_log/data/drift/daos/settings_dao.dart';
import 'package:reintro_log/data/drift/daos/trial_history_dao.dart';
import 'package:reintro_log/data/drift/tables/food_tables.dart';
import 'package:reintro_log/data/drift/tables/settings_table.dart';
import 'package:reintro_log/data/drift/tables/trial_tables.dart';

part 'app_database.g.dart';

/// The app's single Drift database: schema, migrations and the four DAOs
/// (FoodDao, TrialHistoryDao, ActiveTrialDao, SettingsDao). Queries live in the
/// DAOs; nothing outside `lib/data/` should touch this file or generated row
/// types.
@DriftDatabase(
  tables: [
    Foods,
    FoodCategories,
    ActiveTrialTable,
    TrialHistoryTable,
    CheckIns,
    CheckInObservationTags,
    Settings,
  ],
  daos: [FoodDao, TrialHistoryDao, ActiveTrialDao, SettingsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// For tests: `AppDatabase.forTesting(NativeDatabase.memory())`.
  AppDatabase.forTesting(super.executor);

  /// Version 1 is the first release schema.
  ///
  /// Once a build has shipped, every schema change needs ALL of:
  /// 1. bump this number,
  /// 2. an `if (from < N)` step in [migration]'s `onUpgrade` (never edit or
  ///    remove old steps),
  /// 3. a snapshot of the new schema:
  ///    `dart run drift_dev schema dump lib/data/drift/app_database.dart drift_schemas/`
  /// 4. an upgrade test in test/data/drift/app_database_migration_test.dart.
  /// The tripwire test in that file fails when this changes without step 4.
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await _createIndexes();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      // One `if (from < N)` step per released schema version, oldest first.
      // Each step must work on a database exactly as version N-1 left it,
      // so never change a step after it has shipped. For example:
      //   if (from < 2) await m.addColumn(foods, foods.notes);
      await _createIndexes(); // idempotent; keeps indexes current
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
      // Overwrite deleted content with zeros instead of leaving it in free
      // pages, so rows removed by "Delete All Data" (or by deleting a
      // single entry) are not recoverable from the database file.
      await customStatement('PRAGMA secure_delete = ON;');
    },
  );

  /// Rebuilds the database file and flushes any write-ahead log so deleted
  /// rows leave no residue. Call after a bulk wipe, outside any transaction.
  /// Best effort: a failure here must never undo or block the wipe itself.
  Future<void> compactAfterWipe() async {
    try {
      await customStatement('VACUUM;');
    } catch (_) {}
    try {
      await customStatement('PRAGMA wal_checkpoint(TRUNCATE);');
    } catch (_) {}
  }

  /// Indexes for every WHERE/ORDER BY and foreign key column. `IF NOT EXISTS`,
  /// so it is safe to run on create and after any upgrade step.
  Future<void> _createIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS foods_category_id_idx '
      'ON foods (category_id);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS trial_history_food_id_idx '
      'ON trial_history_table (food_id);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS check_ins_trial_history_id_idx '
      'ON check_ins (trial_history_id);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS check_ins_timestamp_idx '
      'ON check_ins (timestamp);',
    );
  }
}

LazyDatabase _openConnection() {
  // Lazy so the sqlite file isn't opened until first use.
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'reintro_log.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
