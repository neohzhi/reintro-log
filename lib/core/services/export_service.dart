import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';
import 'dart:ui' show Locale;

import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/utils/default_share_origin.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/utils/id_generator.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/food_category.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/domain/repositories/food_repository.dart';
import 'package:reintro_log/domain/repositories/trial_repository.dart';

/// Machine-readable import failure codes so UI callers can render localized
/// messages while keeping [ImportFormatException.message] readable.
enum ImportErrorCode {
  tooLarge,
  unreadable,
  readFile,
  notExport,
  newerVersion,
  badData,
  missingCategory,
  invalidFormat,
}

/// Thrown when a file passed to [ExportService.importFromJsonString] isn't a
/// valid Reintro Log export. Distinct from FormatException so callers can show
/// a friendly message.
class ImportFormatException implements Exception {
  final String message;
  final ImportErrorCode code;
  final String? detail;

  const ImportFormatException(
    this.message, {
    this.code = ImportErrorCode.invalidFormat,
    this.detail,
  });

  @override
  String toString() => message;
}

class ImportSummary {
  final int foodsImported;
  final int categoriesImported;
  final int trialHistoryEntriesImported;

  const ImportSummary({
    required this.foodsImported,
    required this.categoriesImported,
    required this.trialHistoryEntriesImported,
  });
}

/// Runs [action] atomically, rolling back every write if it throws. Injected so
/// the service stays free of Drift types and testable.
typedef TransactionRunner = Future<T> Function<T>(Future<T> Function() action);

Future<T> _noTransaction<T>(Future<T> Function() action) => action();

class ExportService {
  /// JSON backup layout version. Bump on incompatible changes; newer versions
  /// are refused rather than half-read. A backup without a version is read as
  /// 1.
  static const int currentSchemaVersion = 1;

  /// Largest accepted backup file. Real exports are a few hundred KB; this
  /// rejects wrong files (video, disk image) before reading them into memory.
  static const int maxImportBytes = 10 * 1024 * 1024;

  /// Filename prefix of every export this service writes; also how stale
  /// temporary copies are recognised for cleanup.
  static const String exportFilePrefix = 'reintro_log_export_';

  /// Deletes leftover temporary export files (full copies of the journal that
  /// were written only so they could be handed to the share sheet).
  ///
  /// Called at app start, before each new share, and from "Delete All Data".
  /// Never called right after sharing: the receiving app may still be reading
  /// the file. Files the person saved to a location they chose are not touched.
  /// Best effort and never throws. [dir] is for tests.
  static Future<void> deleteTempExports({Directory? dir}) async {
    try {
      final target = dir ?? await getTemporaryDirectory();
      if (!await target.exists()) return;
      await for (final entity in target.list(followLinks: false)) {
        if (entity is! File) continue;
        final name = entity.uri.pathSegments.last;
        if (!name.startsWith(exportFilePrefix)) continue;
        try {
          await entity.delete();
        } catch (_) {}
      }
    } catch (_) {}
  }

  final FoodRepository _foodRepository;
  final TrialRepository _trialRepository;
  final TransactionRunner _runInTransaction;
  final Locale Function() _resolveLocale;

  static Locale _defaultLocale() => const Locale('en');

  ExportService(
    this._foodRepository,
    this._trialRepository, {
    this._runInTransaction = _noTransaction,
    Locale Function()? resolveLocale,
  }) : _resolveLocale = resolveLocale ?? _defaultLocale;

  Future<bool> exportAsJson({bool saveToDevice = false}) async {
    final foods = await _foodRepository.getAllFoods();
    final categories = await _foodRepository.getAllCategories();
    final history = await _trialRepository.getAllHistory();

    final json = await _buildJsonInBackground(
      foods: foods,
      categories: categories,
      history: history,
    );

    final filename = '$exportFilePrefix${_timestamp()}.json';
    if (saveToDevice) {
      return _saveToDevice(contents: json, filename: filename);
    } else {
      await _writeAndShare(contents: json, filename: filename);
      return true;
    }
  }

