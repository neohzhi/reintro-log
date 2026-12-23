// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FoodCategoriesTable extends FoodCategories
    with TableInfo<$FoodCategoriesTable, FoodCategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodCategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodCategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodCategoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $FoodCategoriesTable createAlias(String alias) {
    return $FoodCategoriesTable(attachedDatabase, alias);
  }
}

class FoodCategoryRow extends DataClass implements Insertable<FoodCategoryRow> {
  final String id;
  final String name;
  const FoodCategoryRow({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  FoodCategoriesCompanion toCompanion(bool nullToAbsent) {
    return FoodCategoriesCompanion(id: Value(id), name: Value(name));
  }

  factory FoodCategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodCategoryRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  FoodCategoryRow copyWith({String? id, String? name}) =>
      FoodCategoryRow(id: id ?? this.id, name: name ?? this.name);
  FoodCategoryRow copyWithCompanion(FoodCategoriesCompanion data) {
    return FoodCategoryRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodCategoryRow(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodCategoryRow &&
          other.id == this.id &&
          other.name == this.name);
}

class FoodCategoriesCompanion extends UpdateCompanion<FoodCategoryRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> rowid;
  const FoodCategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodCategoriesCompanion.insert({
    required String id,
    required String name,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<FoodCategoryRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodCategoriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? rowid,
  }) {
    return FoodCategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FoodsTable extends Foods with TableInfo<$FoodsTable, FoodRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES food_categories (id) ON DELETE RESTRICT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<FoodStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<FoodStatus>($FoodsTable.$converterstatus);
  @override
  List<GeneratedColumn> get $columns => [id, name, categoryId, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'foods';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_id'],
      )!,
      status: $FoodsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
    );
  }

  @override
  $FoodsTable createAlias(String alias) {
    return $FoodsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FoodStatus, String, String> $converterstatus =
      EnumNameConverter(FoodStatus.values);
}

class FoodRow extends DataClass implements Insertable<FoodRow> {
  /// App-generated id (see id_generator.dart), not autoincrement, so exported
  /// and imported ids stay stable.
  final String id;
  final String name;

  /// References [FoodCategories.id]. A defense-in-depth backstop: the app
  /// already refuses to delete a category in use.
  final String categoryId;

  /// Stored as the enum name ("untested", "successful", "needsReview"), not its
  /// index, so reordering the enum can't misread old rows.
  final FoodStatus status;
  const FoodRow({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['category_id'] = Variable<String>(categoryId);
    {
      map['status'] = Variable<String>(
        $FoodsTable.$converterstatus.toSql(status),
      );
    }
    return map;
  }

  FoodsCompanion toCompanion(bool nullToAbsent) {
    return FoodsCompanion(
      id: Value(id),
      name: Value(name),
      categoryId: Value(categoryId),
      status: Value(status),
    );
  }

  factory FoodRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      status: $FoodsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'categoryId': serializer.toJson<String>(categoryId),
      'status': serializer.toJson<String>(
        $FoodsTable.$converterstatus.toJson(status),
      ),
    };
  }

  FoodRow copyWith({
    String? id,
    String? name,
    String? categoryId,
    FoodStatus? status,
  }) => FoodRow(
    id: id ?? this.id,
    name: name ?? this.name,
    categoryId: categoryId ?? this.categoryId,
    status: status ?? this.status,
  );
  FoodRow copyWithCompanion(FoodsCompanion data) {
    return FoodRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('categoryId: $categoryId, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, categoryId, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.categoryId == this.categoryId &&
          other.status == this.status);
}

class FoodsCompanion extends UpdateCompanion<FoodRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> categoryId;
  final Value<FoodStatus> status;
  final Value<int> rowid;
  const FoodsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodsCompanion.insert({
    required String id,
    required String name,
    required String categoryId,
    required FoodStatus status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       categoryId = Value(categoryId),
       status = Value(status);
  static Insertable<FoodRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? categoryId,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (categoryId != null) 'category_id': categoryId,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? categoryId,
    Value<FoodStatus>? status,
    Value<int>? rowid,
  }) {
    return FoodsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $FoodsTable.$converterstatus.toSql(status.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('categoryId: $categoryId, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActiveTrialTableTable extends ActiveTrialTable
    with TableInfo<$ActiveTrialTableTable, ActiveTrialRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActiveTrialTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(ActiveTrialTable.singletonId),
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<String> foodId = GeneratedColumn<String>(
    'food_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trialStartedAtMeta = const VerificationMeta(
    'trialStartedAt',
  );
  @override
  late final GeneratedColumn<DateTime> trialStartedAt =
      GeneratedColumn<DateTime>(
        'trial_started_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  late final GeneratedColumnWithTypeConverter<TrialStage, String> stage =
      GeneratedColumn<String>(
        'stage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TrialStage>($ActiveTrialTableTable.$converterstage);
  static const VerificationMeta _stageStartedAtMeta = const VerificationMeta(
    'stageStartedAt',
  );
  @override
  late final GeneratedColumn<DateTime> stageStartedAt =
      GeneratedColumn<DateTime>(
        'stage_started_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _stageDurationMillisMeta =
      const VerificationMeta('stageDurationMillis');
  @override
  late final GeneratedColumn<int> stageDurationMillis = GeneratedColumn<int>(
    'stage_duration_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stageCompleteMeta = const VerificationMeta(
    'stageComplete',
  );
  @override
  late final GeneratedColumn<bool> stageComplete = GeneratedColumn<bool>(
    'stage_complete',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("stage_complete" IN (0, 1))',
    ),
  );
  static const VerificationMeta _timerStartedMeta = const VerificationMeta(
    'timerStarted',
  );
  @override
  late final GeneratedColumn<bool> timerStarted = GeneratedColumn<bool>(
    'timer_started',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("timer_started" IN (0, 1))',
    ),
  );
  static const VerificationMeta _fiveDayWindowStartedAtMeta =
      const VerificationMeta('fiveDayWindowStartedAt');
  @override
  late final GeneratedColumn<DateTime> fiveDayWindowStartedAt =
      GeneratedColumn<DateTime>(
        'five_day_window_started_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    foodId,
    trialStartedAt,
    stage,
    stageStartedAt,
    stageDurationMillis,
    stageComplete,
    timerStarted,
    fiveDayWindowStartedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_trial_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActiveTrialRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_foodIdMeta);
    }
    if (data.containsKey('trial_started_at')) {
      context.handle(
        _trialStartedAtMeta,
        trialStartedAt.isAcceptableOrUnknown(
          data['trial_started_at']!,
          _trialStartedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trialStartedAtMeta);
    }
    if (data.containsKey('stage_started_at')) {
      context.handle(
        _stageStartedAtMeta,
        stageStartedAt.isAcceptableOrUnknown(
          data['stage_started_at']!,
          _stageStartedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stageStartedAtMeta);
    }
    if (data.containsKey('stage_duration_millis')) {
      context.handle(
        _stageDurationMillisMeta,
        stageDurationMillis.isAcceptableOrUnknown(
          data['stage_duration_millis']!,
          _stageDurationMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stageDurationMillisMeta);
    }
    if (data.containsKey('stage_complete')) {
      context.handle(
        _stageCompleteMeta,
        stageComplete.isAcceptableOrUnknown(
          data['stage_complete']!,
          _stageCompleteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stageCompleteMeta);
    }
    if (data.containsKey('timer_started')) {
      context.handle(
        _timerStartedMeta,
        timerStarted.isAcceptableOrUnknown(
          data['timer_started']!,
          _timerStartedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timerStartedMeta);
    }
    if (data.containsKey('five_day_window_started_at')) {
      context.handle(
        _fiveDayWindowStartedAtMeta,
        fiveDayWindowStartedAt.isAcceptableOrUnknown(
          data['five_day_window_started_at']!,
          _fiveDayWindowStartedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActiveTrialRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActiveTrialRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_id'],
      )!,
      trialStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}trial_started_at'],
      )!,
      stage: $ActiveTrialTableTable.$converterstage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stage'],
        )!,
      ),
      stageStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}stage_started_at'],
      )!,
      stageDurationMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stage_duration_millis'],
      )!,
      stageComplete: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}stage_complete'],
      )!,
      timerStarted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}timer_started'],
      )!,
      fiveDayWindowStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}five_day_window_started_at'],
      ),
    );
  }

  @override
  $ActiveTrialTableTable createAlias(String alias) {
    return $ActiveTrialTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TrialStage, String, String> $converterstage =
      EnumNameConverter(TrialStage.values);
}

class ActiveTrialRow extends DataClass implements Insertable<ActiveTrialRow> {
  /// Always [singletonId]; a real column so the table behaves like any other
  /// Drift table.
  final int id;

  /// Deliberately not a foreign key into [Foods]: a trial stays readable if its
  /// food is deleted, and trials never block food deletion.
  final String foodId;
  final DateTime trialStartedAt;

  /// Stored as the stage name, not its index, so reordering or extending
  /// [TrialStage] is safe.
  final TrialStage stage;
  final DateTime stageStartedAt;

