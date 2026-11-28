import 'package:drift/drift.dart';

import '../../../domain/entities/app_settings.dart';
import '../app_database.dart';
import '../tables/settings_table.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [Settings])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  /// Fired synchronously after a write commits. StorageService uses it to keep
  /// its in-memory `hasCompletedOnboarding` cache current for GoRouter's
  /// synchronous redirect. [watchSettings] isn't used because its stream emits
  /// on a later microtask, which may run after the `context.go('/')` that
  /// follows `await completeOnboarding()`.
  void Function(AppSettings updated)? onSettingsChanged;

  Future<AppSettings> getSettings() async {
    final row = await (select(settings)
          ..where((t) => t.id.equals(Settings.singletonId)))
        .getSingleOrNull();
    return row == null ? const AppSettings() : _toDomain(row);
  }

  Future<void> saveSettings(AppSettings value) async {
    await into(settings).insertOnConflictUpdate(_toCompanion(value));
    onSettingsChanged?.call(value);
  }

  /// Deletes the settings row so the next [getSettings] falls back to `const
  /// AppSettings()`.
  Future<void> clear() async {
    await (delete(settings)..where((t) => t.id.equals(Settings.singletonId)))
        .go();
    onSettingsChanged?.call(const AppSettings());
  }

  /// Not used by any provider yet: settingsProvider updates its own state after
  /// each write.
  Stream<AppSettings> watchSettings() =>
      (select(settings)..where((t) => t.id.equals(Settings.singletonId)))
          .watchSingleOrNull()
          .map((row) => row == null ? const AppSettings() : _toDomain(row));

  AppSettings _toDomain(SettingsRow row) => AppSettings(
        developerMode: row.developerMode,
        themeMode: row.themeMode,
        largeText: row.largeText,
        reducedMotion: row.reducedMotion,
        highContrast: row.highContrast,
        hasCompletedOnboarding: row.hasCompletedOnboarding,
        hasRequestedNotificationPermission:
            row.hasRequestedNotificationPermission,
        hasAcceptedLegalTerms: row.hasAcceptedLegalTerms,
        hasConfirmedAge: row.hasConfirmedAge,
        hasAcknowledgedDeveloperModeWarning:
            row.hasAcknowledgedDeveloperModeWarning,
        legalTermsAcceptedAtMillis: row.legalTermsAcceptedAtMillis,
        legalTermsAcceptedVersion: row.legalTermsAcceptedVersion,
      );

  SettingsCompanion _toCompanion(AppSettings appSettings) =>
      SettingsCompanion.insert(
        id: const Value(Settings.singletonId),
        developerMode: Value(appSettings.developerMode),
        themeMode: Value(appSettings.themeMode),
        largeText: Value(appSettings.largeText),
        reducedMotion: Value(appSettings.reducedMotion),
        highContrast: Value(appSettings.highContrast),
        hasCompletedOnboarding: Value(appSettings.hasCompletedOnboarding),
        hasRequestedNotificationPermission:
            Value(appSettings.hasRequestedNotificationPermission),
        hasAcceptedLegalTerms: Value(appSettings.hasAcceptedLegalTerms),
        hasConfirmedAge: Value(appSettings.hasConfirmedAge),
        hasAcknowledgedDeveloperModeWarning:
            Value(appSettings.hasAcknowledgedDeveloperModeWarning),
        legalTermsAcceptedAtMillis:
            Value(appSettings.legalTermsAcceptedAtMillis),
        legalTermsAcceptedVersion: Value(appSettings.legalTermsAcceptedVersion),
      );
}