  /// Flattened CSV: one row per check-in (or per trial with none), joined with
  /// food name and category so it reads standalone in a spreadsheet.
  /// Export-only: it drops ids and can't round-trip, so Import Data reads JSON
  /// only.
  ///
  /// Returns whether the file was actually saved; see [exportAsJson].
  Future<bool> exportAsCsv({bool saveToDevice = false}) async {
    final foods = await _foodRepository.getAllFoods();
    final categories = await _foodRepository.getAllCategories();
    final history = await _trialRepository.getAllHistory();

    final csvString = await _buildCsvInBackground(
      foods: foods,
      categories: categories,
      history: history,
      localeTag: _resolveLocale().toLanguageTag(),
    );

    final filename = '$exportFilePrefix${_timestamp()}.csv';
    if (saveToDevice) {
      return _saveToDevice(contents: csvString, filename: filename);
    } else {
      await _writeAndShare(contents: csvString, filename: filename);
      return true;
    }
  }

  Future<ImportSummary?> pickAndImportJson() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (files.isEmpty) return null;

    final String contents;
    try {
      final file = files.single.xFile;
      if (await file.length() > maxImportBytes) {
        throw const ImportFormatException(
          'This file is too large to be a Reintro Log backup.',
          code: ImportErrorCode.tooLarge,
        );
      }
      final Uint8List bytes = await file.readAsBytes();
      contents = utf8.decode(bytes);
    } on ImportFormatException {
      rethrow;
    } on FormatException {
      // Not valid UTF-8, e.g. a binary file with a .json name.
      throw const ImportFormatException(
        'This file could not be read as a Reintro Log backup.',
        code: ImportErrorCode.unreadable,
      );
    } catch (_) {
      throw const ImportFormatException(
        'Could not read the selected file.',
        code: ImportErrorCode.readFile,
      );
    }

