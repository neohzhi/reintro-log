/// Centralized UI text for consistent tone and wording across the app.
///
/// Forbidden words (never use): Symptom, Disease, Autoimmune, Flare-up,
/// Treatment, Diagnosis, Medical Condition, Patient, Therapy,
/// Prescription, Cure, Heal, Clinical.
///
/// Preferred vocabulary: Wellness, Food Trial, Check-In, Personal Notes,
/// Observation, Daily Record, Food History, Personal Experience,
/// Lifestyle, Journal.
class UiCopy {
  static const homeTitle = 'Reintro Log';
  static const onboardingTagline =
      'Reintroduce foods with confidence, one stage at a time.';
  static const onboardingReconsentTitle = "We've Updated Our Terms";
  static const onboardingReconsentTagline =
      'Please review and re-confirm the Terms of Service and Privacy '
      'Policy to continue.';
  static const onboardingTrustPrivate = 'Private by Default';
  static const onboardingTrustNotMedical = 'Not Medical Advice';
  static const onboardingAgreementHint = 'Agree to the terms to continue.';
  static const onboardingAgeGateLabel = 'Birth month & year';
  static const onboardingAgeGateHint =
      'Not saved — only used for the age check.';
  static const onboardingAgeGateUnderageBody =
      'Reintro Log is intended for people 16 and older. Please check back '
      'once you meet the minimum age.';
  static const developerModeWarningTitle = 'Enable Developer Mode?';
  static const developerModeWarningBody =
      'Developer Mode shortens stage timers to a few seconds, removing the '
      'waiting period a reaction needs to show up. Use it only for testing, '
      'never during a real reintroduction.';
  static const developerModeWarningConfirm = 'Enable Anyway';
  static const activeTrialScreenTitle = 'Active Trial';
  static const noActiveTrialTitle = 'No Active Food Trial';
  static const noActiveTrialBody = 'Pick a food from your Food Vault to begin.';
  static const startTrialCta = 'Start a Food Trial';

  static const currentStageCheckInsTitle = 'Check-Ins for This Stage';

  static const checkInGoodLabel = 'Felt Good';
  static const checkInNotSureLabel = 'Not Sure';
  static const checkInBadLabel = 'Felt Bad';

  static const checkInScreenTitle = 'Wellness Check-In';
  static const checkInObservationsHeader = 'Personal observations (optional)';
  static const checkInIntensityHeader = 'Intensity (optional)';
  static const checkInTimeHeader = 'Time after eating (optional)';
  static const checkInNotesHeader = 'Personal notes';
  static const checkInNotesLabel = 'Personal Notes (optional)';
  static const checkInNotesHint = 'Note any specific details or context...';
  static const checkInShowLess = 'Show less';
  static const checkInSaveCta = 'Save Check-In';
  static const cancelCta = 'Cancel';

  static const trialHistoryTitle = 'Trial History';
  static const deleteThisTrialConfirmTitle = 'Delete this trial?';
  static const viewFullHistoryCta = 'View Full History';
  static const newCategoryCta = 'New Category';
  static const discardTrialCta = 'Discard Trial';
  static const foodVaultTitle = 'Food Vault';
  static const settingsTitle = 'Settings';
  static const aboutTheAppTitle = 'About the App';
  static const aboutSectionLabel = 'About';

  static const proceedToNextStageCta = 'Continue to Next Stage';
  static const finishTrialCta = 'Finish Food Trial';
  static const proceedWithCautionCta = 'Continue with Caution';
  static const feltBadCautionWarning =
      'You logged "Felt Bad" during this stage. Take a look at your notes '
      'before moving on.';

  static const feedbackEmail = 'neohkaizhi.dev@gmail.com';

  static const aboutWhatItDoes =
      'Reintro Log helps you reintroduce foods after an elimination diet: '
      'step through staged portions, log check-ins, and see what works for '
      'you.';

  static const aboutDeveloperBioTitle = 'Our Mission';
  static const aboutDeveloperBio =
      'Reintro Log makes food reintroduction tracking simple and '
      'stress-free. It stays straightforward and private, keeping your '
      'history and check-ins on your device.';

  static const aboutUncertifiedNotice =
      'This app is not certified, cleared, or approved by the FDA, any Ministry '
      'of Health, or other regulatory body. It is a personal journaling tool. '
      'Please see the Terms of Service for full details.';

  static const legalSectionLabel = 'Legal Information';
  static const termsOfServiceNavTitle = 'Terms of Service';
  static const privacyPolicyNavTitle = 'Privacy Policy';
  static const replayIntroTitle = 'Replay Intro';

  static const stageCompleteTitle = 'Stage complete';
  static const stageCompleteBodyFallback =
      "Your stage timer finished—time for a quick check-in!";
  static String stageCompleteBody(String stagePrompt) =>
      "$stagePrompt is done—time for a quick check-in!";

  static const dailyReminderTitle = 'Time for your check-in';
  static const dailyReminderBody = "Take a moment to log how you feel today.";

  static const notificationPrimerTitle = 'Get a nudge when a stage ends';
  static const notificationPrimerBody =
      'Get stage updates and daily check-in reminders. You can change this '
      'anytime in Settings.';
  static const notificationPrimerEnableCta = 'Enable Notifications';
  static const notificationPrimerNotNowCta = 'Not Now';

  static const starterKitTitle = 'Start your Food Vault';
  static const starterKitBody =
      'Tap a few foods to add them to your Food Vault. You can change them '
      'later.';
  static const starterKitSectionLabel = 'Popular first foods';
  static const starterKitSectionHint = 'Tap to add';
  static const starterKitAddOwnCta = 'Add Your Own';
  static const starterKitSkipCta = 'Skip';
  static String starterKitContinueCta(int count) =>
      count == 0 ? 'Continue' : 'Continue with $count added';
  static String starterKitCountLabel(int count) => count == 1
      ? '1 food added to your Food Vault'
      : '$count foods added to your Food Vault';
  static String starterKitProgressLabel(int added, int total) =>
      '$added of $total added';

  static const tourSkipCta = 'Skip';
  static const tourGetStartedCta = 'Get Started';
  static const tourDoneCta = 'Done';
  static const tourSampleBadge = 'SAMPLE';

  static const firstTrialTitle = 'Start your first trial';
  static const firstTrialBody =
      'Pick a food below to begin your first guided reintroduction.';
  static const firstTrialSkipCta = 'I\'ll start one later';

  static const couldntStartTrial =
      'Couldn\'t start this trial. Please try again.';
  static const deletedFoodName = 'Deleted Food';
  static const clearSearchTooltip = 'Clear search';
  static const statisticsNoTrialsInRangeTitle = 'No trials in this period';
  static const statisticsNoTrialsInRangeBody =
      'Nothing finished in the selected range. Try a longer one.';
  static const statisticsShowAllTime = 'Show All Time';
  static const statisticsShowingAllTime = 'Showing all time';
  static const cancelSelectionTooltip = 'Cancel selection';
  static const selectAllTooltip = 'Select all';
  static const deselectAllTooltip = 'Deselect all';
  static const deleteSelectedTooltip = 'Delete selected';

  static const wellnessDisclaimer =
      'Reintro Log is a personal food journal designed to help you organize and '
      'track your eating experiences. It is not an assessment tool and does '
      'not provide professional guidance. Always consult a qualified professional '
      'before making major dietary or lifestyle changes.';
}
