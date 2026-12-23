enum AppThemeMode { system, light, dark }

class AppSettings {
  final bool developerMode;
  final AppThemeMode themeMode;
  final bool largeText;
  final bool reducedMotion;
  final bool highContrast;
  final bool hasCompletedOnboarding;

  /// True once the in-app notification primer sheet has been shown (or OS
  /// notifications were already enabled). Gates the automatic pre-trial primer
  /// without conflating "Not Now" with having asked the OS.
  final bool hasSeenNotificationPrimer;

  /// True only once the OS permission prompt (`requestPermission`) has been
  /// invoked (or OS notifications were already enabled). Never set when the
  /// user taps "Not Now" on the in-app primer. Live permission state is always
  /// read from the OS.
  final bool hasRequestedNotificationPermission;

  /// True once the person confirmed the consent checkbox. Separate from
  /// [hasCompletedOnboarding], which only means the gate isn't shown again.
  final bool hasAcceptedLegalTerms;

  /// True once a birthdate entered at the age gate computed to 16 or older.
  /// Only this outcome is stored, never the birthdate.
  final bool hasConfirmedAge;

  /// True once the Developer Mode warning has been accepted, so it isn't shown
  /// on every toggle.
  final bool hasAcknowledgedDeveloperModeWarning;

  /// When consent was given, as UTC epoch milliseconds; null until then. A
  /// lightweight audit trail.
  final int? legalTermsAcceptedAtMillis;

  /// The `LegalCopy.legalVersion` that was accepted; null until consent is
  /// given. Compared with the current version (not just
  /// [hasAcceptedLegalTerms]) to decide whether the gate must be shown again.
  final int? legalTermsAcceptedVersion;

  const AppSettings({
    this.developerMode = false,
    this.themeMode = AppThemeMode.system,
    this.largeText = false,
    this.reducedMotion = false,
    this.highContrast = false,
    this.hasCompletedOnboarding = false,
    this.hasSeenNotificationPrimer = false,
    this.hasRequestedNotificationPermission = false,
    this.hasAcceptedLegalTerms = false,
    this.hasConfirmedAge = false,
    this.hasAcknowledgedDeveloperModeWarning = false,
    this.legalTermsAcceptedAtMillis,
    this.legalTermsAcceptedVersion,
  });

  /// Developer Mode collapses every non-zero stage duration to 5 seconds for
  /// QA; a zero duration ([TrialStage.complete]) stays zero.
  Duration effectiveDuration(Duration realDuration) =>
      (developerMode && realDuration > Duration.zero)
      ? const Duration(seconds: 5)
      : realDuration;

  AppSettings copyWith({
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
    // Plain nullable parameter: nothing needs to clear this back to null via
    // copyWith (clearing settings deletes the whole row).
    int? legalTermsAcceptedAtMillis,
    int? legalTermsAcceptedVersion,
  }) => AppSettings(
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
    legalTermsAcceptedAtMillis:
        legalTermsAcceptedAtMillis ?? this.legalTermsAcceptedAtMillis,
    legalTermsAcceptedVersion:
        legalTermsAcceptedVersion ?? this.legalTermsAcceptedVersion,
  );
}
