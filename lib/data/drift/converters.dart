import 'package:drift/drift.dart';

// Non-nullable enum columns use drift's `EnumNameConverter`, which stores the
// enum name rather than its index, so reordering declarations can't corrupt
// stored rows.
//
// This file adds only a nullable-safe variant for `CheckIns.stage`. Wrapping a
// built-in converter with `.nullable()` hits an upstream drift bug
// (simolus3/drift#3584) in generated `fromJson`, so this converter is
// nullable-to-nullable itself.

/// Like drift's `EnumNameConverter`, but nullable and tolerant of stored names
/// that no longer match an enum value (they read back as `null` instead of
/// throwing). Matters if a schema change removes or renames a [TrialStage]
/// value without a migration.
class NullableEnumNameConverter<T extends Enum>
    extends TypeConverter<T?, String?> {
  final List<T> values;

  const NullableEnumNameConverter(this.values);

  @override
  T? fromSql(String? fromDb) {
    if (fromDb == null) return null;
    for (final v in values) {
      if (v.name == fromDb) return v;
    }
    return null;
  }

  @override
  String? toSql(T? value) => value?.name;
}
