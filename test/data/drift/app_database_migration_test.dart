import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/data/drift/app_database.dart';

/// Schema and migration safety net.
///
/// Version 1 is the first release, so there is no upgrade path to exercise yet.
/// What these tests lock in is everything an upgrade will later depend on: the
/// exact set of tables and indexes a fresh install gets, foreign-key
/// enforcement, `user_version` bookkeeping, and that data survives a reopen.
///
/// WHEN YOU BUMP `schemaVersion`, the tripwire test below fails on purpose.
/// Before updating it:
///  1. add the `if (from < N)` step in `AppDatabase.migration.onUpgrade`,
///  2. run `dart run drift_dev schema dump lib/data/drift/app_database.dart drift_schemas/`
///     and commit the new snapshot,
///  3. add an upgrade test here: open the previous version's database (create
///     it with `SchemaVerifier` from `drift_dev/api/migrations_native.dart`, or
///     a `.sqlite` fixture saved from the old build), migrate, and assert the
///     old rows survive and the new column or table works.
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<Set<String>> namesOf(String type) async {
    final rows = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = ? "
          "AND name NOT LIKE 'sqlite_%'",
          variables: [Variable<String>(type)],
        )
        .get();
    return {for (final r in rows) r.read<String>('name')};
  }

  group('fresh install (onCreate)', () {
    test('creates every declared table', () async {
      final declared = {for (final t in db.allTables) t.actualTableName};
      expect(declared, isNotEmpty);
      expect(await namesOf('table'), declared);
    });

    test('creates the performance indexes', () async {
      expect(
        await namesOf('index'),
        containsAll(const [
          'foods_category_id_idx',
          'trial_history_food_id_idx',
          'check_ins_trial_history_id_idx',
          'check_ins_timestamp_idx',
        ]),
      );
    });

    test('stamps user_version with the schema version', () async {
      final row = await db.customSelect('PRAGMA user_version').getSingle();
      expect(row.read<int>('user_version'), db.schemaVersion);
    });
  });

  group('foreign keys', () {
    test('are switched on', () async {
      final row = await db.customSelect('PRAGMA foreign_keys').getSingle();
      expect(row.read<int>('foreign_keys'), 1);
    });

    test('a food cannot point at a category that does not exist', () async {
      await expectLater(
        db.customStatement(
          "INSERT INTO foods (id, name, category_id, status) "
          "VALUES ('f1', 'Rice', 'missing', 'untested')",
        ),
        throwsA(anything),
      );
    });

    test('a category that foods use cannot be deleted', () async {
      await db.customStatement(
        "INSERT INTO food_categories (id, name) VALUES ('c1', 'Grains')",
      );
      await db.customStatement(
        "INSERT INTO foods (id, name, category_id, status) "
        "VALUES ('f1', 'Rice', 'c1', 'untested')",
      );
      await expectLater(
        db.customStatement("DELETE FROM food_categories WHERE id = 'c1'"),
        throwsA(anything),
      );
    });
  });

  group('on-disk database', () {
    late Directory dir;
    late File file;

    setUp(() {
      dir = Directory.systemTemp.createTempSync('reintro_db_test_');
      file = File('${dir.path}/reintro_log.sqlite');
    });

    tearDown(() {
      if (dir.existsSync()) dir.deleteSync(recursive: true);
    });

    test('data survives closing and reopening (no reset on launch)', () async {
      final first = AppDatabase.forTesting(NativeDatabase(file));
      await first.customStatement(
        "INSERT INTO food_categories (id, name) VALUES ('c1', 'Grains')",
      );
      await first.customStatement(
        "INSERT INTO foods (id, name, category_id, status) "
        "VALUES ('f1', 'Rice', 'c1', 'successful')",
      );
      await first.close();

      final second = AppDatabase.forTesting(NativeDatabase(file));
      addTearDown(second.close);

      final rows = await second
          .customSelect('SELECT id, name, status FROM foods')
          .get();
      expect(rows, hasLength(1));
      expect(rows.single.read<String>('name'), 'Rice');
      expect(rows.single.read<String>('status'), 'successful');

      final version = await second
          .customSelect('PRAGMA user_version')
          .getSingle();
      expect(version.read<int>('user_version'), second.schemaVersion);
    });
  });

  group('tripwire', () {
    test('schemaVersion changed: add the migration step and upgrade test', () {
      // Update this number only after completing the checklist at the top of
      // this file for the new version.
      const testedVersion = 1;
      expect(
        db.schemaVersion,
        testedVersion,
        reason:
            'schemaVersion was bumped. Add an onUpgrade step, dump the '
            'schema, and add an upgrade test before changing testedVersion.',
      );
    });
  });
}