    return importFromJsonString(contents);
  }

  /// Parses a JSON backup and upserts its foods, categories and trial history
  /// into local storage.
  ///
  /// Two phases, so a bad file can never leave a half-import:
  ///  1. Parse and validate the whole file off the main thread; any problem
  ///     throws [ImportFormatException].
  ///  2. Apply everything in one transaction, rolling back on failure.
  Future<ImportSummary> importFromJsonString(String jsonString) async {
    final backup = await _parseInBackground(jsonString);
    return _runInTransaction(() => _apply(backup));
  }

  /// Static so the isolate closure doesn't capture `this` (and its
  /// repositories), which can't be sent to another isolate.
  static Future<_ParsedBackup> _parseInBackground(String json) =>
      Isolate.run(() => _parseBackup(json));

  static Future<String> _buildJsonInBackground({
    required List<Food> foods,
    required List<FoodCategory> categories,
    required List<TrialHistoryEntry> history,
  }) => Isolate.run(
    () =>
        buildJsonExport(foods: foods, categories: categories, history: history),
  );

  static Future<String> _buildCsvInBackground({
    required List<Food> foods,
    required List<FoodCategory> categories,
    required List<TrialHistoryEntry> history,
    required String localeTag,
  }) => Isolate.run(
    () => buildCsvExport(
      foods: foods,
      categories: categories,
      history: history,
      locale: tryParseStoredLocale(localeTag),
    ),
  );

  Future<ImportSummary> _apply(_ParsedBackup backup) async {
    final existingCategories = await _foodRepository.getAllCategories();
    final categoryIdByName = <String, String>{
      for (final c in existingCategories) _normalizeName(c.name): c.id,
    };
    final usedCategoryIds = <String>{for (final c in existingCategories) c.id};
    final validCategoryIds = <String>{...usedCategoryIds};
    final categoryIdRemap = <String, String>{};

    for (final category in backup.categories) {
      final key = _normalizeName(category.name);
      final localId = categoryIdByName[key];
      if (localId != null) {
        // A category with this name already exists locally: reuse it instead of
        // creating a duplicate.
        categoryIdRemap[category.id] = localId;
      } else {
        // Mint a fresh id only on collision with an unrelated local category so
        // non-colliding backups keep their original ids.
        final writeId = usedCategoryIds.contains(category.id)
            ? generateId()
            : category.id;
        final resolved = writeId == category.id
            ? category
            : FoodCategory(id: writeId, name: category.name);
        await _foodRepository.saveCategory(resolved);
        categoryIdByName[key] = writeId;
        usedCategoryIds.add(writeId);
        validCategoryIds.add(writeId);
        categoryIdRemap[category.id] = writeId;
      }
    }

    final importedHistoryByFoodId = <String, List<TrialHistoryEntry>>{};
    for (final entry in backup.history) {
      importedHistoryByFoodId.putIfAbsent(entry.foodId, () => []).add(entry);
    }

    // Closed trials already on this device, grouped by food, for the status
    // recompute below.
    final existingHistory = await _trialRepository.getAllHistory();
    final localHistoryByFoodId = <String, List<TrialHistoryEntry>>{};
    for (final entry in existingHistory) {
      localHistoryByFoodId.putIfAbsent(entry.foodId, () => []).add(entry);
    }

    final existingFoods = await _foodRepository.getAllFoods();
    // Matched per category (see _foodKey): "Cheese" in Dairy and in another
    // category are distinct foods.
    final foodIdByKey = <String, String>{
      for (final f in existingFoods) _foodKey(f.categoryId, f.name): f.id,
    };
    final usedFoodIds = <String>{for (final f in existingFoods) f.id};
    final foodIdRemap = <String, String>{};

    for (final food in backup.foods) {
      // Fall back to the raw imported categoryId if it isn't in this file's
      // categories.
      final localCategoryId =
          categoryIdRemap[food.categoryId] ?? food.categoryId;
      if (!validCategoryIds.contains(localCategoryId)) {
        // foods.category_id is a foreign key; without this check the write
        // fails with a raw SQLite error instead of a readable message.
        throw ImportFormatException(
          'The food "${food.name}" in this backup refers to a category that '
          'is missing from the file.',
          code: ImportErrorCode.missingCategory,
          detail: food.name,
        );
      }
      final key = _foodKey(localCategoryId, food.name);
      final matchedLocalId = foodIdByKey[key];
      final writeId =
          matchedLocalId ??
          (usedFoodIds.contains(food.id) ? generateId() : food.id);

      // The file's `status` is validated but not written; status is recomputed
      // from the latest closed trial across local and imported history.
      // Deduplicate by entry id, letting imported entries override stale local
      // rows with the same id.
      final combinedById = <String, TrialHistoryEntry>{
        for (final entry
            in localHistoryByFoodId[writeId] ?? const <TrialHistoryEntry>[])
          entry.id: entry,
        for (final entry
            in importedHistoryByFoodId[food.id] ?? const <TrialHistoryEntry>[])
          entry.id: entry,
      };
      final status = combinedById.isEmpty
          ? FoodStatus.untested
          : combinedById.values
                .reduce((a, b) => a.endedAt.isAfter(b.endedAt) ? a : b)
                .outcome;

      await _foodRepository.saveFood(
        Food(
          id: writeId,
          name: food.name,
          categoryId: localCategoryId,
          status: status,
        ),
      );
      foodIdByKey[key] = writeId;
      usedFoodIds.add(writeId);
      foodIdRemap[food.id] = writeId;
    }

    final activeTrial = await _trialRepository.getActiveTrial();
    final liveCheckInIds = <String>{
      for (final c in activeTrial?.checkIns ?? const <WellnessCheckIn>[]) c.id,
    };

    for (final entry in backup.history) {
      final localFoodId = foodIdRemap[entry.foodId] ?? entry.foodId;
      final hasLiveCollision = entry.checkIns.any(
        (c) => liveCheckInIds.contains(c.id),
      );
      final resolvedCheckIns = !hasLiveCollision
          ? entry.checkIns
          : [
              for (final c in entry.checkIns)
                liveCheckInIds.contains(c.id)
                    ? WellnessCheckIn(
                        id: generateId(),
                        timestamp: c.timestamp,
                        mood: c.mood,
                        observationTags: c.observationTags,
                        note: c.note,
                        intensity: c.intensity,
                        timeAfterEating: c.timeAfterEating,
                        stage: c.stage,
                        endedTrial: c.endedTrial,
                      )
                    : c,
            ];
      final resolvedEntry = localFoodId == entry.foodId && !hasLiveCollision
          ? entry
          : TrialHistoryEntry(
              id: entry.id,
              foodId: localFoodId,
              startedAt: entry.startedAt,
              endedAt: entry.endedAt,
              outcome: entry.outcome,
              checkIns: resolvedCheckIns,
            );
      await _trialRepository.updateHistoryEntry(resolvedEntry);
    }

    return ImportSummary(
      foodsImported: backup.foods.length,
      categoriesImported: backup.categories.length,
      trialHistoryEntriesImported: backup.history.length,
    );
  }

  // Parsing and validation: pure (no repositories, no I/O) and throws only
  // [ImportFormatException], so it can run in an isolate and be tested
  // directly.

  static _ParsedBackup _parseBackup(String jsonString) {
    final Object? decoded;
    try {
      decoded = jsonDecode(jsonString);
    } on FormatException {
      throw const ImportFormatException(
        'This file could not be read as a Reintro Log backup.',
        code: ImportErrorCode.unreadable,
      );
    }
    if (decoded is! Map<String, dynamic> ||
        decoded['foods'] is! List ||
        decoded['categories'] is! List ||
        decoded['trialHistory'] is! List) {
      throw const ImportFormatException(
        'This file is not a Reintro Log export.',
        code: ImportErrorCode.notExport,
      );
    }

    final version = decoded['schemaVersion'];
    if (version != null &&
        (version is! int || version > currentSchemaVersion)) {
      throw const ImportFormatException(
        'This backup was made by a newer version of the app. '
        'Please update the app and try again.',
        code: ImportErrorCode.newerVersion,
      );
    }

    try {
      return _ParsedBackup(
        categories: [
          for (final m in _objects(decoded['categories'], 'category'))
            FoodCategory(
              id: _nonBlankString(m, 'id', 'category'),
              name: _nonBlankString(m, 'name', 'category'),
            ),
        ],
        foods: [
          for (final m in _objects(decoded['foods'], 'food'))
            _ParsedFood(
              id: _nonBlankString(m, 'id', 'food'),
              name: _nonBlankString(m, 'name', 'food'),
              categoryId: _nonBlankString(m, 'categoryId', 'food'),
              // Validated only; see _apply.
              status: _statusFromLabel(_required<String>(m, 'status', 'food')),
            ),
        ],
        history: [
          for (final m in _objects(decoded['trialHistory'], 'trial'))
            _historyEntryFromJson(m),
        ],
      );
    } on ImportFormatException {
      rethrow;
    } catch (_) {
      // Any other failure (bad date string, unexpected type) still means "not a
      // valid backup", never a raw TypeError.
      throw const ImportFormatException(
        'This backup contains data the app could not understand.',
        code: ImportErrorCode.badData,
      );
    }
  }

  static List<Map<String, dynamic>> _objects(Object? raw, String what) {
    if (raw is! List) {
      throw ImportFormatException(
        'Invalid $what list in this backup.',
        detail: what,
      );
    }
    return [
      for (final item in raw)
        if (item is Map<String, dynamic>)
          item
        else
          throw ImportFormatException(
            'Invalid $what entry in this backup.',
            detail: what,
          ),
    ];
  }

  static T _required<T>(Map<String, dynamic> map, String key, String what) {
    final value = map[key];
    if (value is T) return value;
    throw ImportFormatException(
      'A $what in this backup is missing "$key".',
      detail: '$what.$key',
    );
  }

  static String _nonBlankString(
    Map<String, dynamic> map,
    String key,
    String what,
  ) {
    final value = _required<String>(map, key, what);
    if (value.trim().isEmpty) {
      throw ImportFormatException(
        'A $what in this backup has an empty "$key".',
        detail: '$what.$key',
      );
    }
    return value;
  }

  static T? _optional<T>(Map<String, dynamic> map, String key, String what) {
    final value = map[key];
    if (value == null) return null;
    if (value is T) return value;
    throw ImportFormatException(
      'A $what in this backup has an invalid "$key".',
      detail: '$what.$key',
    );
  }

  static DateTime _date(Map<String, dynamic> map, String key, String what) {
    final parsed = DateTime.tryParse(_required<String>(map, key, what));
    if (parsed == null) {
      throw ImportFormatException(
        'A $what in this backup has an invalid "$key".',
        detail: '$what.$key',
      );
    }
    return parsed;
  }

  /// Builds the JSON export payload from loaded data; pure, so it's directly
  /// testable.
  static String buildJsonExport({
    required List<Food> foods,
    required List<FoodCategory> categories,
    required List<TrialHistoryEntry> history,
  }) {
    return const JsonEncoder.withIndent('  ').convert({
      'schemaVersion': currentSchemaVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'foods': foods
          .map(
            (f) => {
              'id': f.id,
              'name': f.name,
              'categoryId': f.categoryId,
              'status': f.status.name,
            },
          )
          .toList(),
      'categories': categories
          .map((c) => {'id': c.id, 'name': c.name})
          .toList(),
      'trialHistory': history.map(_historyEntryToJson).toList(),
    });
  }

  /// Builds the CSV export payload from loaded data; pure, so it's directly
  /// testable. Defaults to English when [locale] is omitted.
  static String buildCsvExport({
    required List<Food> foods,
    required List<FoodCategory> categories,
    required List<TrialHistoryEntry> history,
    Locale? locale,
  }) {
    final l10n = lookupSafeAppLocalizations(locale);
    final foodsById = {for (final f in foods) f.id: f};
    final categoriesById = {for (final c in categories) c.id: c.name};

    final rows = <List<dynamic>>[
      [
        l10n.csvColFood,
        l10n.csvColCategory,
        l10n.csvColTrialOutcome,
        l10n.csvColTrialStarted,
        l10n.csvColTrialEnded,
        l10n.csvColCheckInDate,
        l10n.csvColStage,
        l10n.csvColMood,
        l10n.csvColObservationTags,
        l10n.csvColNotes,
        // Appended after Notes so existing spreadsheet formulas keyed to column
        // position keep working.
        l10n.csvColIntensity,
        l10n.csvColTimeAfterEating,
      ],
    ];

    for (final entry in history) {
      final food = foodsById[entry.foodId];
      final foodName = _csvSafe(food?.name ?? l10n.commonDeletedFoodName);
      final categoryName = _csvSafe(
        food == null ? '' : (categoriesById[food.categoryId] ?? ''),
      );
      final outcomeLabel = DisplayFormat.outcomeLabel(entry.outcome, l10n);

      if (entry.checkIns.isEmpty) {
        rows.add([
          foodName,
          categoryName,
          outcomeLabel,
          entry.startedAt.toIso8601String(),
          entry.endedAt.toIso8601String(),
          '',
          '',
          '',
          '',
          '',
          '',
          '',
        ]);
        continue;
      }

      for (final checkIn in entry.checkIns) {
        final localizedTags = checkIn.observationTags
            .map((t) => localizedObservationTag(t, l10n))
            .join('; ');
        rows.add([
          foodName,
          categoryName,
          outcomeLabel,
          entry.startedAt.toIso8601String(),
          entry.endedAt.toIso8601String(),
          checkIn.timestamp.toIso8601String(),
          checkIn.stage == null
              ? ''
              : localizedStageShortLabel(checkIn.stage!, l10n),
          DisplayFormat.moodLabel(
            checkIn.mood,
            l10n,
            endedTrial: checkIn.endedTrial,
          ),
          _csvSafe(localizedTags),
          _csvSafe(checkIn.note ?? ''),
          // Numeric so it can be sorted, averaged and charted.
          checkIn.intensity ?? '',
          checkIn.timeAfterEating == null
              ? ''
              : localizedTimeAfterEatingChip(checkIn.timeAfterEating!, l10n),
        ]);
      }
    }

    return Csv().encode(rows);
  }

  /// Neutralizes CSV formula injection: cells starting with `=`, `+`, `-`, `@`,
  /// tab or CR run as formulas in Excel, Numbers and Sheets, and names/notes
  /// are free text (possibly from someone else's backup). A leading apostrophe
  /// forces plain text (OWASP mitigation).
  static String _csvSafe(String value) {
    if (value.isEmpty) return value;
    switch (value.codeUnitAt(0)) {
      case 0x3D: // =
      case 0x2B: // +
      case 0x2D: // -
      case 0x40: // @
      case 0x09: // tab
      case 0x0D: // carriage return
        return "'$value";
    }
    return value;
  }

  static Map<String, dynamic> _historyEntryToJson(TrialHistoryEntry entry) => {
    'id': entry.id,
    'foodId': entry.foodId,
    'startedAt': entry.startedAt.toIso8601String(),
    'endedAt': entry.endedAt.toIso8601String(),
    'outcome': entry.outcome.name,
    'checkIns': entry.checkIns
        .map(
          (c) => {
            'id': c.id,
            'timestamp': c.timestamp.toIso8601String(),
            'mood': c.mood.name,
            'observationTags': c.observationTags,
            'note': c.note,
            'intensity': c.intensity,
            'timeAfterEating': c.timeAfterEating?.name,
            'stage': c.stage?.name,
            'endedTrial': c.endedTrial,
          },
        )
        .toList(),
  };

  static TrialHistoryEntry _historyEntryFromJson(Map<String, dynamic> map) {
    final outcome = _statusFromLabel(
      _required<String>(map, 'outcome', 'trial'),
    );
    if (outcome == FoodStatus.untested) {
      throw const ImportFormatException(
        'A trial in this backup has an invalid "outcome".',
        detail: 'outcome',
      );
    }
    return TrialHistoryEntry(
      id: _nonBlankString(map, 'id', 'trial'),
      foodId: _nonBlankString(map, 'foodId', 'trial'),
      startedAt: _date(map, 'startedAt', 'trial'),
      endedAt: _date(map, 'endedAt', 'trial'),
      outcome: outcome,
      checkIns: [
        for (final c in _objects(map['checkIns'] ?? const [], 'check-in'))
          _checkInFromJson(c),
      ],
    );
  }

  static WellnessCheckIn _checkInFromJson(Map<String, dynamic> map) {
    final stageName = _optional<String>(map, 'stage', 'check-in');
    final intensity = _optional<int>(map, 'intensity', 'check-in');
    if (intensity != null && (intensity < 1 || intensity > 5)) {
      throw const ImportFormatException(
        'A check-in in this backup has an invalid "intensity".',
        detail: 'intensity',
      );
    }
    final timeName = _optional<String>(map, 'timeAfterEating', 'check-in');
    final rawTags = map['observationTags'] as List? ?? const [];
    final uniqueTags = <String>{
      for (final tag in rawTags)
        if (tag is String)
          tag
        else
          throw const ImportFormatException(
            'A check-in in this backup has an invalid "observationTags".',
            detail: 'observationTags',
          ),
    }.toList();
    return WellnessCheckIn(
      id: _nonBlankString(map, 'id', 'check-in'),
      timestamp: _date(map, 'timestamp', 'check-in'),
      mood: _moodFromName(_required<String>(map, 'mood', 'check-in')),
      observationTags: uniqueTags,
      // Clamped like any note so an imported or hand-edited file can't store an
      // over-limit note.
      note: WellnessCheckIn.normalizeNote(
        _optional<String>(map, 'note', 'check-in'),
      ),
      intensity: intensity,
      timeAfterEating: timeName == null
          ? null
          : _timeAfterEatingFromName(timeName),
      stage: stageName == null ? null : _stageFromName(stageName),
      endedTrial: _optional<bool>(map, 'endedTrial', 'check-in') ?? false,
    );
  }

  // Case- and whitespace-insensitive: "Cheese", "cheese" and " Cheese " match.
  static String _normalizeName(String name) => name.trim().toLowerCase();

  /// Match key for imported foods: the name within the resolved local category,
  /// so duplicates are per category, not global.
  static String _foodKey(String categoryId, String name) =>
      '$categoryId::${_normalizeName(name)}';

  static TrialStage? _stageFromName(String name) {
    for (final stage in TrialStage.values) {
      if (stage.name == name) return stage;
    }
    return null;
  }

  /// Inverse of [FoodStatus.name]. Statuses are stored by enum name, not the
  /// CSV display label, so JSON round-trips regardless of label wording.
  static FoodStatus _statusFromLabel(String name) {
    for (final status in FoodStatus.values) {
      if (status.name == name) return status;
    }
    throw ImportFormatException(
      'Unrecognized food status "$name".',
      detail: 'status',
    );
  }

  /// Unlike mood/status, an unrecognized bucket (e.g. from a newer version)
  /// becomes null instead of failing the import, since the field is an optional
  /// estimate.
  static TimeAfterEating? _timeAfterEatingFromName(String name) {
    for (final t in TimeAfterEating.values) {
      if (t.name == name) return t;
    }
    return null;
  }

  static CheckInMood _moodFromName(String name) {
    for (final mood in CheckInMood.values) {
      if (mood.name == name) return mood;
    }
    throw ImportFormatException(
      'Unrecognized check-in mood "$name".',
      detail: 'mood',
    );
  }

  String _timestamp() {
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${now.year}${two(now.month)}${two(now.day)}_${two(now.hour)}${two(now.minute)}';
  }

  Future<void> _writeAndShare({
    required String contents,
    required String filename,
  }) async {
    await deleteTempExports();
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$filename');
    await file.writeAsString(contents);

    final l10n = lookupSafeAppLocalizations(_resolveLocale());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        subject: l10n.exportShareSubject,
        sharePositionOrigin: defaultShareOrigin(),
      ),
    );
  }

  Future<bool> _saveToDevice({
    required String contents,
    required String filename,
  }) async {
    final savedUri = await FilePicker.saveFile(
      fileName: filename,
      bytes: Uint8List.fromList(utf8.encode(contents)),
    );
    if (savedUri == null) return false;

    if (savedUri.isScheme('file')) {
      try {
        final target = File.fromUri(savedUri);
        final alreadyWritten =
            await target.exists() && await target.length() > 0;
        if (!alreadyWritten) {
          await target.writeAsString(contents);
        }
      } catch (_) {
        // Already saved via the platform/SAF channel above.
      }
    }
    return true;
  }
}

/// A validated backup ready to apply; plain data so it can be returned from the
/// parsing isolate.
class _ParsedBackup {
  final List<FoodCategory> categories;
  final List<_ParsedFood> foods;
  final List<TrialHistoryEntry> history;

  const _ParsedBackup({
    required this.categories,
    required this.foods,
    required this.history,
  });
}

class _ParsedFood {
  final String id;
  final String name;
  final String categoryId;
  final FoodStatus status;

  const _ParsedFood({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.status,
  });
}
