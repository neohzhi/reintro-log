import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/drift/daos/active_trial_dao.dart';
import 'package:reintro_log/data/drift/daos/food_dao.dart';
import 'package:reintro_log/data/drift/daos/settings_dao.dart';
import 'package:reintro_log/data/drift/daos/trial_history_dao.dart';
import 'package:reintro_log/core/constants/legal_copy.dart';

class StorageService {
  final AppDatabase db;

  /// [database] is for tests (an in-memory database).
  StorageService({AppDatabase? database}) : db = database ?? AppDatabase();

  FoodDao get foodDao => db.foodDao;
  ActiveTrialDao get activeTrialDao => db.activeTrialDao;
  TrialHistoryDao get trialHistoryDao => db.trialHistoryDao;
  SettingsDao get settingsDao => db.settingsDao;

  bool _hasCompletedOnboarding = false;
  bool _hasAcceptedLegalTerms = false;
  int? _legalTermsAcceptedVersion;

  /// In-memory mirror of `AppSettings.hasCompletedOnboarding`, kept fresh via
  /// [SettingsDao.onSettingsChanged]. GoRouter's redirect is synchronous and
  /// can't await a query.
  bool get hasCompletedOnboarding => _hasCompletedOnboarding;

  /// Mirror of `AppSettings.hasAcceptedLegalTerms`: consent was given at some
  /// point, for any version. To check it is still valid, use
  /// [hasAcceptedCurrentLegalTerms].
  bool get hasAcceptedLegalTerms => _hasAcceptedLegalTerms;

  /// True only if consent was given for the current `LegalCopy.legalVersion`. A
  /// version bump makes this false even though [hasAcceptedLegalTerms] stays
  /// true; the router uses it to decide whether to show the gate again.
  bool get hasAcceptedCurrentLegalTerms =>
      _hasAcceptedLegalTerms &&
      _legalTermsAcceptedVersion == LegalCopy.legalVersion;

  Future<void> init() async {
    db.settingsDao.onSettingsChanged = (updated) {
      _hasCompletedOnboarding = updated.hasCompletedOnboarding;
      _hasAcceptedLegalTerms = updated.hasAcceptedLegalTerms;
      _legalTermsAcceptedVersion = updated.legalTermsAcceptedVersion;
    };
    final settings = await db.settingsDao.getSettings();
    _hasCompletedOnboarding = settings.hasCompletedOnboarding;
    _hasAcceptedLegalTerms = settings.hasAcceptedLegalTerms;
    _legalTermsAcceptedVersion = settings.legalTermsAcceptedVersion;
  }

  /// Runs [action] in one transaction: all writes commit or none do. Lets a
  /// backup import be all-or-nothing.
  Future<T> runInTransaction<T>(Future<T> Function() action) =>
      db.transaction(action);

  /// Best-effort close, used when startup fails so a retry can reopen the
  /// database. Never throws.
  Future<void> close() async {
    try {
      await db.close();
    } catch (_) {}
  }

  /// Wipes all local data ("Delete All Data"), then compacts the database
  /// file so the deleted rows are not left behind in it.
  Future<void> clearAll() async {
    await db.transaction(() async {
      await db.delete(db.checkInObservationTags).go();
      await db.delete(db.checkIns).go();
      await db.delete(db.trialHistoryTable).go();
      await db.delete(db.activeTrialTable).go();
      await db.delete(db.foods).go();
      await db.delete(db.foodCategories).go();
      await db.settingsDao.clear();
    });
    await db.compactAfterWipe();
  }
}
