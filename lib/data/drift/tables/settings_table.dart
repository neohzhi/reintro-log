import 'package:drift/drift.dart';

import 'package:reintro_log/domain/entities/app_settings.dart';

@DataClassName('SettingsRow')
class Settings extends Table {
  static const singletonId = 0;

  IntColumn get id =>
      integer().withDefault(const Constant(Settings.singletonId))();

  BoolColumn get developerMode =>
      boolean().withDefault(const Constant(false))();

  TextColumn get themeMode => text()
      .map(const EnumNameConverter(AppThemeMode.values))
      .withDefault(Constant(AppThemeMode.system.name))();

  BoolColumn get largeText => boolean().withDefault(const Constant(false))();
  BoolColumn get reducedMotion =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get highContrast => boolean().withDefault(const Constant(false))();
  BoolColumn get hasCompletedOnboarding =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get hasSeenNotificationPrimer =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get hasRequestedNotificationPermission =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get hasAcceptedLegalTerms =>
      boolean().withDefault(const Constant(false))();

  /// Only the age-gate outcome is stored, never the birthdate.
  BoolColumn get hasConfirmedAge =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get hasAcknowledgedDeveloperModeWarning =>
      boolean().withDefault(const Constant(false))();

  /// UTC epoch milliseconds when consent was given; null until then.
  IntColumn get legalTermsAcceptedAtMillis => integer().nullable()();

  IntColumn get legalTermsAcceptedVersion => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
