import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/legal_copy.dart';
import '../../../core/providers/repository_providers.dart';
import '../../../domain/entities/app_settings.dart';

class SettingsNotifier extends AsyncNotifier<AppSettings> {
  @override
  Future<AppSettings> build() {
    return ref.read(settingsRepositoryProvider).getSettings();
  }

  Future<void> _update(AppSettings Function(AppSettings current) update) async {
    // Wait for the stored settings rather than falling back to defaults, so an
    // early write can never overwrite them (consent included) with defaults.
    final current = state.value ?? await future;
    final updated = update(current);
    await ref.read(settingsRepositoryProvider).saveSettings(updated);
    state = AsyncData(updated);
  }

  Future<void> setDeveloperMode(bool value) =>
      _update((s) => s.copyWith(developerMode: value));

  /// Turns Developer Mode on and records the warning as acknowledged in one
  /// write. Used the first time, after the warning is confirmed; later toggles
  /// use [setDeveloperMode].
  Future<void> enableDeveloperModeAfterWarning() => _update(
        (s) => s.copyWith(
          developerMode: true,
          hasAcknowledgedDeveloperModeWarning: true,
        ),
      );

  Future<void> setThemeMode(AppThemeMode value) =>
      _update((s) => s.copyWith(themeMode: value));

  Future<void> setLargeText(bool value) =>
      _update((s) => s.copyWith(largeText: value));

  Future<void> setReducedMotion(bool value) =>
      _update((s) => s.copyWith(reducedMotion: value));

  Future<void> setHighContrast(bool value) =>
      _update((s) => s.copyWith(highContrast: value));

  /// Marks the first-launch flow as done so the router stops redirecting to
  /// /onboarding. Called at the end of the starter-kit step (Continue / Skip),
  /// not by the consent gate (see [recordConsent]).
  Future<void> completeOnboarding() =>
      _update((s) => s.copyWith(hasCompletedOnboarding: true));

  /// Records the consent gate's outcome in one write, so consent and the age
  /// result can never be saved half-way: the checkbox was confirmed, the age
  /// gate's birthdate computed to 16 or older (the birthdate itself is never
  /// passed in or stored), and when and for which `LegalCopy.legalVersion`.
  /// Re-confirming therefore means agreeing to the latest text.
  ///
  /// Does not set [AppSettings.hasCompletedOnboarding]: the consent gate is
  /// only the first onboarding step, and every /onboarding/... route counts as
  /// onboarding until [completeOnboarding].
  Future<void> recordConsent() => _update(
        (s) => s.copyWith(
          hasAcceptedLegalTerms: true,
          hasConfirmedAge: true,
          legalTermsAcceptedAtMillis:
              DateTime.now().toUtc().millisecondsSinceEpoch,
          legalTermsAcceptedVersion: LegalCopy.legalVersion,
        ),
      );

  /// Marks the notification-permission priming flow as run, as soon as a
  /// decision is made ("Not Now" or the OS prompt resolves). See
  /// [AppSettings.hasRequestedNotificationPermission].
  Future<void> setHasRequestedNotificationPermission(bool value) =>
      _update((s) => s.copyWith(hasRequestedNotificationPermission: value));
}

final settingsProvider = AsyncNotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);