  /// Whole milliseconds (Drift has no Duration column type).
  final int stageDurationMillis;
  final bool stageComplete;
  final bool timerStarted;
  final DateTime? fiveDayWindowStartedAt;
  const ActiveTrialRow({
    required this.id,
    required this.foodId,
    required this.trialStartedAt,
    required this.stage,
    required this.stageStartedAt,
    required this.stageDurationMillis,
    required this.stageComplete,
    required this.timerStarted,
    this.fiveDayWindowStartedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['food_id'] = Variable<String>(foodId);
    map['trial_started_at'] = Variable<DateTime>(trialStartedAt);
    {
      map['stage'] = Variable<String>(
        $ActiveTrialTableTable.$converterstage.toSql(stage),
      );
    }
    map['stage_started_at'] = Variable<DateTime>(stageStartedAt);
    map['stage_duration_millis'] = Variable<int>(stageDurationMillis);
    map['stage_complete'] = Variable<bool>(stageComplete);
    map['timer_started'] = Variable<bool>(timerStarted);
    if (!nullToAbsent || fiveDayWindowStartedAt != null) {
      map['five_day_window_started_at'] = Variable<DateTime>(
        fiveDayWindowStartedAt,
      );
    }
    return map;
  }

  ActiveTrialTableCompanion toCompanion(bool nullToAbsent) {
    return ActiveTrialTableCompanion(
      id: Value(id),
      foodId: Value(foodId),
      trialStartedAt: Value(trialStartedAt),
      stage: Value(stage),
      stageStartedAt: Value(stageStartedAt),
      stageDurationMillis: Value(stageDurationMillis),
      stageComplete: Value(stageComplete),
      timerStarted: Value(timerStarted),
      fiveDayWindowStartedAt: fiveDayWindowStartedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(fiveDayWindowStartedAt),
    );
  }

  factory ActiveTrialRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActiveTrialRow(
      id: serializer.fromJson<int>(json['id']),
      foodId: serializer.fromJson<String>(json['foodId']),
      trialStartedAt: serializer.fromJson<DateTime>(json['trialStartedAt']),
      stage: $ActiveTrialTableTable.$converterstage.fromJson(
        serializer.fromJson<String>(json['stage']),
      ),
      stageStartedAt: serializer.fromJson<DateTime>(json['stageStartedAt']),
      stageDurationMillis: serializer.fromJson<int>(
        json['stageDurationMillis'],
      ),
      stageComplete: serializer.fromJson<bool>(json['stageComplete']),
      timerStarted: serializer.fromJson<bool>(json['timerStarted']),
      fiveDayWindowStartedAt: serializer.fromJson<DateTime?>(
        json['fiveDayWindowStartedAt'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'foodId': serializer.toJson<String>(foodId),
      'trialStartedAt': serializer.toJson<DateTime>(trialStartedAt),
      'stage': serializer.toJson<String>(
        $ActiveTrialTableTable.$converterstage.toJson(stage),
      ),
      'stageStartedAt': serializer.toJson<DateTime>(stageStartedAt),
      'stageDurationMillis': serializer.toJson<int>(stageDurationMillis),
      'stageComplete': serializer.toJson<bool>(stageComplete),
      'timerStarted': serializer.toJson<bool>(timerStarted),
      'fiveDayWindowStartedAt': serializer.toJson<DateTime?>(
        fiveDayWindowStartedAt,
      ),
    };
  }

  ActiveTrialRow copyWith({
    int? id,
    String? foodId,
    DateTime? trialStartedAt,
    TrialStage? stage,
    DateTime? stageStartedAt,
    int? stageDurationMillis,
    bool? stageComplete,
    bool? timerStarted,
    Value<DateTime?> fiveDayWindowStartedAt = const Value.absent(),
  }) => ActiveTrialRow(
    id: id ?? this.id,
    foodId: foodId ?? this.foodId,
    trialStartedAt: trialStartedAt ?? this.trialStartedAt,
    stage: stage ?? this.stage,
    stageStartedAt: stageStartedAt ?? this.stageStartedAt,
    stageDurationMillis: stageDurationMillis ?? this.stageDurationMillis,
    stageComplete: stageComplete ?? this.stageComplete,
    timerStarted: timerStarted ?? this.timerStarted,
    fiveDayWindowStartedAt: fiveDayWindowStartedAt.present
        ? fiveDayWindowStartedAt.value
        : this.fiveDayWindowStartedAt,
  );
  ActiveTrialRow copyWithCompanion(ActiveTrialTableCompanion data) {
    return ActiveTrialRow(
      id: data.id.present ? data.id.value : this.id,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      trialStartedAt: data.trialStartedAt.present
          ? data.trialStartedAt.value
          : this.trialStartedAt,
      stage: data.stage.present ? data.stage.value : this.stage,
      stageStartedAt: data.stageStartedAt.present
          ? data.stageStartedAt.value
          : this.stageStartedAt,
      stageDurationMillis: data.stageDurationMillis.present
          ? data.stageDurationMillis.value
          : this.stageDurationMillis,
      stageComplete: data.stageComplete.present
          ? data.stageComplete.value
          : this.stageComplete,
      timerStarted: data.timerStarted.present
          ? data.timerStarted.value
          : this.timerStarted,
      fiveDayWindowStartedAt: data.fiveDayWindowStartedAt.present
          ? data.fiveDayWindowStartedAt.value
          : this.fiveDayWindowStartedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActiveTrialRow(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('trialStartedAt: $trialStartedAt, ')
          ..write('stage: $stage, ')
          ..write('stageStartedAt: $stageStartedAt, ')
          ..write('stageDurationMillis: $stageDurationMillis, ')
          ..write('stageComplete: $stageComplete, ')
          ..write('timerStarted: $timerStarted, ')
          ..write('fiveDayWindowStartedAt: $fiveDayWindowStartedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    foodId,
    trialStartedAt,
    stage,
    stageStartedAt,
    stageDurationMillis,
    stageComplete,
    timerStarted,
    fiveDayWindowStartedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActiveTrialRow &&
          other.id == this.id &&
          other.foodId == this.foodId &&
          other.trialStartedAt == this.trialStartedAt &&
          other.stage == this.stage &&
          other.stageStartedAt == this.stageStartedAt &&
          other.stageDurationMillis == this.stageDurationMillis &&
          other.stageComplete == this.stageComplete &&
          other.timerStarted == this.timerStarted &&
          other.fiveDayWindowStartedAt == this.fiveDayWindowStartedAt);
}

class ActiveTrialTableCompanion extends UpdateCompanion<ActiveTrialRow> {
  final Value<int> id;
  final Value<String> foodId;
  final Value<DateTime> trialStartedAt;
  final Value<TrialStage> stage;
  final Value<DateTime> stageStartedAt;
  final Value<int> stageDurationMillis;
  final Value<bool> stageComplete;
  final Value<bool> timerStarted;
  final Value<DateTime?> fiveDayWindowStartedAt;
  const ActiveTrialTableCompanion({
    this.id = const Value.absent(),
    this.foodId = const Value.absent(),
    this.trialStartedAt = const Value.absent(),
    this.stage = const Value.absent(),
    this.stageStartedAt = const Value.absent(),
    this.stageDurationMillis = const Value.absent(),
    this.stageComplete = const Value.absent(),
    this.timerStarted = const Value.absent(),
    this.fiveDayWindowStartedAt = const Value.absent(),
  });
  ActiveTrialTableCompanion.insert({
    this.id = const Value.absent(),
    required String foodId,
    required DateTime trialStartedAt,
    required TrialStage stage,
    required DateTime stageStartedAt,
    required int stageDurationMillis,
    required bool stageComplete,
    required bool timerStarted,
    this.fiveDayWindowStartedAt = const Value.absent(),
  }) : foodId = Value(foodId),
       trialStartedAt = Value(trialStartedAt),
       stage = Value(stage),
       stageStartedAt = Value(stageStartedAt),
       stageDurationMillis = Value(stageDurationMillis),
       stageComplete = Value(stageComplete),
       timerStarted = Value(timerStarted);
  static Insertable<ActiveTrialRow> custom({
    Expression<int>? id,
    Expression<String>? foodId,
    Expression<DateTime>? trialStartedAt,
    Expression<String>? stage,
    Expression<DateTime>? stageStartedAt,
    Expression<int>? stageDurationMillis,
    Expression<bool>? stageComplete,
    Expression<bool>? timerStarted,
    Expression<DateTime>? fiveDayWindowStartedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (foodId != null) 'food_id': foodId,
      if (trialStartedAt != null) 'trial_started_at': trialStartedAt,
      if (stage != null) 'stage': stage,
      if (stageStartedAt != null) 'stage_started_at': stageStartedAt,
      if (stageDurationMillis != null)
        'stage_duration_millis': stageDurationMillis,
      if (stageComplete != null) 'stage_complete': stageComplete,
      if (timerStarted != null) 'timer_started': timerStarted,
      if (fiveDayWindowStartedAt != null)
        'five_day_window_started_at': fiveDayWindowStartedAt,
    });
  }

  ActiveTrialTableCompanion copyWith({
    Value<int>? id,
    Value<String>? foodId,
    Value<DateTime>? trialStartedAt,
    Value<TrialStage>? stage,
    Value<DateTime>? stageStartedAt,
    Value<int>? stageDurationMillis,
    Value<bool>? stageComplete,
    Value<bool>? timerStarted,
    Value<DateTime?>? fiveDayWindowStartedAt,
  }) {
    return ActiveTrialTableCompanion(
      id: id ?? this.id,
      foodId: foodId ?? this.foodId,
      trialStartedAt: trialStartedAt ?? this.trialStartedAt,
      stage: stage ?? this.stage,
      stageStartedAt: stageStartedAt ?? this.stageStartedAt,
      stageDurationMillis: stageDurationMillis ?? this.stageDurationMillis,
      stageComplete: stageComplete ?? this.stageComplete,
      timerStarted: timerStarted ?? this.timerStarted,
      fiveDayWindowStartedAt:
          fiveDayWindowStartedAt ?? this.fiveDayWindowStartedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<String>(foodId.value);
    }
    if (trialStartedAt.present) {
      map['trial_started_at'] = Variable<DateTime>(trialStartedAt.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(
        $ActiveTrialTableTable.$converterstage.toSql(stage.value),
      );
    }
    if (stageStartedAt.present) {
      map['stage_started_at'] = Variable<DateTime>(stageStartedAt.value);
    }
    if (stageDurationMillis.present) {
      map['stage_duration_millis'] = Variable<int>(stageDurationMillis.value);
    }
    if (stageComplete.present) {
      map['stage_complete'] = Variable<bool>(stageComplete.value);
    }
    if (timerStarted.present) {
      map['timer_started'] = Variable<bool>(timerStarted.value);
    }
    if (fiveDayWindowStartedAt.present) {
      map['five_day_window_started_at'] = Variable<DateTime>(
        fiveDayWindowStartedAt.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActiveTrialTableCompanion(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('trialStartedAt: $trialStartedAt, ')
          ..write('stage: $stage, ')
          ..write('stageStartedAt: $stageStartedAt, ')
          ..write('stageDurationMillis: $stageDurationMillis, ')
          ..write('stageComplete: $stageComplete, ')
          ..write('timerStarted: $timerStarted, ')
          ..write('fiveDayWindowStartedAt: $fiveDayWindowStartedAt')
          ..write(')'))
        .toString();
  }
}

class $TrialHistoryTableTable extends TrialHistoryTable
    with TableInfo<$TrialHistoryTableTable, TrialHistoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrialHistoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<String> foodId = GeneratedColumn<String>(
    'food_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FoodStatus, String> outcome =
      GeneratedColumn<String>(
        'outcome',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<FoodStatus>($TrialHistoryTableTable.$converteroutcome);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    foodId,
    startedAt,
    endedAt,
    outcome,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trial_history_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrialHistoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_foodIdMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrialHistoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrialHistoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      )!,
      outcome: $TrialHistoryTableTable.$converteroutcome.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}outcome'],
        )!,
      ),
    );
  }

  @override
  $TrialHistoryTableTable createAlias(String alias) {
    return $TrialHistoryTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FoodStatus, String, String> $converteroutcome =
      EnumNameConverter(FoodStatus.values);
}

class TrialHistoryRow extends DataClass implements Insertable<TrialHistoryRow> {
  final String id;

  /// Deliberately not a foreign key into [Foods] (see
  /// [ActiveTrialTable.foodId]): deleting a food leaves its history behind,
  /// shown as "Deleted Food". A foreign key would either block deletion or
  /// force a nullable column.
  final String foodId;
  final DateTime startedAt;
  final DateTime endedAt;
  final FoodStatus outcome;
  const TrialHistoryRow({
    required this.id,
    required this.foodId,
    required this.startedAt,
    required this.endedAt,
    required this.outcome,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['food_id'] = Variable<String>(foodId);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['ended_at'] = Variable<DateTime>(endedAt);
    {
      map['outcome'] = Variable<String>(
        $TrialHistoryTableTable.$converteroutcome.toSql(outcome),
      );
    }
    return map;
  }

  TrialHistoryTableCompanion toCompanion(bool nullToAbsent) {
    return TrialHistoryTableCompanion(
      id: Value(id),
      foodId: Value(foodId),
      startedAt: Value(startedAt),
      endedAt: Value(endedAt),
      outcome: Value(outcome),
    );
  }

  factory TrialHistoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrialHistoryRow(
      id: serializer.fromJson<String>(json['id']),
      foodId: serializer.fromJson<String>(json['foodId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime>(json['endedAt']),
      outcome: $TrialHistoryTableTable.$converteroutcome.fromJson(
        serializer.fromJson<String>(json['outcome']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'foodId': serializer.toJson<String>(foodId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime>(endedAt),
      'outcome': serializer.toJson<String>(
        $TrialHistoryTableTable.$converteroutcome.toJson(outcome),
      ),
    };
  }

  TrialHistoryRow copyWith({
    String? id,
    String? foodId,
    DateTime? startedAt,
    DateTime? endedAt,
    FoodStatus? outcome,
  }) => TrialHistoryRow(
    id: id ?? this.id,
    foodId: foodId ?? this.foodId,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt ?? this.endedAt,
    outcome: outcome ?? this.outcome,
  );
  TrialHistoryRow copyWithCompanion(TrialHistoryTableCompanion data) {
    return TrialHistoryRow(
      id: data.id.present ? data.id.value : this.id,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrialHistoryRow(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('outcome: $outcome')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, foodId, startedAt, endedAt, outcome);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrialHistoryRow &&
          other.id == this.id &&
          other.foodId == this.foodId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.outcome == this.outcome);
}

class TrialHistoryTableCompanion extends UpdateCompanion<TrialHistoryRow> {
  final Value<String> id;
  final Value<String> foodId;
  final Value<DateTime> startedAt;
  final Value<DateTime> endedAt;
  final Value<FoodStatus> outcome;
  final Value<int> rowid;
  const TrialHistoryTableCompanion({
    this.id = const Value.absent(),
    this.foodId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.outcome = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrialHistoryTableCompanion.insert({
    required String id,
    required String foodId,
    required DateTime startedAt,
    required DateTime endedAt,
    required FoodStatus outcome,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       foodId = Value(foodId),
       startedAt = Value(startedAt),
       endedAt = Value(endedAt),
       outcome = Value(outcome);
  static Insertable<TrialHistoryRow> custom({
    Expression<String>? id,
    Expression<String>? foodId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? outcome,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (foodId != null) 'food_id': foodId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (outcome != null) 'outcome': outcome,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrialHistoryTableCompanion copyWith({
    Value<String>? id,
    Value<String>? foodId,
    Value<DateTime>? startedAt,
    Value<DateTime>? endedAt,
    Value<FoodStatus>? outcome,
    Value<int>? rowid,
  }) {
    return TrialHistoryTableCompanion(
      id: id ?? this.id,
      foodId: foodId ?? this.foodId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      outcome: outcome ?? this.outcome,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<String>(foodId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(
        $TrialHistoryTableTable.$converteroutcome.toSql(outcome.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrialHistoryTableCompanion(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('outcome: $outcome, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CheckInsTable extends CheckIns
    with TableInfo<$CheckInsTable, CheckInRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CheckInsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trialHistoryIdMeta = const VerificationMeta(
    'trialHistoryId',
  );
  @override
  late final GeneratedColumn<String> trialHistoryId = GeneratedColumn<String>(
    'trial_history_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trial_history_table (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CheckInMood, String> mood =
      GeneratedColumn<String>(
        'mood',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CheckInMood>($CheckInsTable.$convertermood);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TrialStage?, String> stage =
      GeneratedColumn<String>(
        'stage',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<TrialStage?>($CheckInsTable.$converterstage);
  static const VerificationMeta _endedTrialMeta = const VerificationMeta(
    'endedTrial',
  );
  @override
  late final GeneratedColumn<bool> endedTrial = GeneratedColumn<bool>(
    'ended_trial',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ended_trial" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _intensityMeta = const VerificationMeta(
    'intensity',
  );
  @override
  late final GeneratedColumn<int> intensity = GeneratedColumn<int>(
    'intensity',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TimeAfterEating?, String>
  timeAfterEating = GeneratedColumn<String>(
    'time_after_eating',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<TimeAfterEating?>($CheckInsTable.$convertertimeAfterEating);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    trialHistoryId,
    timestamp,
    mood,
    note,
    stage,
    endedTrial,
    intensity,
    timeAfterEating,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'check_ins';
  @override
  VerificationContext validateIntegrity(
    Insertable<CheckInRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('trial_history_id')) {
      context.handle(
        _trialHistoryIdMeta,
        trialHistoryId.isAcceptableOrUnknown(
          data['trial_history_id']!,
          _trialHistoryIdMeta,
        ),
      );
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('ended_trial')) {
      context.handle(
        _endedTrialMeta,
        endedTrial.isAcceptableOrUnknown(data['ended_trial']!, _endedTrialMeta),
      );
    }
    if (data.containsKey('intensity')) {
      context.handle(
        _intensityMeta,
        intensity.isAcceptableOrUnknown(data['intensity']!, _intensityMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CheckInRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CheckInRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      trialHistoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trial_history_id'],
      ),
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      mood: $CheckInsTable.$convertermood.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mood'],
        )!,
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      stage: $CheckInsTable.$converterstage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stage'],
        ),
      ),
      endedTrial: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ended_trial'],
      )!,
      intensity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intensity'],
      ),
      timeAfterEating: $CheckInsTable.$convertertimeAfterEating.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}time_after_eating'],
        ),
      ),
    );
  }

  @override
  $CheckInsTable createAlias(String alias) {
    return $CheckInsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CheckInMood, String, String> $convertermood =
      EnumNameConverter(CheckInMood.values);
  static TypeConverter<TrialStage?, String?> $converterstage =
      const NullableEnumNameConverter(TrialStage.values);
  static TypeConverter<TimeAfterEating?, String?> $convertertimeAfterEating =
      const NullableEnumNameConverter(TimeAfterEating.values);
}

class CheckInRow extends DataClass implements Insertable<CheckInRow> {
  final String id;
  final String? trialHistoryId;
  final DateTime timestamp;
  final CheckInMood mood;
  final String? note;

  /// Nullable not because it's expected to be missing, but so
  /// [NullableEnumNameConverter] can read back `null` instead of throwing if a
  /// stored name stops matching a [TrialStage] value.
  final TrialStage? stage;
  final bool endedTrial;

  /// Optional 1–5 rating; never set for "Felt Good".
  final int? intensity;

  /// Optional time bucket; uses [NullableEnumNameConverter] for the same reason
  /// as [stage].
  final TimeAfterEating? timeAfterEating;
  const CheckInRow({
    required this.id,
    this.trialHistoryId,
    required this.timestamp,
    required this.mood,
    this.note,
    this.stage,
    required this.endedTrial,
    this.intensity,
    this.timeAfterEating,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || trialHistoryId != null) {
      map['trial_history_id'] = Variable<String>(trialHistoryId);
    }
    map['timestamp'] = Variable<DateTime>(timestamp);
    {
      map['mood'] = Variable<String>($CheckInsTable.$convertermood.toSql(mood));
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || stage != null) {
      map['stage'] = Variable<String>(
        $CheckInsTable.$converterstage.toSql(stage),
      );
    }
    map['ended_trial'] = Variable<bool>(endedTrial);
    if (!nullToAbsent || intensity != null) {
      map['intensity'] = Variable<int>(intensity);
    }
    if (!nullToAbsent || timeAfterEating != null) {
      map['time_after_eating'] = Variable<String>(
        $CheckInsTable.$convertertimeAfterEating.toSql(timeAfterEating),
      );
    }
    return map;
  }

  CheckInsCompanion toCompanion(bool nullToAbsent) {
    return CheckInsCompanion(
      id: Value(id),
      trialHistoryId: trialHistoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(trialHistoryId),
      timestamp: Value(timestamp),
      mood: Value(mood),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      stage: stage == null && nullToAbsent
          ? const Value.absent()
          : Value(stage),
      endedTrial: Value(endedTrial),
      intensity: intensity == null && nullToAbsent
          ? const Value.absent()
          : Value(intensity),
      timeAfterEating: timeAfterEating == null && nullToAbsent
          ? const Value.absent()
          : Value(timeAfterEating),
    );
  }

  factory CheckInRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CheckInRow(
      id: serializer.fromJson<String>(json['id']),
      trialHistoryId: serializer.fromJson<String?>(json['trialHistoryId']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      mood: $CheckInsTable.$convertermood.fromJson(
        serializer.fromJson<String>(json['mood']),
      ),
      note: serializer.fromJson<String?>(json['note']),
      stage: serializer.fromJson<TrialStage?>(json['stage']),
      endedTrial: serializer.fromJson<bool>(json['endedTrial']),
      intensity: serializer.fromJson<int?>(json['intensity']),
      timeAfterEating: serializer.fromJson<TimeAfterEating?>(
        json['timeAfterEating'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trialHistoryId': serializer.toJson<String?>(trialHistoryId),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'mood': serializer.toJson<String>(
        $CheckInsTable.$convertermood.toJson(mood),
      ),
      'note': serializer.toJson<String?>(note),
      'stage': serializer.toJson<TrialStage?>(stage),
      'endedTrial': serializer.toJson<bool>(endedTrial),
      'intensity': serializer.toJson<int?>(intensity),
      'timeAfterEating': serializer.toJson<TimeAfterEating?>(timeAfterEating),
    };
  }

  CheckInRow copyWith({
    String? id,
    Value<String?> trialHistoryId = const Value.absent(),
    DateTime? timestamp,
    CheckInMood? mood,
    Value<String?> note = const Value.absent(),
    Value<TrialStage?> stage = const Value.absent(),
    bool? endedTrial,
    Value<int?> intensity = const Value.absent(),
    Value<TimeAfterEating?> timeAfterEating = const Value.absent(),
  }) => CheckInRow(
    id: id ?? this.id,
    trialHistoryId: trialHistoryId.present
        ? trialHistoryId.value
        : this.trialHistoryId,
    timestamp: timestamp ?? this.timestamp,
    mood: mood ?? this.mood,
    note: note.present ? note.value : this.note,
    stage: stage.present ? stage.value : this.stage,
    endedTrial: endedTrial ?? this.endedTrial,
    intensity: intensity.present ? intensity.value : this.intensity,
    timeAfterEating: timeAfterEating.present
        ? timeAfterEating.value
        : this.timeAfterEating,
  );
  CheckInRow copyWithCompanion(CheckInsCompanion data) {
    return CheckInRow(
      id: data.id.present ? data.id.value : this.id,
      trialHistoryId: data.trialHistoryId.present
          ? data.trialHistoryId.value
          : this.trialHistoryId,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      mood: data.mood.present ? data.mood.value : this.mood,
      note: data.note.present ? data.note.value : this.note,
      stage: data.stage.present ? data.stage.value : this.stage,
      endedTrial: data.endedTrial.present
          ? data.endedTrial.value
          : this.endedTrial,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      timeAfterEating: data.timeAfterEating.present
          ? data.timeAfterEating.value
          : this.timeAfterEating,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CheckInRow(')
          ..write('id: $id, ')
          ..write('trialHistoryId: $trialHistoryId, ')
          ..write('timestamp: $timestamp, ')
          ..write('mood: $mood, ')
          ..write('note: $note, ')
          ..write('stage: $stage, ')
          ..write('endedTrial: $endedTrial, ')
          ..write('intensity: $intensity, ')
          ..write('timeAfterEating: $timeAfterEating')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    trialHistoryId,
    timestamp,
    mood,
    note,
    stage,
    endedTrial,
    intensity,
    timeAfterEating,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CheckInRow &&
          other.id == this.id &&
          other.trialHistoryId == this.trialHistoryId &&
          other.timestamp == this.timestamp &&
          other.mood == this.mood &&
          other.note == this.note &&
          other.stage == this.stage &&
          other.endedTrial == this.endedTrial &&
          other.intensity == this.intensity &&
          other.timeAfterEating == this.timeAfterEating);
}

class CheckInsCompanion extends UpdateCompanion<CheckInRow> {
  final Value<String> id;
  final Value<String?> trialHistoryId;
  final Value<DateTime> timestamp;
  final Value<CheckInMood> mood;
  final Value<String?> note;
  final Value<TrialStage?> stage;
  final Value<bool> endedTrial;
  final Value<int?> intensity;
  final Value<TimeAfterEating?> timeAfterEating;
  final Value<int> rowid;
  const CheckInsCompanion({
    this.id = const Value.absent(),
    this.trialHistoryId = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.mood = const Value.absent(),
    this.note = const Value.absent(),
    this.stage = const Value.absent(),
    this.endedTrial = const Value.absent(),
    this.intensity = const Value.absent(),
    this.timeAfterEating = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CheckInsCompanion.insert({
    required String id,
    this.trialHistoryId = const Value.absent(),
    required DateTime timestamp,
    required CheckInMood mood,
    this.note = const Value.absent(),
    this.stage = const Value.absent(),
    this.endedTrial = const Value.absent(),
    this.intensity = const Value.absent(),
    this.timeAfterEating = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       timestamp = Value(timestamp),
       mood = Value(mood);
  static Insertable<CheckInRow> custom({
    Expression<String>? id,
    Expression<String>? trialHistoryId,
    Expression<DateTime>? timestamp,
    Expression<String>? mood,
    Expression<String>? note,
    Expression<String>? stage,
    Expression<bool>? endedTrial,
    Expression<int>? intensity,
    Expression<String>? timeAfterEating,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trialHistoryId != null) 'trial_history_id': trialHistoryId,
      if (timestamp != null) 'timestamp': timestamp,
      if (mood != null) 'mood': mood,
      if (note != null) 'note': note,
      if (stage != null) 'stage': stage,
      if (endedTrial != null) 'ended_trial': endedTrial,
      if (intensity != null) 'intensity': intensity,
      if (timeAfterEating != null) 'time_after_eating': timeAfterEating,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CheckInsCompanion copyWith({
    Value<String>? id,
    Value<String?>? trialHistoryId,
    Value<DateTime>? timestamp,
    Value<CheckInMood>? mood,
    Value<String?>? note,
    Value<TrialStage?>? stage,
    Value<bool>? endedTrial,
    Value<int?>? intensity,
    Value<TimeAfterEating?>? timeAfterEating,
    Value<int>? rowid,
  }) {
    return CheckInsCompanion(
      id: id ?? this.id,
      trialHistoryId: trialHistoryId ?? this.trialHistoryId,
      timestamp: timestamp ?? this.timestamp,
      mood: mood ?? this.mood,
      note: note ?? this.note,
      stage: stage ?? this.stage,
      endedTrial: endedTrial ?? this.endedTrial,
      intensity: intensity ?? this.intensity,
      timeAfterEating: timeAfterEating ?? this.timeAfterEating,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (trialHistoryId.present) {
      map['trial_history_id'] = Variable<String>(trialHistoryId.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (mood.present) {
      map['mood'] = Variable<String>(
        $CheckInsTable.$convertermood.toSql(mood.value),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(
        $CheckInsTable.$converterstage.toSql(stage.value),
      );
    }
    if (endedTrial.present) {
      map['ended_trial'] = Variable<bool>(endedTrial.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<int>(intensity.value);
    }
    if (timeAfterEating.present) {
      map['time_after_eating'] = Variable<String>(
        $CheckInsTable.$convertertimeAfterEating.toSql(timeAfterEating.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CheckInsCompanion(')
          ..write('id: $id, ')
          ..write('trialHistoryId: $trialHistoryId, ')
          ..write('timestamp: $timestamp, ')
          ..write('mood: $mood, ')
          ..write('note: $note, ')
          ..write('stage: $stage, ')
          ..write('endedTrial: $endedTrial, ')
          ..write('intensity: $intensity, ')
          ..write('timeAfterEating: $timeAfterEating, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CheckInObservationTagsTable extends CheckInObservationTags
    with TableInfo<$CheckInObservationTagsTable, CheckInObservationTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CheckInObservationTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _checkInIdMeta = const VerificationMeta(
    'checkInId',
  );
  @override
  late final GeneratedColumn<String> checkInId = GeneratedColumn<String>(
    'check_in_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES check_ins (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [checkInId, tag];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'check_in_observation_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<CheckInObservationTag> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('check_in_id')) {
      context.handle(
        _checkInIdMeta,
        checkInId.isAcceptableOrUnknown(data['check_in_id']!, _checkInIdMeta),
      );
    } else if (isInserting) {
      context.missing(_checkInIdMeta);
    }
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    } else if (isInserting) {
      context.missing(_tagMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {checkInId, tag};
  @override
  CheckInObservationTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CheckInObservationTag(
      checkInId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}check_in_id'],
      )!,
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      )!,
    );
  }

  @override
  $CheckInObservationTagsTable createAlias(String alias) {
    return $CheckInObservationTagsTable(attachedDatabase, alias);
  }
}

class CheckInObservationTag extends DataClass
    implements Insertable<CheckInObservationTag> {
  final String checkInId;
  final String tag;
  const CheckInObservationTag({required this.checkInId, required this.tag});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['check_in_id'] = Variable<String>(checkInId);
    map['tag'] = Variable<String>(tag);
    return map;
  }

  CheckInObservationTagsCompanion toCompanion(bool nullToAbsent) {
    return CheckInObservationTagsCompanion(
      checkInId: Value(checkInId),
      tag: Value(tag),
    );
  }

  factory CheckInObservationTag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CheckInObservationTag(
      checkInId: serializer.fromJson<String>(json['checkInId']),
      tag: serializer.fromJson<String>(json['tag']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'checkInId': serializer.toJson<String>(checkInId),
      'tag': serializer.toJson<String>(tag),
    };
  }

  CheckInObservationTag copyWith({String? checkInId, String? tag}) =>
      CheckInObservationTag(
        checkInId: checkInId ?? this.checkInId,
        tag: tag ?? this.tag,
      );
  CheckInObservationTag copyWithCompanion(
    CheckInObservationTagsCompanion data,
  ) {
    return CheckInObservationTag(
      checkInId: data.checkInId.present ? data.checkInId.value : this.checkInId,
      tag: data.tag.present ? data.tag.value : this.tag,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CheckInObservationTag(')
          ..write('checkInId: $checkInId, ')
          ..write('tag: $tag')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(checkInId, tag);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CheckInObservationTag &&
          other.checkInId == this.checkInId &&
          other.tag == this.tag);
}

class CheckInObservationTagsCompanion
    extends UpdateCompanion<CheckInObservationTag> {
  final Value<String> checkInId;
  final Value<String> tag;
  final Value<int> rowid;
  const CheckInObservationTagsCompanion({
    this.checkInId = const Value.absent(),
    this.tag = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CheckInObservationTagsCompanion.insert({
    required String checkInId,
    required String tag,
    this.rowid = const Value.absent(),
  }) : checkInId = Value(checkInId),
       tag = Value(tag);
  static Insertable<CheckInObservationTag> custom({
    Expression<String>? checkInId,
    Expression<String>? tag,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (checkInId != null) 'check_in_id': checkInId,
      if (tag != null) 'tag': tag,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CheckInObservationTagsCompanion copyWith({
    Value<String>? checkInId,
    Value<String>? tag,
    Value<int>? rowid,
  }) {
    return CheckInObservationTagsCompanion(
      checkInId: checkInId ?? this.checkInId,
      tag: tag ?? this.tag,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (checkInId.present) {
      map['check_in_id'] = Variable<String>(checkInId.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CheckInObservationTagsCompanion(')
          ..write('checkInId: $checkInId, ')
          ..write('tag: $tag, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, SettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(Settings.singletonId),
  );
  static const VerificationMeta _developerModeMeta = const VerificationMeta(
    'developerMode',
  );
  @override
  late final GeneratedColumn<bool> developerMode = GeneratedColumn<bool>(
    'developer_mode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("developer_mode" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<AppThemeMode, String> themeMode =
      GeneratedColumn<String>(
        'theme_mode',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(AppThemeMode.system.name),
      ).withConverter<AppThemeMode>($SettingsTable.$converterthemeMode);
  static const VerificationMeta _largeTextMeta = const VerificationMeta(
    'largeText',
  );
  @override
  late final GeneratedColumn<bool> largeText = GeneratedColumn<bool>(
    'large_text',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("large_text" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reducedMotionMeta = const VerificationMeta(
    'reducedMotion',
  );
  @override
  late final GeneratedColumn<bool> reducedMotion = GeneratedColumn<bool>(
    'reduced_motion',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reduced_motion" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _highContrastMeta = const VerificationMeta(
    'highContrast',
  );
  @override
  late final GeneratedColumn<bool> highContrast = GeneratedColumn<bool>(
    'high_contrast',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("high_contrast" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasCompletedOnboardingMeta =
      const VerificationMeta('hasCompletedOnboarding');
  @override
  late final GeneratedColumn<bool> hasCompletedOnboarding =
      GeneratedColumn<bool>(
        'has_completed_onboarding',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_completed_onboarding" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _hasSeenNotificationPrimerMeta =
      const VerificationMeta('hasSeenNotificationPrimer');
  @override
  late final GeneratedColumn<bool> hasSeenNotificationPrimer =
      GeneratedColumn<bool>(
        'has_seen_notification_primer',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_seen_notification_primer" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _hasRequestedNotificationPermissionMeta =
      const VerificationMeta('hasRequestedNotificationPermission');
  @override
  late final GeneratedColumn<bool> hasRequestedNotificationPermission =
      GeneratedColumn<bool>(
        'has_requested_notification_permission',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_requested_notification_permission" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _hasAcceptedLegalTermsMeta =
      const VerificationMeta('hasAcceptedLegalTerms');
  @override
  late final GeneratedColumn<bool> hasAcceptedLegalTerms =
      GeneratedColumn<bool>(
        'has_accepted_legal_terms',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_accepted_legal_terms" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _hasConfirmedAgeMeta = const VerificationMeta(
    'hasConfirmedAge',
  );
  @override
  late final GeneratedColumn<bool> hasConfirmedAge = GeneratedColumn<bool>(
    'has_confirmed_age',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_confirmed_age" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasAcknowledgedDeveloperModeWarningMeta =
      const VerificationMeta('hasAcknowledgedDeveloperModeWarning');
  @override
  late final GeneratedColumn<bool> hasAcknowledgedDeveloperModeWarning =
      GeneratedColumn<bool>(
        'has_acknowledged_developer_mode_warning',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_acknowledged_developer_mode_warning" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _legalTermsAcceptedAtMillisMeta =
      const VerificationMeta('legalTermsAcceptedAtMillis');
  @override
  late final GeneratedColumn<int> legalTermsAcceptedAtMillis =
      GeneratedColumn<int>(
        'legal_terms_accepted_at_millis',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _legalTermsAcceptedVersionMeta =
      const VerificationMeta('legalTermsAcceptedVersion');
  @override
  late final GeneratedColumn<int> legalTermsAcceptedVersion =
      GeneratedColumn<int>(
        'legal_terms_accepted_version',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    developerMode,
    themeMode,
    largeText,
    reducedMotion,
    highContrast,
    hasCompletedOnboarding,
    hasSeenNotificationPrimer,
    hasRequestedNotificationPermission,
    hasAcceptedLegalTerms,
    hasConfirmedAge,
    hasAcknowledgedDeveloperModeWarning,
    legalTermsAcceptedAtMillis,
    legalTermsAcceptedVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('developer_mode')) {
      context.handle(
        _developerModeMeta,
        developerMode.isAcceptableOrUnknown(
          data['developer_mode']!,
          _developerModeMeta,
        ),
      );
    }
    if (data.containsKey('large_text')) {
      context.handle(
        _largeTextMeta,
        largeText.isAcceptableOrUnknown(data['large_text']!, _largeTextMeta),
      );
    }
    if (data.containsKey('reduced_motion')) {
      context.handle(
        _reducedMotionMeta,
        reducedMotion.isAcceptableOrUnknown(
          data['reduced_motion']!,
          _reducedMotionMeta,
        ),
      );
    }
    if (data.containsKey('high_contrast')) {
      context.handle(
        _highContrastMeta,
        highContrast.isAcceptableOrUnknown(
          data['high_contrast']!,
          _highContrastMeta,
        ),
      );
    }
    if (data.containsKey('has_completed_onboarding')) {
      context.handle(
        _hasCompletedOnboardingMeta,
        hasCompletedOnboarding.isAcceptableOrUnknown(
          data['has_completed_onboarding']!,
          _hasCompletedOnboardingMeta,
        ),
      );
    }
    if (data.containsKey('has_seen_notification_primer')) {
      context.handle(
        _hasSeenNotificationPrimerMeta,
        hasSeenNotificationPrimer.isAcceptableOrUnknown(
          data['has_seen_notification_primer']!,
          _hasSeenNotificationPrimerMeta,
        ),
      );
    }
    if (data.containsKey('has_requested_notification_permission')) {
      context.handle(
        _hasRequestedNotificationPermissionMeta,
        hasRequestedNotificationPermission.isAcceptableOrUnknown(
          data['has_requested_notification_permission']!,
          _hasRequestedNotificationPermissionMeta,
        ),
      );
    }
    if (data.containsKey('has_accepted_legal_terms')) {
      context.handle(
        _hasAcceptedLegalTermsMeta,
        hasAcceptedLegalTerms.isAcceptableOrUnknown(
          data['has_accepted_legal_terms']!,
          _hasAcceptedLegalTermsMeta,
        ),
      );
    }
    if (data.containsKey('has_confirmed_age')) {
      context.handle(
        _hasConfirmedAgeMeta,
        hasConfirmedAge.isAcceptableOrUnknown(
          data['has_confirmed_age']!,
          _hasConfirmedAgeMeta,
        ),
      );
    }
    if (data.containsKey('has_acknowledged_developer_mode_warning')) {
      context.handle(
        _hasAcknowledgedDeveloperModeWarningMeta,
        hasAcknowledgedDeveloperModeWarning.isAcceptableOrUnknown(
          data['has_acknowledged_developer_mode_warning']!,
          _hasAcknowledgedDeveloperModeWarningMeta,
        ),
      );
    }
    if (data.containsKey('legal_terms_accepted_at_millis')) {
      context.handle(
        _legalTermsAcceptedAtMillisMeta,
        legalTermsAcceptedAtMillis.isAcceptableOrUnknown(
          data['legal_terms_accepted_at_millis']!,
          _legalTermsAcceptedAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('legal_terms_accepted_version')) {
      context.handle(
        _legalTermsAcceptedVersionMeta,
        legalTermsAcceptedVersion.isAcceptableOrUnknown(
          data['legal_terms_accepted_version']!,
          _legalTermsAcceptedVersionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      developerMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}developer_mode'],
      )!,
      themeMode: $SettingsTable.$converterthemeMode.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}theme_mode'],
        )!,
      ),
      largeText: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}large_text'],
      )!,
      reducedMotion: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reduced_motion'],
      )!,
      highContrast: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}high_contrast'],
      )!,
      hasCompletedOnboarding: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_completed_onboarding'],
      )!,
      hasSeenNotificationPrimer: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_seen_notification_primer'],
      )!,
      hasRequestedNotificationPermission: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_requested_notification_permission'],
      )!,
      hasAcceptedLegalTerms: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_accepted_legal_terms'],
      )!,
      hasConfirmedAge: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_confirmed_age'],
      )!,
      hasAcknowledgedDeveloperModeWarning: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_acknowledged_developer_mode_warning'],
      )!,
      legalTermsAcceptedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}legal_terms_accepted_at_millis'],
      ),
      legalTermsAcceptedVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}legal_terms_accepted_version'],
      ),
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AppThemeMode, String, String> $converterthemeMode =
      EnumNameConverter(AppThemeMode.values);
}

class SettingsRow extends DataClass implements Insertable<SettingsRow> {
  final int id;
  final bool developerMode;
  final AppThemeMode themeMode;
  final bool largeText;
  final bool reducedMotion;
  final bool highContrast;
  final bool hasCompletedOnboarding;
  final bool hasSeenNotificationPrimer;
  final bool hasRequestedNotificationPermission;
  final bool hasAcceptedLegalTerms;

  /// Only the age-gate outcome is stored, never the birthdate.
  final bool hasConfirmedAge;
  final bool hasAcknowledgedDeveloperModeWarning;

  /// UTC epoch milliseconds when consent was given; null until then.
  final int? legalTermsAcceptedAtMillis;
  final int? legalTermsAcceptedVersion;
  const SettingsRow({
    required this.id,
    required this.developerMode,
    required this.themeMode,
    required this.largeText,
    required this.reducedMotion,
    required this.highContrast,
    required this.hasCompletedOnboarding,
    required this.hasSeenNotificationPrimer,
    required this.hasRequestedNotificationPermission,
    required this.hasAcceptedLegalTerms,
    required this.hasConfirmedAge,
    required this.hasAcknowledgedDeveloperModeWarning,
    this.legalTermsAcceptedAtMillis,
    this.legalTermsAcceptedVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['developer_mode'] = Variable<bool>(developerMode);
    {
      map['theme_mode'] = Variable<String>(
        $SettingsTable.$converterthemeMode.toSql(themeMode),
      );
    }
    map['large_text'] = Variable<bool>(largeText);
    map['reduced_motion'] = Variable<bool>(reducedMotion);
    map['high_contrast'] = Variable<bool>(highContrast);
    map['has_completed_onboarding'] = Variable<bool>(hasCompletedOnboarding);
    map['has_seen_notification_primer'] = Variable<bool>(
      hasSeenNotificationPrimer,
    );
    map['has_requested_notification_permission'] = Variable<bool>(
      hasRequestedNotificationPermission,
    );
    map['has_accepted_legal_terms'] = Variable<bool>(hasAcceptedLegalTerms);
    map['has_confirmed_age'] = Variable<bool>(hasConfirmedAge);
    map['has_acknowledged_developer_mode_warning'] = Variable<bool>(
      hasAcknowledgedDeveloperModeWarning,
    );
    if (!nullToAbsent || legalTermsAcceptedAtMillis != null) {
      map['legal_terms_accepted_at_millis'] = Variable<int>(
        legalTermsAcceptedAtMillis,
      );
    }
    if (!nullToAbsent || legalTermsAcceptedVersion != null) {
      map['legal_terms_accepted_version'] = Variable<int>(
        legalTermsAcceptedVersion,
      );
    }
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      id: Value(id),
      developerMode: Value(developerMode),
      themeMode: Value(themeMode),
      largeText: Value(largeText),
      reducedMotion: Value(reducedMotion),
      highContrast: Value(highContrast),
      hasCompletedOnboarding: Value(hasCompletedOnboarding),
      hasSeenNotificationPrimer: Value(hasSeenNotificationPrimer),
      hasRequestedNotificationPermission: Value(
        hasRequestedNotificationPermission,
      ),
      hasAcceptedLegalTerms: Value(hasAcceptedLegalTerms),
      hasConfirmedAge: Value(hasConfirmedAge),
      hasAcknowledgedDeveloperModeWarning: Value(
        hasAcknowledgedDeveloperModeWarning,
      ),
      legalTermsAcceptedAtMillis:
          legalTermsAcceptedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(legalTermsAcceptedAtMillis),
      legalTermsAcceptedVersion:
          legalTermsAcceptedVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(legalTermsAcceptedVersion),
    );
  }

  factory SettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsRow(
      id: serializer.fromJson<int>(json['id']),
      developerMode: serializer.fromJson<bool>(json['developerMode']),
      themeMode: $SettingsTable.$converterthemeMode.fromJson(
        serializer.fromJson<String>(json['themeMode']),
      ),
      largeText: serializer.fromJson<bool>(json['largeText']),
      reducedMotion: serializer.fromJson<bool>(json['reducedMotion']),
      highContrast: serializer.fromJson<bool>(json['highContrast']),
      hasCompletedOnboarding: serializer.fromJson<bool>(
        json['hasCompletedOnboarding'],
      ),
      hasSeenNotificationPrimer: serializer.fromJson<bool>(
        json['hasSeenNotificationPrimer'],
      ),
      hasRequestedNotificationPermission: serializer.fromJson<bool>(
        json['hasRequestedNotificationPermission'],
      ),
      hasAcceptedLegalTerms: serializer.fromJson<bool>(
        json['hasAcceptedLegalTerms'],
      ),
      hasConfirmedAge: serializer.fromJson<bool>(json['hasConfirmedAge']),
      hasAcknowledgedDeveloperModeWarning: serializer.fromJson<bool>(
        json['hasAcknowledgedDeveloperModeWarning'],
      ),
      legalTermsAcceptedAtMillis: serializer.fromJson<int?>(
        json['legalTermsAcceptedAtMillis'],
      ),
      legalTermsAcceptedVersion: serializer.fromJson<int?>(
        json['legalTermsAcceptedVersion'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'developerMode': serializer.toJson<bool>(developerMode),
      'themeMode': serializer.toJson<String>(
        $SettingsTable.$converterthemeMode.toJson(themeMode),
      ),
      'largeText': serializer.toJson<bool>(largeText),
      'reducedMotion': serializer.toJson<bool>(reducedMotion),
      'highContrast': serializer.toJson<bool>(highContrast),
      'hasCompletedOnboarding': serializer.toJson<bool>(hasCompletedOnboarding),
      'hasSeenNotificationPrimer': serializer.toJson<bool>(
        hasSeenNotificationPrimer,
      ),
      'hasRequestedNotificationPermission': serializer.toJson<bool>(
        hasRequestedNotificationPermission,
      ),
      'hasAcceptedLegalTerms': serializer.toJson<bool>(hasAcceptedLegalTerms),
      'hasConfirmedAge': serializer.toJson<bool>(hasConfirmedAge),
      'hasAcknowledgedDeveloperModeWarning': serializer.toJson<bool>(
        hasAcknowledgedDeveloperModeWarning,
      ),
      'legalTermsAcceptedAtMillis': serializer.toJson<int?>(
        legalTermsAcceptedAtMillis,
      ),
      'legalTermsAcceptedVersion': serializer.toJson<int?>(
        legalTermsAcceptedVersion,
      ),
    };
  }

  SettingsRow copyWith({
    int? id,
    bool? developerMode,
    AppThemeMode? themeMode,
    bool? largeText,
    bool? reducedMotion,
    bool? highContrast,
    bool? hasCompletedOnboarding,
    bool? hasSeenNotificationPrimer,
    bool? hasRequestedNotificationPermission,
    bool? hasAcceptedLegalTerms,
    bool? hasConfirmedAge,
    bool? hasAcknowledgedDeveloperModeWarning,
    Value<int?> legalTermsAcceptedAtMillis = const Value.absent(),
    Value<int?> legalTermsAcceptedVersion = const Value.absent(),
  }) => SettingsRow(
    id: id ?? this.id,
    developerMode: developerMode ?? this.developerMode,
    themeMode: themeMode ?? this.themeMode,
    largeText: largeText ?? this.largeText,
    reducedMotion: reducedMotion ?? this.reducedMotion,
    highContrast: highContrast ?? this.highContrast,
    hasCompletedOnboarding:
        hasCompletedOnboarding ?? this.hasCompletedOnboarding,
    hasSeenNotificationPrimer:
        hasSeenNotificationPrimer ?? this.hasSeenNotificationPrimer,
    hasRequestedNotificationPermission:
        hasRequestedNotificationPermission ??
        this.hasRequestedNotificationPermission,
    hasAcceptedLegalTerms: hasAcceptedLegalTerms ?? this.hasAcceptedLegalTerms,
    hasConfirmedAge: hasConfirmedAge ?? this.hasConfirmedAge,
    hasAcknowledgedDeveloperModeWarning:
        hasAcknowledgedDeveloperModeWarning ??
        this.hasAcknowledgedDeveloperModeWarning,
    legalTermsAcceptedAtMillis: legalTermsAcceptedAtMillis.present
        ? legalTermsAcceptedAtMillis.value
        : this.legalTermsAcceptedAtMillis,
    legalTermsAcceptedVersion: legalTermsAcceptedVersion.present
        ? legalTermsAcceptedVersion.value
        : this.legalTermsAcceptedVersion,
  );
  SettingsRow copyWithCompanion(SettingsCompanion data) {
    return SettingsRow(
      id: data.id.present ? data.id.value : this.id,
      developerMode: data.developerMode.present
          ? data.developerMode.value
          : this.developerMode,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      largeText: data.largeText.present ? data.largeText.value : this.largeText,
      reducedMotion: data.reducedMotion.present
          ? data.reducedMotion.value
          : this.reducedMotion,
      highContrast: data.highContrast.present
          ? data.highContrast.value
          : this.highContrast,
      hasCompletedOnboarding: data.hasCompletedOnboarding.present
          ? data.hasCompletedOnboarding.value
          : this.hasCompletedOnboarding,
      hasSeenNotificationPrimer: data.hasSeenNotificationPrimer.present
          ? data.hasSeenNotificationPrimer.value
          : this.hasSeenNotificationPrimer,
      hasRequestedNotificationPermission:
          data.hasRequestedNotificationPermission.present
          ? data.hasRequestedNotificationPermission.value
          : this.hasRequestedNotificationPermission,
      hasAcceptedLegalTerms: data.hasAcceptedLegalTerms.present
          ? data.hasAcceptedLegalTerms.value
          : this.hasAcceptedLegalTerms,
      hasConfirmedAge: data.hasConfirmedAge.present
          ? data.hasConfirmedAge.value
          : this.hasConfirmedAge,
      hasAcknowledgedDeveloperModeWarning:
          data.hasAcknowledgedDeveloperModeWarning.present
          ? data.hasAcknowledgedDeveloperModeWarning.value
          : this.hasAcknowledgedDeveloperModeWarning,
      legalTermsAcceptedAtMillis: data.legalTermsAcceptedAtMillis.present
          ? data.legalTermsAcceptedAtMillis.value
          : this.legalTermsAcceptedAtMillis,
      legalTermsAcceptedVersion: data.legalTermsAcceptedVersion.present
          ? data.legalTermsAcceptedVersion.value
          : this.legalTermsAcceptedVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsRow(')
          ..write('id: $id, ')
          ..write('developerMode: $developerMode, ')
          ..write('themeMode: $themeMode, ')
          ..write('largeText: $largeText, ')
          ..write('reducedMotion: $reducedMotion, ')
          ..write('highContrast: $highContrast, ')
          ..write('hasCompletedOnboarding: $hasCompletedOnboarding, ')
          ..write('hasSeenNotificationPrimer: $hasSeenNotificationPrimer, ')
          ..write(
            'hasRequestedNotificationPermission: $hasRequestedNotificationPermission, ',
          )
          ..write('hasAcceptedLegalTerms: $hasAcceptedLegalTerms, ')
          ..write('hasConfirmedAge: $hasConfirmedAge, ')
          ..write(
            'hasAcknowledgedDeveloperModeWarning: $hasAcknowledgedDeveloperModeWarning, ',
          )
          ..write('legalTermsAcceptedAtMillis: $legalTermsAcceptedAtMillis, ')
          ..write('legalTermsAcceptedVersion: $legalTermsAcceptedVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    developerMode,
    themeMode,
    largeText,
    reducedMotion,
    highContrast,
    hasCompletedOnboarding,
    hasSeenNotificationPrimer,
    hasRequestedNotificationPermission,
    hasAcceptedLegalTerms,
    hasConfirmedAge,
    hasAcknowledgedDeveloperModeWarning,
    legalTermsAcceptedAtMillis,
    legalTermsAcceptedVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsRow &&
          other.id == this.id &&
          other.developerMode == this.developerMode &&
          other.themeMode == this.themeMode &&
          other.largeText == this.largeText &&
          other.reducedMotion == this.reducedMotion &&
          other.highContrast == this.highContrast &&
          other.hasCompletedOnboarding == this.hasCompletedOnboarding &&
          other.hasSeenNotificationPrimer == this.hasSeenNotificationPrimer &&
          other.hasRequestedNotificationPermission ==
              this.hasRequestedNotificationPermission &&
          other.hasAcceptedLegalTerms == this.hasAcceptedLegalTerms &&
          other.hasConfirmedAge == this.hasConfirmedAge &&
          other.hasAcknowledgedDeveloperModeWarning ==
              this.hasAcknowledgedDeveloperModeWarning &&
          other.legalTermsAcceptedAtMillis == this.legalTermsAcceptedAtMillis &&
          other.legalTermsAcceptedVersion == this.legalTermsAcceptedVersion);
}

class SettingsCompanion extends UpdateCompanion<SettingsRow> {
  final Value<int> id;
  final Value<bool> developerMode;
  final Value<AppThemeMode> themeMode;
  final Value<bool> largeText;
  final Value<bool> reducedMotion;
  final Value<bool> highContrast;
  final Value<bool> hasCompletedOnboarding;
  final Value<bool> hasSeenNotificationPrimer;
  final Value<bool> hasRequestedNotificationPermission;
  final Value<bool> hasAcceptedLegalTerms;
  final Value<bool> hasConfirmedAge;
  final Value<bool> hasAcknowledgedDeveloperModeWarning;
  final Value<int?> legalTermsAcceptedAtMillis;
  final Value<int?> legalTermsAcceptedVersion;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.developerMode = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.largeText = const Value.absent(),
    this.reducedMotion = const Value.absent(),
    this.highContrast = const Value.absent(),
    this.hasCompletedOnboarding = const Value.absent(),
    this.hasSeenNotificationPrimer = const Value.absent(),
    this.hasRequestedNotificationPermission = const Value.absent(),
    this.hasAcceptedLegalTerms = const Value.absent(),
    this.hasConfirmedAge = const Value.absent(),
    this.hasAcknowledgedDeveloperModeWarning = const Value.absent(),
    this.legalTermsAcceptedAtMillis = const Value.absent(),
    this.legalTermsAcceptedVersion = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    this.developerMode = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.largeText = const Value.absent(),
    this.reducedMotion = const Value.absent(),
    this.highContrast = const Value.absent(),
    this.hasCompletedOnboarding = const Value.absent(),
    this.hasSeenNotificationPrimer = const Value.absent(),
    this.hasRequestedNotificationPermission = const Value.absent(),
    this.hasAcceptedLegalTerms = const Value.absent(),
    this.hasConfirmedAge = const Value.absent(),
    this.hasAcknowledgedDeveloperModeWarning = const Value.absent(),
    this.legalTermsAcceptedAtMillis = const Value.absent(),
    this.legalTermsAcceptedVersion = const Value.absent(),
  });
  static Insertable<SettingsRow> custom({
    Expression<int>? id,
    Expression<bool>? developerMode,
    Expression<String>? themeMode,
    Expression<bool>? largeText,
    Expression<bool>? reducedMotion,
    Expression<bool>? highContrast,
    Expression<bool>? hasCompletedOnboarding,
    Expression<bool>? hasSeenNotificationPrimer,
    Expression<bool>? hasRequestedNotificationPermission,
    Expression<bool>? hasAcceptedLegalTerms,
    Expression<bool>? hasConfirmedAge,
    Expression<bool>? hasAcknowledgedDeveloperModeWarning,
    Expression<int>? legalTermsAcceptedAtMillis,
    Expression<int>? legalTermsAcceptedVersion,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (developerMode != null) 'developer_mode': developerMode,
      if (themeMode != null) 'theme_mode': themeMode,
      if (largeText != null) 'large_text': largeText,
      if (reducedMotion != null) 'reduced_motion': reducedMotion,
      if (highContrast != null) 'high_contrast': highContrast,
      if (hasCompletedOnboarding != null)
        'has_completed_onboarding': hasCompletedOnboarding,
      if (hasSeenNotificationPrimer != null)
        'has_seen_notification_primer': hasSeenNotificationPrimer,
      if (hasRequestedNotificationPermission != null)
        'has_requested_notification_permission':
            hasRequestedNotificationPermission,
      if (hasAcceptedLegalTerms != null)
        'has_accepted_legal_terms': hasAcceptedLegalTerms,
      if (hasConfirmedAge != null) 'has_confirmed_age': hasConfirmedAge,
      if (hasAcknowledgedDeveloperModeWarning != null)
        'has_acknowledged_developer_mode_warning':
            hasAcknowledgedDeveloperModeWarning,
      if (legalTermsAcceptedAtMillis != null)
        'legal_terms_accepted_at_millis': legalTermsAcceptedAtMillis,
      if (legalTermsAcceptedVersion != null)
        'legal_terms_accepted_version': legalTermsAcceptedVersion,
    });
  }

  SettingsCompanion copyWith({
    Value<int>? id,
    Value<bool>? developerMode,
    Value<AppThemeMode>? themeMode,
    Value<bool>? largeText,
    Value<bool>? reducedMotion,
    Value<bool>? highContrast,
    Value<bool>? hasCompletedOnboarding,
    Value<bool>? hasSeenNotificationPrimer,
    Value<bool>? hasRequestedNotificationPermission,
    Value<bool>? hasAcceptedLegalTerms,
    Value<bool>? hasConfirmedAge,
    Value<bool>? hasAcknowledgedDeveloperModeWarning,
    Value<int?>? legalTermsAcceptedAtMillis,
    Value<int?>? legalTermsAcceptedVersion,
  }) {
    return SettingsCompanion(
      id: id ?? this.id,
      developerMode: developerMode ?? this.developerMode,
      themeMode: themeMode ?? this.themeMode,
      largeText: largeText ?? this.largeText,
      reducedMotion: reducedMotion ?? this.reducedMotion,
      highContrast: highContrast ?? this.highContrast,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      hasSeenNotificationPrimer:
          hasSeenNotificationPrimer ?? this.hasSeenNotificationPrimer,
      hasRequestedNotificationPermission:
          hasRequestedNotificationPermission ??
          this.hasRequestedNotificationPermission,
      hasAcceptedLegalTerms:
          hasAcceptedLegalTerms ?? this.hasAcceptedLegalTerms,
      hasConfirmedAge: hasConfirmedAge ?? this.hasConfirmedAge,
      hasAcknowledgedDeveloperModeWarning:
          hasAcknowledgedDeveloperModeWarning ??
          this.hasAcknowledgedDeveloperModeWarning,
      legalTermsAcceptedAtMillis:
          legalTermsAcceptedAtMillis ?? this.legalTermsAcceptedAtMillis,
      legalTermsAcceptedVersion:
          legalTermsAcceptedVersion ?? this.legalTermsAcceptedVersion,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (developerMode.present) {
      map['developer_mode'] = Variable<bool>(developerMode.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(
        $SettingsTable.$converterthemeMode.toSql(themeMode.value),
      );
    }
    if (largeText.present) {
      map['large_text'] = Variable<bool>(largeText.value);
    }
    if (reducedMotion.present) {
      map['reduced_motion'] = Variable<bool>(reducedMotion.value);
    }
    if (highContrast.present) {
      map['high_contrast'] = Variable<bool>(highContrast.value);
    }
    if (hasCompletedOnboarding.present) {
      map['has_completed_onboarding'] = Variable<bool>(
        hasCompletedOnboarding.value,
      );
    }
    if (hasSeenNotificationPrimer.present) {
      map['has_seen_notification_primer'] = Variable<bool>(
        hasSeenNotificationPrimer.value,
      );
    }
    if (hasRequestedNotificationPermission.present) {
      map['has_requested_notification_permission'] = Variable<bool>(
        hasRequestedNotificationPermission.value,
      );
    }
    if (hasAcceptedLegalTerms.present) {
      map['has_accepted_legal_terms'] = Variable<bool>(
        hasAcceptedLegalTerms.value,
      );
    }
    if (hasConfirmedAge.present) {
      map['has_confirmed_age'] = Variable<bool>(hasConfirmedAge.value);
    }
    if (hasAcknowledgedDeveloperModeWarning.present) {
      map['has_acknowledged_developer_mode_warning'] = Variable<bool>(
        hasAcknowledgedDeveloperModeWarning.value,
      );
    }
    if (legalTermsAcceptedAtMillis.present) {
      map['legal_terms_accepted_at_millis'] = Variable<int>(
        legalTermsAcceptedAtMillis.value,
      );
    }
    if (legalTermsAcceptedVersion.present) {
      map['legal_terms_accepted_version'] = Variable<int>(
        legalTermsAcceptedVersion.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('developerMode: $developerMode, ')
          ..write('themeMode: $themeMode, ')
          ..write('largeText: $largeText, ')
          ..write('reducedMotion: $reducedMotion, ')
          ..write('highContrast: $highContrast, ')
          ..write('hasCompletedOnboarding: $hasCompletedOnboarding, ')
          ..write('hasSeenNotificationPrimer: $hasSeenNotificationPrimer, ')
          ..write(
            'hasRequestedNotificationPermission: $hasRequestedNotificationPermission, ',
          )
          ..write('hasAcceptedLegalTerms: $hasAcceptedLegalTerms, ')
          ..write('hasConfirmedAge: $hasConfirmedAge, ')
          ..write(
            'hasAcknowledgedDeveloperModeWarning: $hasAcknowledgedDeveloperModeWarning, ',
          )
          ..write('legalTermsAcceptedAtMillis: $legalTermsAcceptedAtMillis, ')
          ..write('legalTermsAcceptedVersion: $legalTermsAcceptedVersion')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FoodCategoriesTable foodCategories = $FoodCategoriesTable(this);
  late final $FoodsTable foods = $FoodsTable(this);
  late final $ActiveTrialTableTable activeTrialTable = $ActiveTrialTableTable(
    this,
  );
  late final $TrialHistoryTableTable trialHistoryTable =
      $TrialHistoryTableTable(this);
  late final $CheckInsTable checkIns = $CheckInsTable(this);
  late final $CheckInObservationTagsTable checkInObservationTags =
      $CheckInObservationTagsTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final FoodDao foodDao = FoodDao(this as AppDatabase);
  late final TrialHistoryDao trialHistoryDao = TrialHistoryDao(
    this as AppDatabase,
  );
  late final ActiveTrialDao activeTrialDao = ActiveTrialDao(
    this as AppDatabase,
  );
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    foodCategories,
    foods,
    activeTrialTable,
    trialHistoryTable,
    checkIns,
    checkInObservationTags,
    settings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trial_history_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('check_ins', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'check_ins',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('check_in_observation_tags', kind: UpdateKind.delete),
      ],
    ),
  ]);
}

typedef $$FoodCategoriesTableCreateCompanionBuilder =
    FoodCategoriesCompanion Function({
      required String id,
      required String name,
      Value<int> rowid,
    });
typedef $$FoodCategoriesTableUpdateCompanionBuilder =
    FoodCategoriesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> rowid,
    });

final class $$FoodCategoriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $FoodCategoriesTable, FoodCategoryRow> {
  $$FoodCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$FoodsTable, List<FoodRow>> _foodsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.foods,
    aliasName: 'food_categories__id__foods__category_id',
  );

  $$FoodsTableProcessedTableManager get foodsRefs {
    final manager = $$FoodsTableTableManager(
      $_db,
      $_db.foods,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_foodsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FoodCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $FoodCategoriesTable> {
  $$FoodCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> foodsRefs(
    Expression<bool> Function($$FoodsTableFilterComposer f) f,
  ) {
    final $$FoodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableFilterComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodCategoriesTable> {
  $$FoodCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodCategoriesTable> {
  $$FoodCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> foodsRefs<T extends Object>(
    Expression<T> Function($$FoodsTableAnnotationComposer a) f,
  ) {
    final $$FoodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableAnnotationComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodCategoriesTable,
          FoodCategoryRow,
          $$FoodCategoriesTableFilterComposer,
          $$FoodCategoriesTableOrderingComposer,
          $$FoodCategoriesTableAnnotationComposer,
          $$FoodCategoriesTableCreateCompanionBuilder,
          $$FoodCategoriesTableUpdateCompanionBuilder,
          (FoodCategoryRow, $$FoodCategoriesTableReferences),
          FoodCategoryRow,
          PrefetchHooks Function({bool foodsRefs})
        > {
  $$FoodCategoriesTableTableManager(
    _$AppDatabase db,
    $FoodCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => FoodCategoriesCompanion(id: id, name: name, rowid: rowid),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<int> rowid = const Value.absent(),
              }) => FoodCategoriesCompanion.insert(
                id: id,
                name: name,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoodCategoriesTable, FoodCategoryRow>(table),
                  $$FoodCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({foodsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (foodsRefs) db.foods],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (foodsRefs)
                    await $_getPrefetchedDataByColumns<
                      FoodCategoryRow,
                      $FoodCategoriesTable,
                      FoodRow,
                      $FoodsTable
                    >(
                      currentTable: table,
                      referencedTable: $$FoodCategoriesTableReferences
                          ._foodsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$FoodCategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).foodsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'category_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$FoodCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodCategoriesTable,
      FoodCategoryRow,
      $$FoodCategoriesTableFilterComposer,
      $$FoodCategoriesTableOrderingComposer,
      $$FoodCategoriesTableAnnotationComposer,
      $$FoodCategoriesTableCreateCompanionBuilder,
      $$FoodCategoriesTableUpdateCompanionBuilder,
      (FoodCategoryRow, $$FoodCategoriesTableReferences),
      FoodCategoryRow,
      PrefetchHooks Function({bool foodsRefs})
    >;
typedef $$FoodsTableCreateCompanionBuilder = FoodsCompanion Function({
  required String id,
  required String name,
  required String categoryId,
  required FoodStatus status,
  Value<int> rowid,
});
typedef $$FoodsTableUpdateCompanionBuilder = FoodsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> categoryId,
  Value<FoodStatus> status,
  Value<int> rowid,
});

final class $$FoodsTableReferences
    extends BaseReferences<_$AppDatabase, $FoodsTable, FoodRow> {
  $$FoodsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FoodCategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.foodCategories.createAlias('foods__category_id__food_categories__id');

  $$FoodCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<String>('category_id')!;

    final manager = $$FoodCategoriesTableTableManager(
      $_db,
      $_db.foodCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FoodsTableFilterComposer extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FoodStatus, FoodStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$FoodCategoriesTableFilterComposer get categoryId {
    final $$FoodCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.foodCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.foodCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$FoodCategoriesTableOrderingComposer get categoryId {
    final $$FoodCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.foodCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.foodCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FoodStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$FoodCategoriesTableAnnotationComposer get categoryId {
    final $$FoodCategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.foodCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.foodCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodsTable,
          FoodRow,
          $$FoodsTableFilterComposer,
          $$FoodsTableOrderingComposer,
          $$FoodsTableAnnotationComposer,
          $$FoodsTableCreateCompanionBuilder,
          $$FoodsTableUpdateCompanionBuilder,
          (FoodRow, $$FoodsTableReferences),
          FoodRow,
          PrefetchHooks Function({bool categoryId})
        > {
  $$FoodsTableTableManager(_$AppDatabase db, $FoodsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> categoryId = const Value.absent(),
                Value<FoodStatus> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodsCompanion(
                id: id,
                name: name,
                categoryId: categoryId,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String categoryId,
                required FoodStatus status,
                Value<int> rowid = const Value.absent(),
              }) => FoodsCompanion.insert(
                id: id,
                name: name,
                categoryId: categoryId,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoodsTable, FoodRow>(table),
                  $$FoodsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (categoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.categoryId,
                        referencedTable: $$FoodsTableReferences
                            ._categoryIdTable(db),
                        referencedColumn: $$FoodsTableReferences
                            ._categoryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FoodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodsTable,
      FoodRow,
      $$FoodsTableFilterComposer,
      $$FoodsTableOrderingComposer,
      $$FoodsTableAnnotationComposer,
      $$FoodsTableCreateCompanionBuilder,
      $$FoodsTableUpdateCompanionBuilder,
      (FoodRow, $$FoodsTableReferences),
      FoodRow,
      PrefetchHooks Function({bool categoryId})
    >;
typedef $$ActiveTrialTableTableCreateCompanionBuilder =
    ActiveTrialTableCompanion Function({
      Value<int> id,
      required String foodId,
      required DateTime trialStartedAt,
      required TrialStage stage,
      required DateTime stageStartedAt,
      required int stageDurationMillis,
      required bool stageComplete,
      required bool timerStarted,
      Value<DateTime?> fiveDayWindowStartedAt,
    });
typedef $$ActiveTrialTableTableUpdateCompanionBuilder =
    ActiveTrialTableCompanion Function({
      Value<int> id,
      Value<String> foodId,
      Value<DateTime> trialStartedAt,
      Value<TrialStage> stage,
      Value<DateTime> stageStartedAt,
      Value<int> stageDurationMillis,
      Value<bool> stageComplete,
      Value<bool> timerStarted,
      Value<DateTime?> fiveDayWindowStartedAt,
    });

class $$ActiveTrialTableTableFilterComposer
    extends Composer<_$AppDatabase, $ActiveTrialTableTable> {
  $$ActiveTrialTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get trialStartedAt => $composableBuilder(
    column: $table.trialStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TrialStage, TrialStage, String> get stage =>
      $composableBuilder(
        column: $table.stage,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get stageStartedAt => $composableBuilder(
    column: $table.stageStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stageDurationMillis => $composableBuilder(
    column: $table.stageDurationMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get stageComplete => $composableBuilder(
    column: $table.stageComplete,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get timerStarted => $composableBuilder(
    column: $table.timerStarted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fiveDayWindowStartedAt => $composableBuilder(
    column: $table.fiveDayWindowStartedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ActiveTrialTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ActiveTrialTableTable> {
  $$ActiveTrialTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get trialStartedAt => $composableBuilder(
    column: $table.trialStartedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get stageStartedAt => $composableBuilder(
    column: $table.stageStartedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stageDurationMillis => $composableBuilder(
    column: $table.stageDurationMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get stageComplete => $composableBuilder(
    column: $table.stageComplete,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get timerStarted => $composableBuilder(
    column: $table.timerStarted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fiveDayWindowStartedAt => $composableBuilder(
    column: $table.fiveDayWindowStartedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActiveTrialTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActiveTrialTableTable> {
  $$ActiveTrialTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get foodId =>
      $composableBuilder(column: $table.foodId, builder: (column) => column);

  GeneratedColumn<DateTime> get trialStartedAt => $composableBuilder(
    column: $table.trialStartedAt,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<TrialStage, String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<DateTime> get stageStartedAt => $composableBuilder(
    column: $table.stageStartedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get stageDurationMillis => $composableBuilder(
    column: $table.stageDurationMillis,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get stageComplete => $composableBuilder(
    column: $table.stageComplete,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get timerStarted => $composableBuilder(
    column: $table.timerStarted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fiveDayWindowStartedAt => $composableBuilder(
    column: $table.fiveDayWindowStartedAt,
    builder: (column) => column,
  );
}

class $$ActiveTrialTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActiveTrialTableTable,
          ActiveTrialRow,
          $$ActiveTrialTableTableFilterComposer,
          $$ActiveTrialTableTableOrderingComposer,
          $$ActiveTrialTableTableAnnotationComposer,
          $$ActiveTrialTableTableCreateCompanionBuilder,
          $$ActiveTrialTableTableUpdateCompanionBuilder,
          (
            ActiveTrialRow,
            BaseReferences<
              _$AppDatabase,
              $ActiveTrialTableTable,
              ActiveTrialRow
            >,
          ),
          ActiveTrialRow,
          PrefetchHooks Function()
        > {
  $$ActiveTrialTableTableTableManager(
    _$AppDatabase db,
    $ActiveTrialTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActiveTrialTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActiveTrialTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActiveTrialTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> foodId = const Value.absent(),
                Value<DateTime> trialStartedAt = const Value.absent(),
                Value<TrialStage> stage = const Value.absent(),
                Value<DateTime> stageStartedAt = const Value.absent(),
                Value<int> stageDurationMillis = const Value.absent(),
                Value<bool> stageComplete = const Value.absent(),
                Value<bool> timerStarted = const Value.absent(),
                Value<DateTime?> fiveDayWindowStartedAt = const Value.absent(),
              }) => ActiveTrialTableCompanion(
                id: id,
                foodId: foodId,
                trialStartedAt: trialStartedAt,
                stage: stage,
                stageStartedAt: stageStartedAt,
                stageDurationMillis: stageDurationMillis,
                stageComplete: stageComplete,
                timerStarted: timerStarted,
                fiveDayWindowStartedAt: fiveDayWindowStartedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String foodId,
                required DateTime trialStartedAt,
                required TrialStage stage,
                required DateTime stageStartedAt,
                required int stageDurationMillis,
                required bool stageComplete,
                required bool timerStarted,
                Value<DateTime?> fiveDayWindowStartedAt = const Value.absent(),
              }) => ActiveTrialTableCompanion.insert(
                id: id,
                foodId: foodId,
                trialStartedAt: trialStartedAt,
                stage: stage,
                stageStartedAt: stageStartedAt,
                stageDurationMillis: stageDurationMillis,
                stageComplete: stageComplete,
                timerStarted: timerStarted,
                fiveDayWindowStartedAt: fiveDayWindowStartedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ActiveTrialTableTable, ActiveTrialRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ActiveTrialTableTable,
                    ActiveTrialRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActiveTrialTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActiveTrialTableTable,
      ActiveTrialRow,
      $$ActiveTrialTableTableFilterComposer,
      $$ActiveTrialTableTableOrderingComposer,
      $$ActiveTrialTableTableAnnotationComposer,
      $$ActiveTrialTableTableCreateCompanionBuilder,
      $$ActiveTrialTableTableUpdateCompanionBuilder,
      (
        ActiveTrialRow,
        BaseReferences<_$AppDatabase, $ActiveTrialTableTable, ActiveTrialRow>,
      ),
      ActiveTrialRow,
      PrefetchHooks Function()
    >;
typedef $$TrialHistoryTableTableCreateCompanionBuilder =
    TrialHistoryTableCompanion Function({
      required String id,
      required String foodId,
      required DateTime startedAt,
      required DateTime endedAt,
      required FoodStatus outcome,
      Value<int> rowid,
    });
typedef $$TrialHistoryTableTableUpdateCompanionBuilder =
    TrialHistoryTableCompanion Function({
      Value<String> id,
      Value<String> foodId,
      Value<DateTime> startedAt,
      Value<DateTime> endedAt,
      Value<FoodStatus> outcome,
      Value<int> rowid,
    });

final class $$TrialHistoryTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TrialHistoryTableTable,
          TrialHistoryRow
        > {
  $$TrialHistoryTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$CheckInsTable, List<CheckInRow>>
  _checkInsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.checkIns,
    aliasName: 'trial_history_table__id__check_ins__trial_history_id',
  );

  $$CheckInsTableProcessedTableManager get checkInsRefs {
    final manager = $$CheckInsTableTableManager(
      $_db,
      $_db.checkIns,
    ).filter((f) => f.trialHistoryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_checkInsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrialHistoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $TrialHistoryTableTable> {
  $$TrialHistoryTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FoodStatus, FoodStatus, String> get outcome =>
      $composableBuilder(
        column: $table.outcome,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  Expression<bool> checkInsRefs(
    Expression<bool> Function($$CheckInsTableFilterComposer f) f,
  ) {
    final $$CheckInsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.checkIns,
      getReferencedColumn: (t) => t.trialHistoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CheckInsTableFilterComposer(
            $db: $db,
            $table: $db.checkIns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrialHistoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TrialHistoryTableTable> {
  $$TrialHistoryTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrialHistoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrialHistoryTableTable> {
  $$TrialHistoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get foodId =>
      $composableBuilder(column: $table.foodId, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FoodStatus, String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  Expression<T> checkInsRefs<T extends Object>(
    Expression<T> Function($$CheckInsTableAnnotationComposer a) f,
  ) {
    final $$CheckInsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.checkIns,
      getReferencedColumn: (t) => t.trialHistoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CheckInsTableAnnotationComposer(
            $db: $db,
            $table: $db.checkIns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrialHistoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrialHistoryTableTable,
          TrialHistoryRow,
          $$TrialHistoryTableTableFilterComposer,
          $$TrialHistoryTableTableOrderingComposer,
          $$TrialHistoryTableTableAnnotationComposer,
          $$TrialHistoryTableTableCreateCompanionBuilder,
          $$TrialHistoryTableTableUpdateCompanionBuilder,
          (TrialHistoryRow, $$TrialHistoryTableTableReferences),
          TrialHistoryRow,
          PrefetchHooks Function({bool checkInsRefs})
        > {
  $$TrialHistoryTableTableTableManager(
    _$AppDatabase db,
    $TrialHistoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrialHistoryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrialHistoryTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrialHistoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> foodId = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> endedAt = const Value.absent(),
                Value<FoodStatus> outcome = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrialHistoryTableCompanion(
                id: id,
                foodId: foodId,
                startedAt: startedAt,
                endedAt: endedAt,
                outcome: outcome,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String foodId,
                required DateTime startedAt,
                required DateTime endedAt,
                required FoodStatus outcome,
                Value<int> rowid = const Value.absent(),
              }) => TrialHistoryTableCompanion.insert(
                id: id,
                foodId: foodId,
                startedAt: startedAt,
                endedAt: endedAt,
                outcome: outcome,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrialHistoryTableTable, TrialHistoryRow>(table),
                  $$TrialHistoryTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({checkInsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (checkInsRefs) db.checkIns],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (checkInsRefs)
                    await $_getPrefetchedDataByColumns<
                      TrialHistoryRow,
                      $TrialHistoryTableTable,
                      CheckInRow,
                      $CheckInsTable
                    >(
                      currentTable: table,
                      referencedTable: $$TrialHistoryTableTableReferences
                          ._checkInsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TrialHistoryTableTableReferences(
                            db,
                            table,
                            p0,
                          ).checkInsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'trial_history_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TrialHistoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrialHistoryTableTable,
      TrialHistoryRow,
      $$TrialHistoryTableTableFilterComposer,
      $$TrialHistoryTableTableOrderingComposer,
      $$TrialHistoryTableTableAnnotationComposer,
      $$TrialHistoryTableTableCreateCompanionBuilder,
      $$TrialHistoryTableTableUpdateCompanionBuilder,
      (TrialHistoryRow, $$TrialHistoryTableTableReferences),
      TrialHistoryRow,
      PrefetchHooks Function({bool checkInsRefs})
    >;
typedef $$CheckInsTableCreateCompanionBuilder = CheckInsCompanion Function({
  required String id,
  Value<String?> trialHistoryId,
  required DateTime timestamp,
  required CheckInMood mood,
  Value<String?> note,
  Value<TrialStage?> stage,
  Value<bool> endedTrial,
  Value<int?> intensity,
  Value<TimeAfterEating?> timeAfterEating,
  Value<int> rowid,
});
typedef $$CheckInsTableUpdateCompanionBuilder = CheckInsCompanion Function({
  Value<String> id,
  Value<String?> trialHistoryId,
  Value<DateTime> timestamp,
  Value<CheckInMood> mood,
  Value<String?> note,
  Value<TrialStage?> stage,
  Value<bool> endedTrial,
  Value<int?> intensity,
  Value<TimeAfterEating?> timeAfterEating,
  Value<int> rowid,
});

final class $$CheckInsTableReferences
    extends BaseReferences<_$AppDatabase, $CheckInsTable, CheckInRow> {
  $$CheckInsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TrialHistoryTableTable _trialHistoryIdTable(_$AppDatabase db) => db
      .trialHistoryTable
      .createAlias('check_ins__trial_history_id__trial_history_table__id');

  $$TrialHistoryTableTableProcessedTableManager? get trialHistoryId {
    final $_column = $_itemColumn<String>('trial_history_id');
    if ($_column == null) return null;
    final manager = $$TrialHistoryTableTableTableManager(
      $_db,
      $_db.trialHistoryTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trialHistoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $CheckInObservationTagsTable,
    List<CheckInObservationTag>
  >
  _checkInObservationTagsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.checkInObservationTags,
        aliasName: 'check_ins__id__check_in_observation_tags__check_in_id',
      );

  $$CheckInObservationTagsTableProcessedTableManager
  get checkInObservationTagsRefs {
    final manager = $$CheckInObservationTagsTableTableManager(
      $_db,
      $_db.checkInObservationTags,
    ).filter((f) => f.checkInId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _checkInObservationTagsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CheckInsTableFilterComposer
    extends Composer<_$AppDatabase, $CheckInsTable> {
  $$CheckInsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CheckInMood, CheckInMood, String> get mood =>
      $composableBuilder(
        column: $table.mood,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TrialStage?, TrialStage, String> get stage =>
      $composableBuilder(
        column: $table.stage,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get endedTrial => $composableBuilder(
    column: $table.endedTrial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TimeAfterEating?, TimeAfterEating, String>
  get timeAfterEating => $composableBuilder(
    column: $table.timeAfterEating,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$TrialHistoryTableTableFilterComposer get trialHistoryId {
    final $$TrialHistoryTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trialHistoryId,
      referencedTable: $db.trialHistoryTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrialHistoryTableTableFilterComposer(
            $db: $db,
            $table: $db.trialHistoryTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> checkInObservationTagsRefs(
    Expression<bool> Function($$CheckInObservationTagsTableFilterComposer f) f,
  ) {
    final $$CheckInObservationTagsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.checkInObservationTags,
          getReferencedColumn: (t) => t.checkInId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CheckInObservationTagsTableFilterComposer(
                $db: $db,
                $table: $db.checkInObservationTags,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CheckInsTableOrderingComposer
    extends Composer<_$AppDatabase, $CheckInsTable> {
  $$CheckInsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get endedTrial => $composableBuilder(
    column: $table.endedTrial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeAfterEating => $composableBuilder(
    column: $table.timeAfterEating,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrialHistoryTableTableOrderingComposer get trialHistoryId {
    final $$TrialHistoryTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trialHistoryId,
      referencedTable: $db.trialHistoryTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrialHistoryTableTableOrderingComposer(
            $db: $db,
            $table: $db.trialHistoryTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CheckInsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CheckInsTable> {
  $$CheckInsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CheckInMood, String> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TrialStage?, String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<bool> get endedTrial => $composableBuilder(
    column: $table.endedTrial,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TimeAfterEating?, String>
  get timeAfterEating => $composableBuilder(
    column: $table.timeAfterEating,
    builder: (column) => column,
  );

  $$TrialHistoryTableTableAnnotationComposer get trialHistoryId {
    final $$TrialHistoryTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.trialHistoryId,
          referencedTable: $db.trialHistoryTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TrialHistoryTableTableAnnotationComposer(
                $db: $db,
                $table: $db.trialHistoryTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> checkInObservationTagsRefs<T extends Object>(
    Expression<T> Function($$CheckInObservationTagsTableAnnotationComposer a) f,
  ) {
    final $$CheckInObservationTagsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.checkInObservationTags,
          getReferencedColumn: (t) => t.checkInId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CheckInObservationTagsTableAnnotationComposer(
                $db: $db,
                $table: $db.checkInObservationTags,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CheckInsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CheckInsTable,
          CheckInRow,
          $$CheckInsTableFilterComposer,
          $$CheckInsTableOrderingComposer,
          $$CheckInsTableAnnotationComposer,
          $$CheckInsTableCreateCompanionBuilder,
          $$CheckInsTableUpdateCompanionBuilder,
          (CheckInRow, $$CheckInsTableReferences),
          CheckInRow,
          PrefetchHooks Function({
            bool trialHistoryId,
            bool checkInObservationTagsRefs,
          })
        > {
  $$CheckInsTableTableManager(_$AppDatabase db, $CheckInsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CheckInsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CheckInsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CheckInsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> trialHistoryId = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<CheckInMood> mood = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<TrialStage?> stage = const Value.absent(),
                Value<bool> endedTrial = const Value.absent(),
                Value<int?> intensity = const Value.absent(),
                Value<TimeAfterEating?> timeAfterEating = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CheckInsCompanion(
                id: id,
                trialHistoryId: trialHistoryId,
                timestamp: timestamp,
                mood: mood,
                note: note,
                stage: stage,
                endedTrial: endedTrial,
                intensity: intensity,
                timeAfterEating: timeAfterEating,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> trialHistoryId = const Value.absent(),
                required DateTime timestamp,
                required CheckInMood mood,
                Value<String?> note = const Value.absent(),
                Value<TrialStage?> stage = const Value.absent(),
                Value<bool> endedTrial = const Value.absent(),
                Value<int?> intensity = const Value.absent(),
                Value<TimeAfterEating?> timeAfterEating = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CheckInsCompanion.insert(
                id: id,
                trialHistoryId: trialHistoryId,
                timestamp: timestamp,
                mood: mood,
                note: note,
                stage: stage,
                endedTrial: endedTrial,
                intensity: intensity,
                timeAfterEating: timeAfterEating,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CheckInsTable, CheckInRow>(table),
                  $$CheckInsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({trialHistoryId = false, checkInObservationTagsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (checkInObservationTagsRefs) db.checkInObservationTags,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (trialHistoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.trialHistoryId,
                            referencedTable: $$CheckInsTableReferences
                                ._trialHistoryIdTable(db),
                            referencedColumn: $$CheckInsTableReferences
                                ._trialHistoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (checkInObservationTagsRefs)
                        await $_getPrefetchedDataByColumns<
                          CheckInRow,
                          $CheckInsTable,
                          CheckInObservationTag,
                          $CheckInObservationTagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CheckInsTableReferences
                              ._checkInObservationTagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CheckInsTableReferences(
                                db,
                                table,
                                p0,
                              ).checkInObservationTagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'check_in_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CheckInsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CheckInsTable,
      CheckInRow,
      $$CheckInsTableFilterComposer,
      $$CheckInsTableOrderingComposer,
      $$CheckInsTableAnnotationComposer,
      $$CheckInsTableCreateCompanionBuilder,
      $$CheckInsTableUpdateCompanionBuilder,
      (CheckInRow, $$CheckInsTableReferences),
      CheckInRow,
      PrefetchHooks Function({
        bool trialHistoryId,
        bool checkInObservationTagsRefs,
      })
    >;
typedef $$CheckInObservationTagsTableCreateCompanionBuilder =
    CheckInObservationTagsCompanion Function({
      required String checkInId,
      required String tag,
      Value<int> rowid,
    });
typedef $$CheckInObservationTagsTableUpdateCompanionBuilder =
    CheckInObservationTagsCompanion Function({
      Value<String> checkInId,
      Value<String> tag,
      Value<int> rowid,
    });

final class $$CheckInObservationTagsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CheckInObservationTagsTable,
          CheckInObservationTag
        > {
  $$CheckInObservationTagsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CheckInsTable _checkInIdTable(_$AppDatabase db) => db.checkIns
      .createAlias('check_in_observation_tags__check_in_id__check_ins__id');

  $$CheckInsTableProcessedTableManager get checkInId {
    final $_column = $_itemColumn<String>('check_in_id')!;

    final manager = $$CheckInsTableTableManager(
      $_db,
      $_db.checkIns,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_checkInIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CheckInObservationTagsTableFilterComposer
    extends Composer<_$AppDatabase, $CheckInObservationTagsTable> {
  $$CheckInObservationTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnFilters(column),
  );

  $$CheckInsTableFilterComposer get checkInId {
    final $$CheckInsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.checkInId,
      referencedTable: $db.checkIns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CheckInsTableFilterComposer(
            $db: $db,
            $table: $db.checkIns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CheckInObservationTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $CheckInObservationTagsTable> {
  $$CheckInObservationTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnOrderings(column),
  );

  $$CheckInsTableOrderingComposer get checkInId {
    final $$CheckInsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.checkInId,
      referencedTable: $db.checkIns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CheckInsTableOrderingComposer(
            $db: $db,
            $table: $db.checkIns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CheckInObservationTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CheckInObservationTagsTable> {
  $$CheckInObservationTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  $$CheckInsTableAnnotationComposer get checkInId {
    final $$CheckInsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.checkInId,
      referencedTable: $db.checkIns,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CheckInsTableAnnotationComposer(
            $db: $db,
            $table: $db.checkIns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CheckInObservationTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CheckInObservationTagsTable,
          CheckInObservationTag,
          $$CheckInObservationTagsTableFilterComposer,
          $$CheckInObservationTagsTableOrderingComposer,
          $$CheckInObservationTagsTableAnnotationComposer,
          $$CheckInObservationTagsTableCreateCompanionBuilder,
          $$CheckInObservationTagsTableUpdateCompanionBuilder,
          (CheckInObservationTag, $$CheckInObservationTagsTableReferences),
          CheckInObservationTag,
          PrefetchHooks Function({bool checkInId})
        > {
  $$CheckInObservationTagsTableTableManager(
    _$AppDatabase db,
    $CheckInObservationTagsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CheckInObservationTagsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CheckInObservationTagsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CheckInObservationTagsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> checkInId = const Value.absent(),
                Value<String> tag = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CheckInObservationTagsCompanion(
                checkInId: checkInId,
                tag: tag,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String checkInId,
                required String tag,
                Value<int> rowid = const Value.absent(),
              }) => CheckInObservationTagsCompanion.insert(
                checkInId: checkInId,
                tag: tag,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CheckInObservationTagsTable,
                    CheckInObservationTag
                  >(table),
                  $$CheckInObservationTagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({checkInId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (checkInId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.checkInId,
                        referencedTable: $$CheckInObservationTagsTableReferences
                            ._checkInIdTable(db),
                        referencedColumn:
                            $$CheckInObservationTagsTableReferences
                                ._checkInIdTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CheckInObservationTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CheckInObservationTagsTable,
      CheckInObservationTag,
      $$CheckInObservationTagsTableFilterComposer,
      $$CheckInObservationTagsTableOrderingComposer,
      $$CheckInObservationTagsTableAnnotationComposer,
      $$CheckInObservationTagsTableCreateCompanionBuilder,
      $$CheckInObservationTagsTableUpdateCompanionBuilder,
      (CheckInObservationTag, $$CheckInObservationTagsTableReferences),
      CheckInObservationTag,
      PrefetchHooks Function({bool checkInId})
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  Value<bool> developerMode,
  Value<AppThemeMode> themeMode,
  Value<bool> largeText,
  Value<bool> reducedMotion,
  Value<bool> highContrast,
  Value<bool> hasCompletedOnboarding,
  Value<bool> hasSeenNotificationPrimer,
  Value<bool> hasRequestedNotificationPermission,
  Value<bool> hasAcceptedLegalTerms,
  Value<bool> hasConfirmedAge,
  Value<bool> hasAcknowledgedDeveloperModeWarning,
  Value<int?> legalTermsAcceptedAtMillis,
  Value<int?> legalTermsAcceptedVersion,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  Value<bool> developerMode,
  Value<AppThemeMode> themeMode,
  Value<bool> largeText,
  Value<bool> reducedMotion,
  Value<bool> highContrast,
  Value<bool> hasCompletedOnboarding,
  Value<bool> hasSeenNotificationPrimer,
  Value<bool> hasRequestedNotificationPermission,
  Value<bool> hasAcceptedLegalTerms,
  Value<bool> hasConfirmedAge,
  Value<bool> hasAcknowledgedDeveloperModeWarning,
  Value<int?> legalTermsAcceptedAtMillis,
  Value<int?> legalTermsAcceptedVersion,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get developerMode => $composableBuilder(
    column: $table.developerMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AppThemeMode, AppThemeMode, String>
  get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get largeText => $composableBuilder(
    column: $table.largeText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reducedMotion => $composableBuilder(
    column: $table.reducedMotion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get highContrast => $composableBuilder(
    column: $table.highContrast,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasSeenNotificationPrimer => $composableBuilder(
    column: $table.hasSeenNotificationPrimer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasRequestedNotificationPermission =>
      $composableBuilder(
        column: $table.hasRequestedNotificationPermission,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<bool> get hasAcceptedLegalTerms => $composableBuilder(
    column: $table.hasAcceptedLegalTerms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasConfirmedAge => $composableBuilder(
    column: $table.hasConfirmedAge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasAcknowledgedDeveloperModeWarning =>
      $composableBuilder(
        column: $table.hasAcknowledgedDeveloperModeWarning,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<int> get legalTermsAcceptedAtMillis => $composableBuilder(
    column: $table.legalTermsAcceptedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get legalTermsAcceptedVersion => $composableBuilder(
    column: $table.legalTermsAcceptedVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get developerMode => $composableBuilder(
    column: $table.developerMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get largeText => $composableBuilder(
    column: $table.largeText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reducedMotion => $composableBuilder(
    column: $table.reducedMotion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get highContrast => $composableBuilder(
    column: $table.highContrast,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasSeenNotificationPrimer => $composableBuilder(
    column: $table.hasSeenNotificationPrimer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasRequestedNotificationPermission =>
      $composableBuilder(
        column: $table.hasRequestedNotificationPermission,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<bool> get hasAcceptedLegalTerms => $composableBuilder(
    column: $table.hasAcceptedLegalTerms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasConfirmedAge => $composableBuilder(
    column: $table.hasConfirmedAge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasAcknowledgedDeveloperModeWarning =>
      $composableBuilder(
        column: $table.hasAcknowledgedDeveloperModeWarning,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get legalTermsAcceptedAtMillis => $composableBuilder(
    column: $table.legalTermsAcceptedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get legalTermsAcceptedVersion => $composableBuilder(
    column: $table.legalTermsAcceptedVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get developerMode => $composableBuilder(
    column: $table.developerMode,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<AppThemeMode, String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<bool> get largeText =>
      $composableBuilder(column: $table.largeText, builder: (column) => column);

  GeneratedColumn<bool> get reducedMotion => $composableBuilder(
    column: $table.reducedMotion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get highContrast => $composableBuilder(
    column: $table.highContrast,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasSeenNotificationPrimer => $composableBuilder(
    column: $table.hasSeenNotificationPrimer,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasRequestedNotificationPermission =>
      $composableBuilder(
        column: $table.hasRequestedNotificationPermission,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get hasAcceptedLegalTerms => $composableBuilder(
    column: $table.hasAcceptedLegalTerms,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasConfirmedAge => $composableBuilder(
    column: $table.hasConfirmedAge,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasAcknowledgedDeveloperModeWarning =>
      $composableBuilder(
        column: $table.hasAcknowledgedDeveloperModeWarning,
        builder: (column) => column,
      );

  GeneratedColumn<int> get legalTermsAcceptedAtMillis => $composableBuilder(
    column: $table.legalTermsAcceptedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get legalTermsAcceptedVersion => $composableBuilder(
    column: $table.legalTermsAcceptedVersion,
    builder: (column) => column,
  );
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          SettingsRow,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (
            SettingsRow,
            BaseReferences<_$AppDatabase, $SettingsTable, SettingsRow>,
          ),
          SettingsRow,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> developerMode = const Value.absent(),
                Value<AppThemeMode> themeMode = const Value.absent(),
                Value<bool> largeText = const Value.absent(),
                Value<bool> reducedMotion = const Value.absent(),
                Value<bool> highContrast = const Value.absent(),
                Value<bool> hasCompletedOnboarding = const Value.absent(),
                Value<bool> hasSeenNotificationPrimer = const Value.absent(),
                Value<bool> hasRequestedNotificationPermission =
                    const Value.absent(),
                Value<bool> hasAcceptedLegalTerms = const Value.absent(),
                Value<bool> hasConfirmedAge = const Value.absent(),
                Value<bool> hasAcknowledgedDeveloperModeWarning =
                    const Value.absent(),
                Value<int?> legalTermsAcceptedAtMillis = const Value.absent(),
                Value<int?> legalTermsAcceptedVersion = const Value.absent(),
              }) => SettingsCompanion(
                id: id,
                developerMode: developerMode,
                themeMode: themeMode,
                largeText: largeText,
                reducedMotion: reducedMotion,
                highContrast: highContrast,
                hasCompletedOnboarding: hasCompletedOnboarding,
                hasSeenNotificationPrimer: hasSeenNotificationPrimer,
                hasRequestedNotificationPermission:
                    hasRequestedNotificationPermission,
                hasAcceptedLegalTerms: hasAcceptedLegalTerms,
                hasConfirmedAge: hasConfirmedAge,
                hasAcknowledgedDeveloperModeWarning:
                    hasAcknowledgedDeveloperModeWarning,
                legalTermsAcceptedAtMillis: legalTermsAcceptedAtMillis,
                legalTermsAcceptedVersion: legalTermsAcceptedVersion,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> developerMode = const Value.absent(),
                Value<AppThemeMode> themeMode = const Value.absent(),
                Value<bool> largeText = const Value.absent(),
                Value<bool> reducedMotion = const Value.absent(),
                Value<bool> highContrast = const Value.absent(),
                Value<bool> hasCompletedOnboarding = const Value.absent(),
                Value<bool> hasSeenNotificationPrimer = const Value.absent(),
                Value<bool> hasRequestedNotificationPermission =
                    const Value.absent(),
                Value<bool> hasAcceptedLegalTerms = const Value.absent(),
                Value<bool> hasConfirmedAge = const Value.absent(),
                Value<bool> hasAcknowledgedDeveloperModeWarning =
                    const Value.absent(),
                Value<int?> legalTermsAcceptedAtMillis = const Value.absent(),
                Value<int?> legalTermsAcceptedVersion = const Value.absent(),
              }) => SettingsCompanion.insert(
                id: id,
                developerMode: developerMode,
                themeMode: themeMode,
                largeText: largeText,
                reducedMotion: reducedMotion,
                highContrast: highContrast,
                hasCompletedOnboarding: hasCompletedOnboarding,
                hasSeenNotificationPrimer: hasSeenNotificationPrimer,
                hasRequestedNotificationPermission:
                    hasRequestedNotificationPermission,
                hasAcceptedLegalTerms: hasAcceptedLegalTerms,
                hasConfirmedAge: hasConfirmedAge,
                hasAcknowledgedDeveloperModeWarning:
                    hasAcknowledgedDeveloperModeWarning,
                legalTermsAcceptedAtMillis: legalTermsAcceptedAtMillis,
                legalTermsAcceptedVersion: legalTermsAcceptedVersion,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, SettingsRow>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, SettingsRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      SettingsRow,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (SettingsRow, BaseReferences<_$AppDatabase, $SettingsTable, SettingsRow>),
      SettingsRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FoodCategoriesTableTableManager get foodCategories =>
      $$FoodCategoriesTableTableManager(_db, _db.foodCategories);
  $$FoodsTableTableManager get foods =>
      $$FoodsTableTableManager(_db, _db.foods);
  $$ActiveTrialTableTableTableManager get activeTrialTable =>
      $$ActiveTrialTableTableTableManager(_db, _db.activeTrialTable);
  $$TrialHistoryTableTableTableManager get trialHistoryTable =>
      $$TrialHistoryTableTableTableManager(_db, _db.trialHistoryTable);
  $$CheckInsTableTableManager get checkIns =>
      $$CheckInsTableTableManager(_db, _db.checkIns);
  $$CheckInObservationTagsTableTableManager get checkInObservationTags =>
      $$CheckInObservationTagsTableTableManager(
        _db,
        _db.checkInObservationTags,
      );
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
