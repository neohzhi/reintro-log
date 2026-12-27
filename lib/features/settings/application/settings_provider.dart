import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/core/constants/legal_copy.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/domain/entities/app_settings.dart';

class SettingsNotifier extends AsyncNotifier<AppSettings> {
  /// Serializes read-modify-write updates so overlapping toggles never
  /// overwrite each other with stale state.
  Future<void> _writeQueue = Future<void>.value();

  @override
  Future<AppSettings> build() {
    return ref.read(settingsRepositoryProvider).getSettings();
  }

  Future<void> _update(AppSettings Function(AppSettings current) update) {
    final next = _writeQueue.then((_) async {
      // Wait for the stored settings rather than falling back to defaults, so
      // an early write can never overwrite them (consent included) with
      // defaults.
      final current = state.value ?? await future;
      final updated = update(current);
      await ref.read(settingsRepositoryProvider).saveSettings(updated);
      if (ref.mounted) state = AsyncData(updated);
    });
    // Swallow errors on the queue tail so a failed write never poisons later
    // updates, while the caller still awaits `next` and receives the error.
    _writeQueue = next.then<void>((_) {}, onError: (_) {});
    return next;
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
      legalTermsAcceptedAtMillis: DateTime.now().toUtc().millisecondsSinceEpoch,
      legalTermsAcceptedVersion: LegalCopy.legalVersion,
    ),
  );

  /// Marks the in-app notification primer sheet as shown without setting
  /// [AppSettings.hasRequestedNotificationPermission] (so "Not Now" never
  /// locks out the native OS permission prompt).
  Future<void> setHasSeenNotificationPrimer(bool value) =>
      _update((s) => s.copyWith(hasSeenNotificationPrimer: value));

  /// Atomically marks the primer as seen and, when [osPromptRequested] is
  /// true, marks the native OS prompt as requested.
  Future<void> markNotificationPrompted({required bool osPromptRequested}) =>
      _update(
        (s) => s.copyWith(
          hasSeenNotificationPrimer: true,
          hasRequestedNotificationPermission: osPromptRequested
              ? true
              : s.hasRequestedNotificationPermission,
        ),
      );

  /// Marks whether the native OS notification permission prompt has been
  /// invoked. See [AppSettings.hasRequestedNotificationPermission].
  Future<void> setHasRequestedNotificationPermission(bool value) =>
      _update((s) => s.copyWith(hasRequestedNotificationPermission: value));
}

final settingsProvider = AsyncNotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);
