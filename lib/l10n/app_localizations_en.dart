// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Reintro Log';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonSave => 'Save';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonRename => 'Rename';

  @override
  String get commonClose => 'Close';

  @override
  String get commonDone => 'Done';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonSkip => 'Skip';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonTryAgain => 'Try Again';

  @override
  String get commonLoading => 'Loading';

  @override
  String get commonDetails => 'Details';

  @override
  String get commonError => 'Error';

  @override
  String get commonSelect => 'Select';

  @override
  String get commonSaving => 'Saving';

  @override
  String get commonAdding => 'Adding';

  @override
  String get commonErrorLoadTitle => 'Couldn\'t load this';

  @override
  String get commonErrorLoadBody =>
      'This couldn\'t be loaded. Please try again.';

  @override
  String get commonInlineLoadError => 'This couldn\'t be loaded.';

  @override
  String get commonClearSearchTooltip => 'Clear search';

  @override
  String get commonCancelSelectionTooltip => 'Cancel selection';

  @override
  String get commonSelectAllTooltip => 'Select all';

  @override
  String get commonDeselectAllTooltip => 'Deselect all';

  @override
  String get commonDeleteSelectedTooltip => 'Delete selected';

  @override
  String commonSelectedCountTitle(int count) {
    return '$count selected';
  }

  @override
  String get commonActionCannotBeUndone => 'This action cannot be undone.';

  @override
  String get commonCopiedToClipboard => 'Copied to clipboard.';

  @override
  String get commonEmailCopied => 'Email address copied.';

  @override
  String get commonNotSelected => 'Not selected';

  @override
  String get commonDeletedFoodName => 'Deleted Food';

  @override
  String get commonFoodUnavailable => 'Food unavailable';

  @override
  String get navActiveTrial => 'Active Trial';

  @override
  String get navFoodVault => 'Food Vault';

  @override
  String get navStatistics => 'Statistics';

  @override
  String get navSettings => 'Settings';

  @override
  String get statusSuccessful => 'Successful';

  @override
  String get statusNeedsReview => 'Needs Review';

  @override
  String get statusUntested => 'Untested';

  @override
  String statusSemantics(String label) {
    return 'Status: $label';
  }

  @override
  String get stagePromptHalfTeaspoon => 'Reference portion: ½ teaspoon';

  @override
  String get stagePromptOneTeaspoon => 'Reference portion: 1 teaspoon';

  @override
  String get stagePromptOneAndHalfTeaspoon => 'Reference portion: 1½ teaspoons';

  @override
  String get stagePromptFiveDayObservation =>
      'Reference portion: normal serving';

  @override
  String get stagePromptComplete => 'Food Trial Complete';

  @override
  String get stageShortHalfTeaspoon => '½ Teaspoon';

  @override
  String get stageShortOneTeaspoon => '1 Teaspoon';

  @override
  String get stageShortOneAndHalfTeaspoon => '1½ Teaspoons';

  @override
  String get stageShortFiveDayObservation => 'Normal Serving';

  @override
  String get stageShortComplete => 'Trial Complete';

  @override
  String get stageButtonStart15Min => 'Start 15 Minute Timer';

  @override
  String get stageButtonStart2Hour => 'Start 2 Hour Timer';

  @override
  String get stageButtonStart5Day => 'Start 5 Day Timer';

  @override
  String stageGroupHeader(int stageNumber, String stageLabel) {
    return 'Stage $stageNumber: $stageLabel';
  }

  @override
  String get stageOtherCheckIns => 'Other Check-Ins';

  @override
  String get moodFeltGood => 'Felt Good';

  @override
  String get moodNotSure => 'Not Sure';

  @override
  String get moodFeltBad => 'Felt Bad';

  @override
  String get moodEndTrial => 'End Trial';

  @override
  String get timeAfterUnder30Min => '< 30 min';

  @override
  String get timeAfter30To60Min => '30–60 min';

  @override
  String get timeAfter1To2Hrs => '1–2 hrs';

  @override
  String get timeAfter2To4Hrs => '2–4 hrs';

  @override
  String get timeAfter4To8Hrs => '4–8 hrs';

  @override
  String get timeAfterOver8Hrs => '8+ hrs';

  @override
  String timeAfterEatingDisplay(String duration) {
    return '$duration after eating';
  }

  @override
  String get intensityLevel1 => 'Slight';

  @override
  String get intensityLevel2 => 'Mild';

  @override
  String get intensityLevel3 => 'Moderate';

  @override
  String get intensityLevel4 => 'Strong';

  @override
  String get intensityLevel5 => 'Intense';

  @override
  String get obsTagLowEnergy => 'Low Energy';

  @override
  String get obsTagBrainFog => 'Brain Fog';

  @override
  String get obsTagDigestiveDiscomfort => 'Digestive Discomfort';

  @override
  String get obsTagJointDiscomfort => 'Joint Discomfort';

  @override
  String get obsTagSkinReaction => 'Skin Reaction';

  @override
  String get obsTagSleepDisruption => 'Sleep Disruption';

  @override
  String get obsTagMoodChange => 'Mood Change';

  @override
  String get obsTagHeadache => 'Headache';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get dateRangeLast30Days => 'Last 30 Days';

  @override
  String get dateRange6Months => '6 Months';

  @override
  String get dateRangeAllTime => 'All Time';

  @override
  String countdownDaysHours(int days, int hours) {
    return '${days}d ${hours}h';
  }

  @override
  String countdownHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAppearanceSection => 'Appearance';

  @override
  String get settingsThemeSemantics => 'Theme';

  @override
  String get settingsLanguageTitle => 'Language';

  @override
  String get languageSystemDefault => 'System default';

  @override
  String languageSystemDefaultSubtitle(String resolvedLanguage) {
    return 'Using $resolvedLanguage';
  }

  @override
  String languageAccordionSemantics(String language) {
    return 'Language, currently $language';
  }

  @override
  String languageChangedAnnouncement(String language) {
    return 'Language changed to $language';
  }

  @override
  String get settingsAccessibilitySection => 'Accessibility';

  @override
  String get settingsReduceMotion => 'Reduce Motion';

  @override
  String get settingsLargeText => 'Large Text';

  @override
  String get settingsIncreaseContrast => 'Increase Contrast';

  @override
  String get settingsDataBackupSection => 'Data & Backup';

  @override
  String get settingsBackUpAllData => 'Back Up All Data';

  @override
  String get settingsExportCsv => 'Export as Spreadsheet';

  @override
  String get settingsImportData => 'Import Data';

  @override
  String get settingsDeleteAllData => 'Delete All Data';

  @override
  String get settingsExporting => 'Exporting…';

  @override
  String get settingsImporting => 'Importing…';

  @override
  String get settingsDeleting => 'Deleting…';

  @override
  String get settingsNotificationsSection => 'Notifications';

  @override
  String get settingsNotificationsError =>
      'Couldn\'t read notification settings.';

  @override
  String get settingsAlertsTitle => 'Stage & Check-In Alerts';

  @override
  String get settingsAlertsTurnOnInOs => 'Turn on in system settings';

  @override
  String get settingsAlertsSubtitle =>
      'Allow reminders for stage timers and daily check-ins';

  @override
  String get settingsEnable => 'Enable';

  @override
  String get settingsAllowedBadge => 'Allowed';

  @override
  String get settingsAboutSection => 'About';

  @override
  String get settingsAboutTheApp => 'About the App';

  @override
  String get settingsReplayIntro => 'Replay Intro';

  @override
  String settingsVersionLabel(String version) {
    return 'VERSION $version';
  }

  @override
  String get settingsSaveError =>
      'Couldn\'t save that setting. Please try again.';

  @override
  String get settingsNotificationUpdateError =>
      'Couldn\'t update notification settings. Please try again.';

  @override
  String get settingsExportDialogTitle => 'Export';

  @override
  String get settingsExportSaveToDevice => 'Save to device';

  @override
  String get settingsExportShare => 'Share';

  @override
  String get settingsSaved => 'Saved.';

  @override
  String get settingsExportFailed => 'Export failed. Please try again.';

  @override
  String get settingsImportConfirmTitle => 'Import data?';

  @override
  String get settingsImportConfirmMessage =>
      'Foods, categories, and trial history from the backup are added to this device. Matching entries are overwritten.';

  @override
  String get settingsImportChooseFile => 'Choose File';

  @override
  String settingsImportSuccess(int foods, int categories, int trials) {
    String _temp0 = intl.Intl.pluralLogic(
      foods,
      locale: localeName,
      other: '$foods foods',
      one: '1 food',
    );
    String _temp1 = intl.Intl.pluralLogic(
      categories,
      locale: localeName,
      other: '$categories categories',
      one: '1 category',
    );
    String _temp2 = intl.Intl.pluralLogic(
      trials,
      locale: localeName,
      other: '$trials trial history entries',
      one: '1 trial history entry',
    );
    return 'Imported $_temp0, $_temp1, and $_temp2.';
  }

  @override
  String get settingsImportFailed => 'Import failed. Please try again.';

  @override
  String get settingsDeleteAllTitle => 'Delete all data?';

  @override
  String get settingsDeleteAllMessage =>
      'Permanently erases your journal and settings from this app. This can\'t be undone. Backup files you exported or shared are kept wherever you saved or sent them and are not deleted.';

  @override
  String get settingsDeleteAllConfirm => 'Delete Everything';

  @override
  String get settingsDeleteAllFailed =>
      'Failed to delete data. Please try again.';

  @override
  String get startupErrorTitle => 'Reintro Log couldn\'t start';

  @override
  String get startupErrorBody =>
      'Your saved data hasn\'t been changed. Please try again. If it keeps happening, restart your phone. Please don’t uninstall the app, as that would delete your saved data.';

  @override
  String get startupErrorTryAgain => 'Try again';

  @override
  String get startupErrorCopyDetails => 'Copy details';

  @override
  String get startupErrorDetailsCopied => 'Details copied';

  @override
  String get homeTitle => 'Active Trial';

  @override
  String get homeTrialOptionsTooltip => 'Trial options';

  @override
  String get homeDiscardTrialCta => 'Discard Trial';

  @override
  String get homeNoActiveTrialTitle => 'No Active Food Trial';

  @override
  String get homeNoActiveTrialBody =>
      'Pick a food from your Food Vault to begin.';

  @override
  String get homeStartTrialCta => 'Start a Food Trial';

  @override
  String get homeStartTimerError =>
      'Couldn\'t start the timer. Please try again.';

  @override
  String get homeAdvanceStageError =>
      'Couldn\'t move to the next stage. Please try again.';

  @override
  String get homeDiscardTrialTitle => 'Discard this food trial?';

  @override
  String get homeDiscardTrialMessage =>
      'Discards all progress without saving it to history. The food\'s status stays unchanged.';

  @override
  String get homeKeepGoing => 'Keep Going';

  @override
  String get homeDiscardTrialError =>
      'Couldn\'t discard this trial. Please try again.';

  @override
  String get homeMarkSuccessful => 'Mark Successful';

  @override
  String homeEndTrialConfirmTitle(String label) {
    return '$label?';
  }

  @override
  String get homeEndTrialSuccessfulMessage =>
      'This closes the trial and marks this food as successful in your Food Vault.';

  @override
  String get homeEndTrialNeedsReviewMessage =>
      'This closes the trial and marks this food as needing review in your Food Vault.';

  @override
  String get homeUpdateTrialError =>
      'Couldn\'t update this trial. Please try again.';

  @override
  String get homeStageCheckInsTitle => 'Stage check-ins';

  @override
  String homeLoggedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logged',
      zero: '0 logged',
    );
    return '$_temp0';
  }

  @override
  String get homeNoStageCheckInsYet => 'No check-ins for this stage yet.';

  @override
  String get homeCurrentFoodTrialLabel => 'Current food trial';

  @override
  String get homeCompleteBadge => 'Complete';

  @override
  String homeStageProgressBadge(int current, int total) {
    return 'Stage $current of $total';
  }

  @override
  String homeAllStagesCompleteSemantics(int total) {
    return 'All $total stages complete';
  }

  @override
  String homeStageProgressSemantics(int current, int total, String stageLabel) {
    return 'Stage $current of $total: $stageLabel';
  }

  @override
  String get homeStageTimerHeader => 'Stage observation timer';

  @override
  String get homeTimerRemaining => 'Remaining';

  @override
  String homeTimeRemainingSemantics(String duration) {
    return 'Time remaining $duration';
  }

  @override
  String get homeTimerInProgress => 'In progress…';

  @override
  String get homeProceedToNextStage => 'Continue to Next Stage';

  @override
  String get homeFinishTrial => 'Finish Food Trial';

  @override
  String get homeProceedWithCaution => 'Continue with Caution';

  @override
  String get homeFeltBadCautionWarning =>
      'You logged \"Felt Bad\" during this stage. Take a look at your notes before moving on.';

  @override
  String get homeLogCheckInCta => 'Log Check-In';

  @override
  String get homeTrialCompleteTitle => 'Food Trial Complete';

  @override
  String get homeTrialCompleteQuestion => 'How did this food go overall?';

  @override
  String get homeSavingOutcomeSemantics => 'Saving trial outcome';

  @override
  String get dayProgressCompleteTitle => '5-Day Observation Complete';

  @override
  String dayProgressTitle(int current, int total) {
    return 'Day $current of $total';
  }

  @override
  String get dayProgressAllObserved => 'All 5 days observed';

  @override
  String dayProgressRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String get dayProgressCompleteSemantics => 'All 5 observation days complete';

  @override
  String dayProgressSemantics(int current, int total) {
    return 'Day $current of $total in the observation window';
  }

  @override
  String get foodVaultTitle => 'Food Vault';

  @override
  String get foodVaultFilterAll => 'All Foods';

  @override
  String get foodVaultManageCategoriesTooltip => 'Manage Categories';

  @override
  String get foodVaultSearchHint => 'Search foods or categories';

  @override
  String get foodVaultAddFoodTooltip => 'Add Food';

  @override
  String get foodVaultNoSearchTitle => 'No foods found';

  @override
  String foodVaultNoSearchAllBody(String query) {
    return 'Nothing in your Food Vault matches \"$query\" by name or category.';
  }

  @override
  String foodVaultNoSearchFilterBody(String filter, String query) {
    return 'Nothing in \"$filter\" matches \"$query\" by name or category.';
  }

  @override
  String get foodVaultEmptyAllTitle => 'No foods yet';

  @override
  String get foodVaultEmptyAllBody =>
      'Add a food to get started tracking reintroductions.';

  @override
  String get foodVaultEmptyUntestedTitle => 'No untested foods yet';

  @override
  String get foodVaultEmptyUntestedBody =>
      'Foods you add will start out here, untested.';

  @override
  String get foodVaultEmptySuccessfulTitle => 'No successful foods yet';

  @override
  String get foodVaultEmptySuccessfulBody =>
      'Foods that complete a full trial will land here.';

  @override
  String get foodVaultEmptyReviewTitle => 'Nothing needs review';

  @override
  String get foodVaultEmptyReviewBody =>
      'Foods from an ended trial will show up here.';

  @override
  String get foodDeleteActiveTrialBlocked =>
      'This food has an active trial running. End or discard that trial first.';

  @override
  String foodDeleteError(String name) {
    return 'Couldn\'t delete \"$name\". Please try again.';
  }

  @override
  String foodDeleteConfirmTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get foodDeleteConfirmMessage =>
      'Removes it from your Food Vault. Trial history is kept.';

  @override
  String foodBulkDeleteConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count foods?',
      one: 'Delete 1 food?',
    );
    return '$_temp0';
  }

  @override
  String foodBulkDeleteConfirmMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Removes the selected foods from your Food Vault. Trial history is kept.',
      one: 'Removes the selected food from your Food Vault. Trial history is kept.',
    );
    return '$_temp0';
  }

  @override
  String foodBulkDeleteSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count foods have an active trial running. End or discard that trial first.',
      one: '1 food has an active trial running. End or discard that trial first.',
    );
    return '$_temp0';
  }

  @override
  String get foodBulkDeleteError =>
      'Couldn\'t delete the selected foods. Please try again.';

  @override
  String foodMoreOptionsTooltip(String name) {
    return 'More options for $name';
  }

  @override
  String get foodDetailTitle => 'Food Details';

  @override
  String get foodDetailEditTooltip => 'Edit Food';

  @override
  String get foodDetailDeleteTooltip => 'Delete Food';

  @override
  String get foodDetailDeleteBlockedTooltip =>
      'End or discard the active trial first';

  @override
  String get foodDetailMissing => 'This food no longer exists.';

  @override
  String get foodDetailDeleteError =>
      'Couldn\'t delete this food. Please try again.';

  @override
  String get foodDetailStartingTrialSemantics => 'Starting trial';

  @override
  String get foodDetailTrialOngoing => 'Trial Ongoing…';

  @override
  String get foodDetailFinishCurrentFirst => 'Finish your current trial first';

  @override
  String get foodDetailHistoryTitle => 'Trial History';

  @override
  String get foodDetailViewFullHistory => 'View Full History';

  @override
  String get foodDetailLoadingHistorySemantics => 'Loading trial history';

  @override
  String get foodDetailHistoryLoadError => 'Trial history couldn\'t be loaded.';

  @override
  String get foodDetailNoPastTrialsTitle => 'No past trials yet';

  @override
  String get foodDetailNoPastTrialsBody =>
      'Once you run a trial for this food, it\'ll show up here.';

  @override
  String get foodDetailDeleteTrialAction => 'Delete trial';

  @override
  String get categoriesTitle => 'Manage Categories';

  @override
  String get categoriesNewCta => 'New Category';

  @override
  String get categoriesEmptyTitle => 'No categories yet';

  @override
  String get categoriesEmptyBody => 'Your categories appear here.';

  @override
  String get categoriesSearchHint => 'Search categories';

  @override
  String get categoriesNoSearchTitle => 'No categories found';

  @override
  String categoriesNoSearchBody(String query) {
    return 'Nothing matches \"$query\".';
  }

  @override
  String categoryDeleteConfirmTitle(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get categoryDeleteConfirmMessage => 'This cannot be undone.';

  @override
  String get categoryDeleteInUse =>
      'This category still has foods in it. Move or delete those first.';

  @override
  String categoryDeleteError(String name) {
    return 'Couldn\'t delete \"$name\". Please try again.';
  }

  @override
  String categoryBulkDeleteConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count categories?',
      one: 'Delete 1 category?',
    );
    return '$_temp0';
  }

  @override
  String categoryBulkDeleteSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count categories still have foods in them. Move or delete those first.',
      one: '1 category still has foods in it. Move or delete those first.',
    );
    return '$_temp0';
  }

  @override
  String get categoryBulkDeleteError =>
      'Couldn\'t delete the selected categories. Please try again.';

  @override
  String get addCategoryRenameTitle => 'Rename Category';

  @override
  String get addCategoryDiscardHint => 'Tap Cancel to discard this category.';

  @override
  String get addCategoryNameLabel => 'Category name';

  @override
  String get addCategoryNameHint => 'e.g. Nightshades';

  @override
  String get addCategoryValidationEmpty => 'Enter a category name.';

  @override
  String addCategoryValidationDuplicate(String name) {
    return 'A category named \"$name\" already exists.';
  }

  @override
  String addCategorySaveError(String name) {
    return 'Couldn\'t save \"$name\". Please try again.';
  }

  @override
  String get addFoodTitle => 'Add Food';

  @override
  String get addFoodEditTitle => 'Edit Food';

  @override
  String get addFoodDiscardHint => 'Tap Cancel to discard this food.';

  @override
  String get addFoodNameLabel => 'Food name';

  @override
  String get addFoodNameHint => 'e.g. White Rice';

  @override
  String get addFoodCategoryLabel => 'Category';

  @override
  String get addFoodCategoriesLoadError => 'Categories couldn\'t be loaded.';

  @override
  String get addFoodCategoryRequired =>
      'Choose a category, or tap \"New Category\" to add one.';

  @override
  String get addFoodValidationEmpty => 'Enter a food name.';

  @override
  String addFoodValidationDuplicate(String name) {
    return 'A food named \"$name\" already exists.';
  }

  @override
  String addFoodSaveError(String name) {
    return 'Couldn\'t save \"$name\". Please try again.';
  }

  @override
  String addFoodSearchCategoriesCount(int count) {
    return 'Search $count categories';
  }

  @override
  String addFoodNoCategoriesMatch(String query) {
    return 'No categories match \"$query\".';
  }

  @override
  String get startTrialEmptyVaultBody =>
      'Add a food to your Food Vault before starting a trial.';

  @override
  String get startTrialGoToVault => 'Go to Food Vault';

  @override
  String startTrialNoMatchCategory(String query) {
    return 'Nothing matches \"$query\" in the selected category.';
  }

  @override
  String get startTrialNoFoodsInCategory =>
      'No foods in the selected category.';

  @override
  String get couldntStartTrial =>
      'Couldn\'t start this trial. Please try again.';

  @override
  String get pastTrialDialogTitle => 'Past Trial on This Food';

  @override
  String get pastTrialStartNew => 'Start New Trial';

  @override
  String pastTrialSummarySuccessful(String foodName) {
    return 'You previously completed a trial on $foodName with no concerns noted.';
  }

  @override
  String pastTrialSummaryWithTag(String foodName, String tag) {
    return 'You previously ended a trial on $foodName. Your most common observation was \"$tag\".';
  }

  @override
  String pastTrialSummaryNeedsLook(String foodName) {
    return 'You previously ended a trial on $foodName that needed a closer look.';
  }

  @override
  String get checkInTitle => 'Wellness Check-In';

  @override
  String checkInStagePrompt(int stageNumber, String stageLabel) {
    return 'Log your current experience during Stage $stageNumber: $stageLabel.';
  }

  @override
  String get checkInHowFeeling => 'How are you feeling?';

  @override
  String get checkInObservationsHeader => 'Personal observations (optional)';

  @override
  String get checkInIntensityHeader => 'Intensity (optional)';

  @override
  String get checkInTimeHeader => 'Time after eating (optional)';

  @override
  String get checkInNotesHeader => 'Personal notes';

  @override
  String get checkInNotesLabel => 'Personal Notes (optional)';

  @override
  String get checkInNotesHint => 'Note any specific details or context...';

  @override
  String checkInMoreTags(int count) {
    return '$count more';
  }

  @override
  String get checkInShowLess => 'Show less';

  @override
  String get checkInSaveCta => 'Save Check-In';

  @override
  String get checkInEndTrialSwitch => 'End this trial and mark Needs Review';

  @override
  String get checkInDiscardTitle => 'Discard check-in?';

  @override
  String get checkInDiscardMessage =>
      'Your notes and observations won\'t be saved.';

  @override
  String get checkInDiscardConfirm => 'Discard';

  @override
  String get checkInKeepEditing => 'Keep Editing';

  @override
  String get checkInSaveError => 'Couldn\'t save check-in. Please try again.';

  @override
  String get checkInEndTrialError => 'Couldn\'t end trial. Please try again.';

  @override
  String get checkInEmergencyGuidance =>
      'If you have trouble breathing, swelling of the face or throat, or feel faint, seek emergency care right away.';

  @override
  String get checkInSaveAndEndTrialCta => 'Save & End Trial';

  @override
  String get checkInEndTrialConfirmTitle => 'End this trial?';

  @override
  String get checkInEndTrialConfirmMessage =>
      'This will save your check-in, close the active trial, and mark this food as Needs Review.';

  @override
  String get intensitySemanticsUnset => 'Intensity, optional';

  @override
  String intensitySemanticsSet(String label) {
    return 'Intensity, optional, currently $label';
  }

  @override
  String intensityPillSemantics(String label, int level) {
    return '$label, intensity $level of 5';
  }

  @override
  String get timeAfterSemanticsUnset => 'Time after eating, optional';

  @override
  String timeAfterSemanticsSet(String label) {
    return 'Time after eating, optional, currently $label';
  }

  @override
  String checkInIntensityBadge(int level) {
    return 'Intensity $level/5';
  }

  @override
  String get currentStageCheckInsTitle => 'Check-Ins for This Stage';

  @override
  String get currentStageCheckInsEmptyTitle => 'No check-ins for this stage';

  @override
  String get currentStageCheckInsEmptyBody =>
      'Check-ins for this stage appear here.';

  @override
  String timelineSheetTitle(String foodName) {
    return '$foodName: Check-In History';
  }

  @override
  String get timelineLoadError => 'Check-in history couldn\'t be loaded.';

  @override
  String get timelineEmptyTitle => 'No check-ins logged yet';

  @override
  String get timelineEmptyBody => 'Check-ins for this food appear here.';

  @override
  String timelineCurrentTrialTitle(String date) {
    return 'Current Trial (Began $date)';
  }

  @override
  String get timelineCurrentTrialEmpty =>
      'No check-ins logged for this trial yet.';

  @override
  String timelinePreviousTrialTitle(String startDate, String endDate) {
    return 'Previous Trial ($startDate – $endDate)';
  }

  @override
  String get timelinePreviousTrialEmpty =>
      'No check-ins were logged during this trial.';

  @override
  String get checkInEditAction => 'Edit check-in';

  @override
  String get checkInDeleteAction => 'Delete check-in';

  @override
  String get checkInDeleteConfirmTitle => 'Delete this check-in?';

  @override
  String get checkInDeleteError =>
      'Couldn\'t delete this check-in. Please try again.';

  @override
  String get editCheckInTitle => 'Edit Check-In';

  @override
  String get editCheckInDiscardHint => 'Tap Cancel to discard these changes.';

  @override
  String get editCheckInObservationsLabel => 'Observations';

  @override
  String get editCheckInIntensityLabel => 'Intensity';

  @override
  String get editCheckInTimeLabel => 'Time After Eating';

  @override
  String get editCheckInSaveError =>
      'Couldn\'t save this check-in. Please try again.';

  @override
  String get trialHistoryDetailDeletedFood =>
      'Removed from Food Vault, history preserved';

  @override
  String get trialHistoryDetailLoadError =>
      'This trial\'s history couldn\'t be loaded.';

  @override
  String get trialHistoryDetailUnavailable =>
      'This trial is no longer available.';

  @override
  String get trialHistoryDetailEmpty => 'No check-ins logged';

  @override
  String get historyEmptyTitle => 'No Completed Trials Yet';

  @override
  String get historyEmptyBody =>
      'Finished trials appear here with their outcome.';

  @override
  String get historyFoodDeletedKept => 'Food deleted, history kept';

  @override
  String get historyDeleteTrialConfirmTitle => 'Delete this trial?';

  @override
  String historyDeleteTrialConfirmMessage(String foodName) {
    return 'Removes this $foodName trial and its check-ins. This can\'t be undone.';
  }

  @override
  String get historyDeleteTrialError =>
      'Couldn\'t delete this trial. Please try again.';

  @override
  String historyBulkDeleteConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Delete $count trials?',
      one: 'Delete 1 trial?',
    );
    return '$_temp0';
  }

  @override
  String historyBulkDeleteConfirmMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Removes the selected trials and check-ins. This can\'t be undone.',
      one: 'Removes the selected trial and check-ins. This can\'t be undone.',
    );
    return '$_temp0';
  }

  @override
  String get historyBulkDeleteError =>
      'Couldn\'t delete the selected trials. Please try again.';

  @override
  String historyTodayAt(String time) {
    return 'Today at $time';
  }

  @override
  String historyYesterdayAt(String time) {
    return 'Yesterday at $time';
  }

  @override
  String historyDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String historyCheckInCountTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count check-ins',
      one: '1 check-in',
      zero: '0 check-ins',
    );
    return '$_temp0';
  }

  @override
  String get statisticsTitle => 'Statistics';

  @override
  String get statisticsEmptyTitle => 'No Statistics Yet';

  @override
  String get statisticsEmptyBody =>
      'Complete a trial to see your results here.';

  @override
  String get statisticsTimeRangeSemantics => 'Time range filter';

  @override
  String get statisticsNoTrialsInRangeTitle => 'No trials in this period';

  @override
  String get statisticsNoTrialsInRangeBody =>
      'Nothing finished in the selected range. Try a longer one.';

  @override
  String get statisticsShowAllTime => 'Show All Time';

  @override
  String get statisticsShowingAllTime => 'Showing all time';

  @override
  String get statisticsKpiTotalTrials => 'Total Trials';

  @override
  String get statisticsKpiSuccessRate => 'Success Rate';

  @override
  String get statisticsKpiCheckInsLogged => 'Check-ins Logged';

  @override
  String get statisticsKpiAvgCheckIns => 'Avg Check-ins / Trial';

  @override
  String get statisticsOutcomeDistributionTitle => 'Outcome Distribution';

  @override
  String statisticsOutcomeDistributionSemantics(int total, String summary) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total trials',
      one: '1 trial',
    );
    return 'Outcome distribution across $_temp0. $summary.';
  }

  @override
  String get statisticsIntensityTitle => 'Intensity by Outcome';

  @override
  String get statisticsIntensitySubtitle => 'Average of 1–5 ratings';

  @override
  String statisticsRatedCheckInsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rated check-ins',
      one: '1 rated check-in',
    );
    return '$_temp0';
  }

  @override
  String get statisticsNoRatingsLogged => 'No ratings logged yet';

  @override
  String statisticsIntensityRowSemantics(
    String label,
    String average,
    String sampleNote,
  ) {
    return '$label, average intensity $average of 5, from $sampleNote';
  }

  @override
  String get statisticsTopObservationsTitle => 'Top Reported Observations';

  @override
  String get statisticsTopObservationsSubtitle => 'From Needs Review trials';

  @override
  String get statisticsTopObservationsEmpty =>
      'Observations from Needs Review trials appear here.';

  @override
  String statisticsObservationLoggedSemantics(String tag, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: '1 time',
    );
    return '$tag, logged $_temp0';
  }

  @override
  String get statisticsReactionTimingTitle => 'Reaction Timing';

  @override
  String get statisticsReactionTimingSubtitle =>
      'Time after eating, Needs Review trials';

  @override
  String get statisticsReactionTimingEmpty =>
      'Log when a reaction showed up after eating to see timing.';

  @override
  String statisticsReactionTimingSemantics(String summary) {
    return 'Reaction timing across rated reactions. $summary.';
  }

  @override
  String statisticsReactionTimingEntrySemantics(String label, int percent) {
    return '$label: $percent percent';
  }

  @override
  String get statisticsCategoryPerfTitle => 'Category Performance';

  @override
  String get statisticsCategoryPerfEmpty =>
      'Complete trials in a few categories to compare them.';

  @override
  String statisticsCategoryPerfSemantics(
    String categoryName,
    int percent,
    int successful,
    int total,
  ) {
    return '$categoryName, $percent percent success rate, $successful of $total trials successful';
  }

  @override
  String get onboardingTagline =>
      'Reintroduce foods with confidence, one stage at a time.';

  @override
  String get onboardingReconsentTitle => 'We\'ve Updated Our Terms';

  @override
  String get onboardingReconsentTagline =>
      'Please review and re-confirm the Terms of Service and Privacy Policy to continue.';

  @override
  String get onboardingTrustPrivate => 'Private by Default';

  @override
  String get onboardingTrustNotMedical => 'Not Medical Advice';

  @override
  String get onboardingAgreementHint => 'Agree to the terms to continue.';

  @override
  String get onboardingAgeGateLabel => 'Birth month & year';

  @override
  String onboardingAgeGateValue(String label, String month, int year) {
    return '$label: $month $year';
  }

  @override
  String get onboardingAgeGateHint => 'Not saved. Only used for the age check.';

  @override
  String get onboardingAgeGateUnderageBody =>
      'Reintro Log is intended for people 16 and older. Please check back once you meet the minimum age.';

  @override
  String get onboardingBirthMonthSemantics => 'Birth month';

  @override
  String get onboardingBirthYearSemantics => 'Birth year';

  @override
  String onboardingBirthYearRangeError(int minYear, int maxYear) {
    return 'Enter a year between $minYear and $maxYear.';
  }

  @override
  String get onboardingAgreeCheckboxSemantics =>
      'Agree to Terms of Service and Privacy Policy';

  @override
  String get onboardingGetStartedCta => 'Get Started';

  @override
  String get onboardingGettingStartedSemantics => 'Getting started';

  @override
  String get onboardingConsentSaveError =>
      'Couldn\'t save your consent. Please try again.';

  @override
  String consentAgreementTemplate(String terms, String privacy) {
    return 'I have read and agree to the $terms and $privacy.';
  }

  @override
  String get tourTitle => 'How Reintro Log works';

  @override
  String get tourSampleBadge => 'SAMPLE';

  @override
  String get tourSampleFoodName => 'Oats';

  @override
  String get tourNextCheckInIn => 'Next check-in in';

  @override
  String get tourPreviewSemantics =>
      'Sample of a trial in progress: the food, its stage out of four, and a countdown to the next check-in';

  @override
  String get tourFeatureGuidedTrialsTitle => 'Guided Trials';

  @override
  String get tourFeatureGuidedTrialsBody =>
      'Reintroduce one food at a time in staged portions, with timers that prompt your next check-in.';

  @override
  String get tourFeatureCheckInsTitle => 'Wellness Check-Ins';

  @override
  String get tourFeatureCheckInsBody =>
      'Log how you feel in seconds: mood, observations, intensity and timing, all optional.';

  @override
  String get tourFeaturePatternsTitle => 'Review Trial Outcomes';

  @override
  String get tourFeaturePatternsBody =>
      'Statistics turn completed trials into outcomes and average intensity.';

  @override
  String get tourReplayConsentNote =>
      'You agreed to the Terms of Service and Privacy Policy.';

  @override
  String tourReplayConsentNoteDated(String date) {
    return 'You agreed to the Terms of Service and Privacy Policy on $date.';
  }

  @override
  String get starterKitTitle => 'Start your Food Vault';

  @override
  String get starterKitBody =>
      'Tap a few foods to add them to your Food Vault. You can change them later.';

  @override
  String get starterKitSectionLabel => 'Popular first foods';

  @override
  String get starterKitSectionHint => 'Tap to add';

  @override
  String get starterKitAddOwnCta => 'Add Your Own';

  @override
  String starterKitContinueCta(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Continue with $count added',
      zero: 'Continue',
    );
    return '$_temp0';
  }

  @override
  String starterKitCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods added to your Food Vault',
      one: '1 food added to your Food Vault',
    );
    return '$_temp0';
  }

  @override
  String starterKitProgressLabel(int added, int total) {
    return '$added of $total added';
  }

  @override
  String starterKitAddedSnack(String foodName) {
    return 'Added $foodName to your Food Vault.';
  }

  @override
  String get starterKitUndo => 'Undo';

  @override
  String starterKitUndoError(String foodName) {
    return 'Couldn\'t undo adding \"$foodName\".';
  }

  @override
  String starterKitAddError(String foodName) {
    return 'Couldn\'t add \"$foodName\". Please try again.';
  }

  @override
  String get starterKitFinishError =>
      'Couldn\'t finish setup. Please try again.';

  @override
  String get starterKitFinishingSemantics => 'Finishing setup';

  @override
  String get starterCatDairy => 'Dairy';

  @override
  String get starterCatGluten => 'Gluten';

  @override
  String get starterCatEggs => 'Eggs';

  @override
  String get starterCatNuts => 'Nuts';

  @override
  String get starterCatSoy => 'Soy';

  @override
  String get starterCatNightshades => 'Nightshades';

  @override
  String get starterCatLegumes => 'Legumes';

  @override
  String get starterFoodMilk => 'Milk';

  @override
  String get starterFoodCheese => 'Cheese';

  @override
  String get starterFoodPasta => 'Pasta';

  @override
  String get starterFoodEggs => 'Eggs';

  @override
  String get starterFoodPeanuts => 'Peanuts';

  @override
  String get starterFoodAlmonds => 'Almonds';

  @override
  String get starterFoodTofu => 'Tofu';

  @override
  String get starterFoodTomatoes => 'Tomatoes';

  @override
  String get starterFoodChickpeas => 'Chickpeas';

  @override
  String get firstTrialTitle => 'Start your first trial';

  @override
  String get firstTrialBody =>
      'Pick a food below to begin your first guided reintroduction.';

  @override
  String get firstTrialSkipCta => 'I\'ll start one later';

  @override
  String get firstTrialEmptyFallback =>
      'No foods to pick from yet. You can start a trial anytime from the Home screen.';

  @override
  String get aboutVersionUnavailable => 'Version unavailable';

  @override
  String aboutVersionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get aboutWhatItDoesTitle => 'What it does';

  @override
  String get aboutWhatItDoesBody =>
      'Reintro Log helps you reintroduce foods after an elimination diet: step through staged portions, log check-ins, and see what works for you.';

  @override
  String get aboutMissionTitle => 'How your data stays local';

  @override
  String get aboutMissionBody =>
      'Reintro Log stores your food list, stage timers, and check-ins on your device with no account or cloud sync.';

  @override
  String get aboutNotCertifiedTitle => 'Not a certified medical device';

  @override
  String get aboutUncertifiedNotice =>
      'This app is not certified, cleared, or approved by the FDA, any Ministry of Health, or other regulatory body. It is a personal journaling tool. Please see the Terms of Service for full details.';

  @override
  String get aboutWellnessDisclaimer =>
      'Reintro Log is a personal food journal designed to help you organize and track your eating experiences. It is not an assessment tool and does not provide professional guidance. Always consult a qualified professional before making major dietary or lifestyle changes.';

  @override
  String get aboutLegalSectionLabel => 'Legal Information';

  @override
  String get aboutTermsNavTitle => 'Terms of Service';

  @override
  String get aboutPrivacyNavTitle => 'Privacy Policy';

  @override
  String get aboutSendFeedback => 'Send Feedback';

  @override
  String get aboutFeedbackFallbackBody => 'Reach out any time at:';

  @override
  String get aboutCopyEmailTooltip => 'Copy Email';

  @override
  String get aboutEmailCopiedTooltip => 'Email copied';

  @override
  String get devModeWarningTitle => 'Enable Developer Mode?';

  @override
  String get devModeWarningBody =>
      'Developer Mode shortens stage timers to a few seconds, removing the waiting period a reaction needs to show up. Use it only for testing, never during a real reintroduction.';

  @override
  String get devModeWarningConfirm => 'Enable Anyway';

  @override
  String get devModeEnabled => 'Developer Mode enabled.';

  @override
  String get devModeDisabled => 'Developer Mode disabled.';

  @override
  String get devModeUpdateError =>
      'Couldn\'t update Developer Mode. Please try again.';

  @override
  String devModeTapHint(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: '$remaining more taps to toggle Developer Mode.',
      one: 'One more tap to toggle Developer Mode.',
    );
    return '$_temp0';
  }

  @override
  String legalLastUpdated(String date) {
    return 'Last updated: $date';
  }

  @override
  String get legalCopyTextTooltip => 'Copy text';

  @override
  String get legalEmailSupportTooltip => 'Email support';

  @override
  String get notifPrimerTitle => 'Get a nudge when a stage ends';

  @override
  String get notifPrimerBody =>
      'Get stage updates and daily check-in reminders. You can change this anytime in Settings.';

  @override
  String get notifPrimerEnableCta => 'Enable Notifications';

  @override
  String get notifPrimerNotNowCta => 'Not Now';

  @override
  String get notifChannelStageName => 'Stage Timer Complete';

  @override
  String get notifChannelStageDesc =>
      'Notifies when a food trial stage timer finishes';

  @override
  String get notifChannelDailyName => 'Daily Check-In Reminder';

  @override
  String get notifChannelDailyDesc =>
      'A friendly daily nudge to log how you\'re feeling during your 5-day observation window';

  @override
  String get notifStageCompleteTitle => 'Stage complete';

  @override
  String get notifStageCompleteBodyFallback =>
      'Your stage timer finished. Time for a quick check-in.';

  @override
  String notifStageCompleteBody(String stagePrompt) {
    return 'Stage timer finished ($stagePrompt). Time for a quick check-in.';
  }

  @override
  String get notifDailyReminderTitle => 'Time for your check-in';

  @override
  String get notifDailyReminderBody =>
      'Take a moment to log how you feel today.';

  @override
  String get exportShareSubject => 'Reintro Log Export';

  @override
  String get csvColFood => 'Food';

  @override
  String get csvColCategory => 'Category';

  @override
  String get csvColTrialOutcome => 'Trial Outcome';

  @override
  String get csvColTrialStarted => 'Trial Started';

  @override
  String get csvColTrialEnded => 'Trial Ended';

  @override
  String get csvColCheckInDate => 'Check-In Date';

  @override
  String get csvColStage => 'Stage';

  @override
  String get csvColMood => 'Mood';

  @override
  String get csvColObservationTags => 'Observation Tags';

  @override
  String get csvColNotes => 'Notes';

  @override
  String get csvColIntensity => 'Intensity (1-5)';

  @override
  String get csvColTimeAfterEating => 'Time After Eating';

  @override
  String get importErrTooLarge =>
      'This file is too large to be a Reintro Log backup.';

  @override
  String get importErrUnreadable =>
      'This file could not be read as a Reintro Log backup.';

  @override
  String get importErrReadFile => 'Could not read the selected file.';

  @override
  String get importErrNotExport => 'This file is not a Reintro Log export.';

  @override
  String get importErrNewerVersion =>
      'This backup was made by a newer version of the app. Please update the app and try again.';

  @override
  String get importErrBadData =>
      'This backup contains data the app could not understand.';

  @override
  String importErrMissingCategory(String detail) {
    return 'The food \"$detail\" in this backup refers to a category that is missing from the file.';
  }

  @override
  String get importErrInvalidFormat =>
      'This backup file has an invalid format.';

  @override
  String commonDateRange(String startDate, String endDate) {
    return '$startDate – $endDate';
  }

  @override
  String languageOptionWithSubtitleSemantics(String title, String subtitle) {
    return '$title, $subtitle';
  }

  @override
  String homeStageCheckInSummary(String mood, String when) {
    return '$mood, $when';
  }

  @override
  String editCheckInMetaSummary(String mood, String dateTime) {
    return '$mood · $dateTime';
  }

  @override
  String trialHistoryOutcomeDateSummary(
    String outcome,
    String startDate,
    String endDate,
  ) {
    return '$outcome · $startDate – $endDate';
  }

  @override
  String statisticsKpiSemantics(String label, String value) {
    return '$label: $value';
  }

  @override
  String statisticsOutcomeSliceSemantics(String label, String count) {
    return '$label: $count';
  }

  @override
  String statisticsLegendEntry(String label, String value) {
    return '$label ($value)';
  }

  @override
  String statisticsIntensityEmptyRowSemantics(String label, String note) {
    return '$label, $note';
  }

  @override
  String get aboutFeedbackEmailSubject =>
      'Reintro Log - Feedback / Issue Report';

  @override
  String get aboutFeedbackVersionUnknown => 'unknown';

  @override
  String aboutFeedbackEmailBody(String version, String os) {
    return 'App Version: $version\nDevice OS: $os\n\nDescribe your issue here (please don\'t include health details you\'d rather keep private):\n';
  }

  @override
  String get commonListSeparator => ', ';

  @override
  String statisticsCategoryPerfRatio(String successful, String total) {
    return '($successful/$total)';
  }

  @override
  String notesCharacterCounterSemantics(String current, String max) {
    return '$current of $max characters';
  }

  @override
  String get aboutLicensesNavTitle => 'Open-Source Licenses';

  @override
  String get licensesLoadError => 'Could not load open-source licenses.';

  @override
  String get licensesOtherGroup => 'Other';

  @override
  String get termsS1Heading => '1. Agreeing to the Terms';

  @override
  String termsS1Body(String appName, String publisher) {
    return 'By downloading or using $appName (the \"App\"), you agree to these Terms of Service. If you don\'t agree, please don\'t use the App. The App is published by $publisher (\"we\", \"us\", or \"our\").\n\nYou must be at least 16 years old to use the App. At setup the App asks for your birth month and year and will not let you continue if they show you are under 16. Because the App never asks for your day of birth, the check is cautious: you pass once your 16th birthday month has fully ended. The check is self-declared, and by continuing you confirm that you are at least 16. The App does not save what you enter, only that the check was passed.';
  }

  @override
  String get termsS2Heading => '2. Not a Medical Device (Informational Only)';

  @override
  String termsS2Body(String appName) {
    return '$appName is strictly for personal record-keeping. It helps you track foods and log how you feel during a reintroduction phase.\n\nTHE APP DOES NOT PROVIDE MEDICAL ADVICE, DIAGNOSIS, OR TREATMENT. It does not treat, cure, or monitor any medical condition. $appName is not reviewed or approved by the FDA, any Ministry of Health, or any other regulator. It is not a medical device.\n\nAlways talk to a qualified healthcare professional before changing your diet, especially if you have known allergies or intolerances. If you experience a medical emergency or allergic reaction, stop using the App and get medical help immediately. Do not rely on this App for urgent health situations.';
  }

  @override
  String get termsS3Heading => '3. No Guarantee of Accuracy';

  @override
  String get termsS3Body =>
      'The App hasn\'t been evaluated by any clinical or dietary board. There is no guarantee that the App or its educational content is entirely accurate, complete, or suitable for your specific situation. Please use your own judgment and your healthcare professional\'s advice.';

  @override
  String get termsS4Heading => '4. Your Responsibilities';

  @override
  String get termsS4Body =>
      'You are responsible for: (a) the accuracy of what you type into the App; (b) your own diet and lifestyle decisions; and (c) keeping your phone and any files you export or share secure, since your data lives locally on your device. You also agree not to misrepresent the App to others as a certified medical tool.';

  @override
  String get termsS5Heading => '5. No Warranties';

  @override
  String get termsS5Body =>
      'TO THE EXTENT PERMITTED BY LAW, THE APP IS PROVIDED \"AS IS\" AND \"AS AVAILABLE,\" WITHOUT WARRANTIES OF ANY KIND, EXPRESS OR IMPLIED. WE DO NOT PROMISE THAT THE APP WILL BE ERROR-FREE, UNINTERRUPTED, OR COMPLETELY SECURE, OR THAT DEFECTS WILL BE FIXED. NOTHING IN THESE TERMS REMOVES RIGHTS THAT YOU HAVE UNDER MANDATORY CONSUMER PROTECTION LAW.';

  @override
  String get termsS6Heading => '6. Limiting Liability';

  @override
  String get termsS6Body =>
      'TO THE MAXIMUM EXTENT ALLOWED BY LAW, WE ARE NOT LIABLE FOR INDIRECT, INCIDENTAL, OR CONSEQUENTIAL DAMAGES, FOR LOSS OF DATA OR PROFITS, OR FOR DECISIONS YOU MAKE ABOUT YOUR DIET OR HEALTH BASED ON YOUR USE OF THE APP. OUR TOTAL LIABILITY SHALL NOT EXCEED THE GREATER OF (A) WHAT YOU PAID FOR THE APP IN THE PAST 12 MONTHS, OR (B) \$10 USD.\n\nNOTHING IN THESE TERMS EXCLUDES OR LIMITS LIABILITY THAT CANNOT BE EXCLUDED OR LIMITED BY LAW, INCLUDING LIABILITY FOR DEATH OR PERSONAL INJURY CAUSED BY NEGLIGENCE, FOR FRAUD, OR FOR ANY RIGHT YOU HAVE UNDER MANDATORY CONSUMER PROTECTION LAW. Some regions do not allow certain exclusions, so these limits apply to you only to the extent your local law permits.';

  @override
  String get termsS7Heading => '7. Your Own Dietary Decisions';

  @override
  String get termsS7Body =>
      'Reintroducing foods can carry risks, including the possibility of an allergic reaction. The App is a record-keeping tool: built-in stage amounts and timers are general logging templates, not personalized dietary or medical directives, and the decisions you make about your diet are yours. Please discuss them with a qualified healthcare professional. This section does not limit any right you have that cannot be waived by law.';

  @override
  String get termsS8Heading => '8. Updates to the App and Terms';

  @override
  String get termsS8Body =>
      'The App may be updated, changed, or discontinued at any time. These Terms may also change; the date at the top shows the latest update. If we make a material change, the App will ask you to review and accept the new Terms before you continue using it.';

  @override
  String get termsS9Heading => '9. Stopping Use';

  @override
  String get termsS9Body =>
      'You can stop using the App at any time. Deleting the App removes the data it stores on your phone. The App\'s data is not included in device backups, so it cannot be restored from them (see the Privacy Policy). Files you exported, saved, or shared are not removed when you delete the App or your data; they are yours to manage. If the App is ever discontinued, it won\'t affect the data already saved on your device.';

  @override
  String get termsS10Heading => '10. Governing Law';

  @override
  String get termsS10Body =>
      'These Terms are governed by the laws of Malaysia, except where the mandatory consumer protection laws of your own country override this and give you additional rights.\n\nTranslations of these Terms and of the Privacy Policy are provided for convenience. If a translation differs from the English version, the English version applies, unless the law where you live says otherwise.';

  @override
  String get termsS11Heading => '11. Contact';

  @override
  String termsS11Body(String contactEmail) {
    return 'If you have questions about these Terms, reach out at $contactEmail.';
  }

  @override
  String get privacyS1Heading => '1. The Short Version';

  @override
  String privacyS1Body(String appName, String contactEmail, String publisher) {
    return '$appName is published by $publisher (\"we\", \"us\", or \"our\"); you can reach us at $contactEmail.\n\nAs of this version, $appName does not use a backend server or require an account, and the App itself does not use the internet. Everything you enter is stored locally on your device. This policy explains where your data lives today and how you control it. If a future version changes this (for example, by adding an online feature), we\'ll update this policy first and ask you to review it before you continue.';
  }

  @override
  String get privacyS2Heading => '2. The Data You Enter';

  @override
  String get privacyS2Body =>
      'The App saves the foods you add, your check-ins, your notes, and your settings (including a record that you accepted these documents, and when). Check-ins and notes about how you feel may be health-related, so treat them as sensitive. The App does not ask for or use your location, your name, or your contact details, and it does not pull health records from other sources. There are no analytics, advertising, or tracking tools built into the App, and nothing in it sends your entries over the internet. We never receive your entries unless you choose to email or share them with us.';

  @override
  String get privacyS3Heading => '3. Everything Stays Local';

  @override
  String get privacyS3Body =>
      'In this version, everything you type stays in a local database on your device. There is no backend server, and the App does not automatically sync your data to the cloud or to anyone else.\n\nReminders are handled locally by your phone’s operating system. No push-notification servers are involved, and your check-in alerts are created on your device.\n\nYour phone, your operating system, and the app store you downloaded the App from run separately from the App. For example, if you have switched on crash or usage diagnostics on your device, the platform provider (such as Google or Apple) may receive crash information under its own privacy policy. The App does not send this itself and we do not control it.';

  @override
  String get privacyS4Heading => '4. Moving Your Data';

  @override
  String get privacyS4Body =>
      'The ways the App itself lets data leave your phone are: exporting or sharing a backup or spreadsheet file (from the Data & Backup section of Settings), which happens only when you press the button, and any email you choose to send us (see section 5). Importing a backup only reads a file you choose; nothing is uploaded.\n\nExport files can include sensitive details you\'ve logged, such as reactions and how you were feeling, so think about where you save or share them. Once you create a file, you are completely responsible for where you save or share it.\n\nTo share a file, the App first writes a temporary copy in its own private storage. The App removes old temporary copies when it starts, before it makes a new one, and when you use Delete All Data. Files you save to your device or send to other apps are outside the App\'s control and are not removed by Delete All Data.';

  @override
  String get privacyS5Heading => '5. Reaching Out to Support';

  @override
  String privacyS5Body(String contactEmail) {
    return 'If you email $contactEmail (for example, using the \"Send Feedback\" button), we receive your email address and whatever you choose to include in the message. The App pre-fills your operating system name and app version into the draft to help with troubleshooting; you can delete this before sending. Please don\'t include health details you\'d rather keep private.\n\nOur email is provided by Google (Gmail), which processes messages under its own terms. We use support emails only to respond to you and to improve the App. We keep them until the issue is resolved and then for up to 12 months, after which we delete them. You can ask us at any time to give you a copy of, correct, or delete emails you sent us by writing to the same address.';
  }

  @override
  String get privacyS6Heading => '6. You Are in Control';

  @override
  String get privacyS6Body =>
      'Because your data lives on your device, you have direct control over it:\n\n• View or edit anything right inside the App.\n• Export a full copy at any time from Settings.\n• Use \"Delete All Data\" in Settings to erase your journal and settings from the App. The App then rebuilds its database file so deleted entries are not left behind in it. Backup files you exported or shared elsewhere are not touched.\n• Uninstall the App to remove its data from your phone. Important: because there is no cloud sync, uninstalling will permanently delete your food logs unless you export them first.\n\nDevice backups: the App opts out of device backup on both Android and iPhone, so its data is not included in Google, iCloud or computer backups. If you lose, reset or replace your phone, your journal cannot be restored from a device backup. Use \"Back Up All Data\" in Settings to keep your own copy, and store that file somewhere safe.';

  @override
  String get privacyS7Heading => '7. Age Requirements';

  @override
  String privacyS7Body(String contactEmail) {
    return 'This App is not designed for children under 16. At setup, the App asks for your birth month and year to check this. That information is used only for that one-time check and is never saved; the App only keeps a yes/no record that the check was passed. The check is self-declared and we cannot verify it. The App has no user accounts or user identifiers, and we do not knowingly collect personal data from anyone under 16. If you believe a child has emailed us, please contact $contactEmail and we will delete it.';
  }

  @override
  String get privacyS8Heading => '8. Keeping Things Secure';

  @override
  String get privacyS8Body =>
      'Your journal is stored in a database file inside the App\'s private storage on your device. It is protected by your operating system\'s app protections, your lock screen, and device encryption, but the file itself is not separately encrypted by the App. The safety of your data therefore depends heavily on your phone\'s own security. The App is built carefully, but we cannot guarantee the safety of data on a device that is lost, shared, or compromised, or of files you export or share.';

  @override
  String get privacyS9Heading => '9. Your Rights';

  @override
  String privacyS9Body(String contactEmail) {
    return 'For the data in the App, you can see, change, export, and delete it yourself, as described above. For emails you send us, you can ask for access, correction, or deletion by writing to $contactEmail. If privacy law where you live gives you other rights (for example, the right to complain to your local data protection authority), nothing in this policy limits them.';
  }

  @override
  String get privacyS10Heading => '10. Policy Updates';

  @override
  String get privacyS10Body =>
      'This policy may change occasionally. The date at the top shows when it was last updated. If a change is material, the App will ask you to review it before you continue. You can always review it from the About screen.';

  @override
  String get privacyS11Heading => '11. Questions?';

  @override
  String privacyS11Body(String contactEmail) {
    return 'If you have any questions about your privacy, you can email $contactEmail.';
  }

  @override
  String get commonUndo => 'Undo';

  @override
  String get homeStageReferenceNote => 'Adjust per your clinician\'s plan.';

  @override
  String homeStageAdvancedSnack(int stageNumber, String stageLabel) {
    return 'Moved to Stage $stageNumber: $stageLabel.';
  }

  @override
  String get homeStageAdvancedCompleteSnack => 'All stages complete.';

  @override
  String get homeUndoAdvanceError => 'Could not restore the previous stage.';

  @override
  String homeEarlierReactionSingleStage(int stageNumber) {
    return 'Earlier reaction logged in Stage $stageNumber.';
  }

  @override
  String homeEarlierReactionMultipleStages(String stages) {
    return 'Earlier reactions logged in Stages $stages.';
  }

  @override
  String get onboardingBirthYearHint => 'e.g. 1990';
}
