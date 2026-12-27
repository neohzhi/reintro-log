import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/core/constants/legal_copy.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/repositories/settings_repository_impl.dart';
import 'package:reintro_log/domain/entities/app_settings.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';

void main() {
  late StorageService storage;
  late ProviderContainer container;

  setUp(() async {
    storage = StorageService(
      database: AppDatabase.forTesting(NativeDatabase.memory()),
    );
    await storage.init();
    container = ProviderContainer(
      overrides: [
        settingsRepositoryProvider.overrideWithValue(
          SettingsRepositoryImpl(storage.settingsDao),
        ),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await storage.close();
  });

  test(
    'recordConsent saves consent, age result, time and version together',
    () async {
      final before = DateTime.now().toUtc().millisecondsSinceEpoch;
      await container.read(settingsProvider.notifier).recordConsent();

      final saved = await storage.settingsDao.getSettings();
      expect(saved.hasAcceptedLegalTerms, isTrue);
      expect(saved.hasConfirmedAge, isTrue);
      expect(saved.legalTermsAcceptedVersion, LegalCopy.legalVersion);
      expect(saved.legalTermsAcceptedAtMillis, greaterThanOrEqualTo(before));
      expect(saved.hasCompletedOnboarding, isFalse);
      expect(storage.hasAcceptedCurrentLegalTerms, isTrue);
    },
  );

  test('an early write never replaces stored settings with defaults', () async {
    await storage.settingsDao.saveSettings(
      const AppSettings(themeMode: AppThemeMode.dark),
    );

    // No await on the provider first: the write must wait for stored values.
    await container.read(settingsProvider.notifier).recordConsent();

    final saved = await storage.settingsDao.getSettings();
    expect(saved.themeMode, AppThemeMode.dark);
    expect(saved.hasAcceptedLegalTerms, isTrue);
  });

  test('a stale version needs consent again', () async {
    await storage.settingsDao.saveSettings(
      const AppSettings(
        hasAcceptedLegalTerms: true,
        legalTermsAcceptedVersion: LegalCopy.legalVersion - 1,
        hasCompletedOnboarding: true,
      ),
    );
    expect(storage.hasAcceptedLegalTerms, isTrue);
    expect(storage.hasAcceptedCurrentLegalTerms, isFalse);
  });

  test('Delete All Data clears consent so the gate shows again', () async {
    await container.read(settingsProvider.notifier).recordConsent();
    await storage.clearAll();

    expect(storage.hasAcceptedCurrentLegalTerms, isFalse);
    expect(storage.hasCompletedOnboarding, isFalse);
  });

  test('overlapping settings updates both persist (AUDIT-08)', () async {
    final notifier = container.read(settingsProvider.notifier);
    await container.read(settingsProvider.future);

    await Future.wait([
      notifier.setReducedMotion(true),
      notifier.setLargeText(true),
      notifier.setHighContrast(true),
      notifier.setThemeMode(AppThemeMode.dark),
    ]);

    final saved = await storage.settingsDao.getSettings();
    expect(saved.reducedMotion, isTrue);
    expect(saved.largeText, isTrue);
    expect(saved.highContrast, isTrue);
    expect(saved.themeMode, AppThemeMode.dark);
  });

  test('hasSeenNotificationPrimer is decoupled from OS permission prompt (AUDIT-06)', () async {
    final notifier = container.read(settingsProvider.notifier);
    await container.read(settingsProvider.future);

    await notifier.setHasSeenNotificationPrimer(true);
    var saved = await storage.settingsDao.getSettings();
    expect(saved.hasSeenNotificationPrimer, isTrue);
    expect(saved.hasRequestedNotificationPermission, isFalse);

    await notifier.markNotificationPrompted(osPromptRequested: true);
    saved = await storage.settingsDao.getSettings();
    expect(saved.hasSeenNotificationPrimer, isTrue);
    expect(saved.hasRequestedNotificationPermission, isTrue);
  });
}
