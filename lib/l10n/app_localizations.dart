// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ms'),
    Locale('ta'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// The application title
  ///
  /// In en, this message translates to:
  /// **'Reintro Log'**
  String get appTitle;

  /// Generic cancel action button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// Generic delete action button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// Generic save action button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// Generic add action button
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// Generic edit action button
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// Generic rename action button
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get commonRename;

  /// Generic close tooltip or button
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// Generic done button
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// Generic continue button label
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// Generic skip button
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get commonSkip;

  /// Generic inline retry button
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// Full-screen retry button
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get commonTryAgain;

  /// Accessibility label for loading spinner
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get commonLoading;

  /// Expandable technical details heading
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get commonDetails;

  /// Accessibility label for error icon
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get commonError;

  /// Custom semantics action to enter multi-select mode
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get commonSelect;

  /// Accessibility label for spinner while saving
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get commonSaving;

  /// Accessibility label for spinner while adding
  ///
  /// In en, this message translates to:
  /// **'Adding'**
  String get commonAdding;

  /// Default full-screen error heading
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this'**
  String get commonErrorLoadTitle;

  /// Default full-screen error description
  ///
  /// In en, this message translates to:
  /// **'This couldn\'t be loaded. Please try again.'**
  String get commonErrorLoadBody;

  /// Default inline error message
  ///
  /// In en, this message translates to:
  /// **'This couldn\'t be loaded.'**
  String get commonInlineLoadError;

  /// Tooltip for clear search button
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get commonClearSearchTooltip;

  /// Tooltip to exit multi-select mode
  ///
  /// In en, this message translates to:
  /// **'Cancel selection'**
  String get commonCancelSelectionTooltip;

  /// Tooltip to select all visible items
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get commonSelectAllTooltip;

  /// Tooltip to deselect all items
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get commonDeselectAllTooltip;

  /// Tooltip to delete selected items
  ///
  /// In en, this message translates to:
  /// **'Delete selected'**
  String get commonDeleteSelectedTooltip;

  /// AppBar title showing number of selected items
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String commonSelectedCountTitle(int count);

  /// Generic irreversible action warning
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get commonActionCannotBeUndone;

  /// Confirmation snackbar after copying text
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard.'**
  String get commonCopiedToClipboard;

  /// Confirmation snackbar after copying email address
  ///
  /// In en, this message translates to:
  /// **'Email address copied.'**
  String get commonEmailCopied;

  /// Accessibility label for blank picker item
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get commonNotSelected;

  /// Placeholder name when a food record was deleted
  ///
  /// In en, this message translates to:
  /// **'Deleted Food'**
  String get commonDeletedFoodName;

  /// Fallback when food list failed to load
  ///
  /// In en, this message translates to:
  /// **'Food unavailable'**
  String get commonFoodUnavailable;

  /// Bottom nav label for home/active trial tab
  ///
  /// In en, this message translates to:
  /// **'Active Trial'**
  String get navActiveTrial;

  /// Bottom nav label for food vault tab
  ///
  /// In en, this message translates to:
  /// **'Food Vault'**
  String get navFoodVault;

  /// Bottom nav label for statistics tab
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get navStatistics;

  /// Bottom nav label for settings tab
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// Food status label for a successfully completed trial
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get statusSuccessful;

  /// Food status label for a trial that needs review
  ///
  /// In en, this message translates to:
  /// **'Needs Review'**
  String get statusNeedsReview;

  /// Food status label for a food not yet tested
  ///
  /// In en, this message translates to:
  /// **'Untested'**
  String get statusUntested;

  /// Accessibility label for status pill
  ///
  /// In en, this message translates to:
  /// **'Status: {label}'**
  String statusSemantics(String label);

  /// Reference portion label for stage 1
  ///
  /// In en, this message translates to:
  /// **'Reference portion: ½ teaspoon'**
  String get stagePromptHalfTeaspoon;

  /// Reference portion label for stage 2
  ///
  /// In en, this message translates to:
  /// **'Reference portion: 1 teaspoon'**
  String get stagePromptOneTeaspoon;

  /// Reference portion label for stage 3
  ///
  /// In en, this message translates to:
  /// **'Reference portion: 1½ teaspoons'**
  String get stagePromptOneAndHalfTeaspoon;

  /// Reference portion label for stage 4
  ///
  /// In en, this message translates to:
  /// **'Reference portion: normal serving'**
  String get stagePromptFiveDayObservation;

  /// Prompt when all stages are complete
  ///
  /// In en, this message translates to:
  /// **'Food Trial Complete'**
  String get stagePromptComplete;

  /// Compact label for stage 1
  ///
  /// In en, this message translates to:
  /// **'½ Teaspoon'**
  String get stageShortHalfTeaspoon;

  /// Compact label for stage 2
  ///
  /// In en, this message translates to:
  /// **'1 Teaspoon'**
  String get stageShortOneTeaspoon;

  /// Compact label for stage 3
  ///
  /// In en, this message translates to:
  /// **'1½ Teaspoons'**
  String get stageShortOneAndHalfTeaspoon;

  /// Compact label for stage 4
  ///
  /// In en, this message translates to:
  /// **'Normal Serving'**
  String get stageShortFiveDayObservation;

  /// Compact label for complete stage
  ///
  /// In en, this message translates to:
  /// **'Trial Complete'**
  String get stageShortComplete;

  /// Button label to start a 15-minute observation timer
  ///
  /// In en, this message translates to:
  /// **'Start 15 Minute Timer'**
  String get stageButtonStart15Min;

  /// Button label to start a 2-hour observation timer
  ///
  /// In en, this message translates to:
  /// **'Start 2 Hour Timer'**
  String get stageButtonStart2Hour;

  /// Button label to start a 5-day observation timer
  ///
  /// In en, this message translates to:
  /// **'Start 5 Day Timer'**
  String get stageButtonStart5Day;

  /// Grouped check-in header for a trial stage
  ///
  /// In en, this message translates to:
  /// **'Stage {stageNumber}: {stageLabel}'**
  String stageGroupHeader(int stageNumber, String stageLabel);

  /// Group header for check-ins without a recognized stage
  ///
  /// In en, this message translates to:
  /// **'Other Check-Ins'**
  String get stageOtherCheckIns;

  /// Check-in mood label for positive experience
  ///
  /// In en, this message translates to:
  /// **'Felt Good'**
  String get moodFeltGood;

  /// Check-in mood label for uncertain experience
  ///
  /// In en, this message translates to:
  /// **'Not Sure'**
  String get moodNotSure;

  /// Check-in mood label for uncomfortable experience
  ///
  /// In en, this message translates to:
  /// **'Felt Bad'**
  String get moodFeltBad;

  /// Label shown on a check-in that ended the food trial
  ///
  /// In en, this message translates to:
  /// **'End Trial'**
  String get moodEndTrial;

  /// Chip label for timing under 30 minutes after eating
  ///
  /// In en, this message translates to:
  /// **'< 30 min'**
  String get timeAfterUnder30Min;

  /// Chip label for timing 30 to 60 minutes after eating
  ///
  /// In en, this message translates to:
  /// **'30–60 min'**
  String get timeAfter30To60Min;

  /// Chip label for timing 1 to 2 hours after eating
  ///
  /// In en, this message translates to:
  /// **'1–2 hrs'**
  String get timeAfter1To2Hrs;

  /// Chip label for timing 2 to 4 hours after eating
  ///
  /// In en, this message translates to:
  /// **'2–4 hrs'**
  String get timeAfter2To4Hrs;

  /// Chip label for timing 4 to 8 hours after eating
  ///
  /// In en, this message translates to:
  /// **'4–8 hrs'**
  String get timeAfter4To8Hrs;

  /// Chip label for timing over 8 hours after eating
  ///
  /// In en, this message translates to:
  /// **'8+ hrs'**
  String get timeAfterOver8Hrs;

  /// Display phrase for timing after eating
  ///
  /// In en, this message translates to:
  /// **'{duration} after eating'**
  String timeAfterEatingDisplay(String duration);

  /// Intensity rating level 1
  ///
  /// In en, this message translates to:
  /// **'Slight'**
  String get intensityLevel1;

  /// Intensity rating level 2
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get intensityLevel2;

  /// Intensity rating level 3
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get intensityLevel3;

  /// Intensity rating level 4
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get intensityLevel4;

  /// Intensity rating level 5
  ///
  /// In en, this message translates to:
  /// **'Intense'**
  String get intensityLevel5;

  /// Observation tag for low energy
  ///
  /// In en, this message translates to:
  /// **'Low Energy'**
  String get obsTagLowEnergy;

  /// Observation tag for brain fog
  ///
  /// In en, this message translates to:
  /// **'Brain Fog'**
  String get obsTagBrainFog;

  /// Observation tag for digestive discomfort
  ///
  /// In en, this message translates to:
  /// **'Digestive Discomfort'**
  String get obsTagDigestiveDiscomfort;

  /// Observation tag for joint discomfort
  ///
  /// In en, this message translates to:
  /// **'Joint Discomfort'**
  String get obsTagJointDiscomfort;

  /// Observation tag for skin reaction
  ///
  /// In en, this message translates to:
  /// **'Skin Reaction'**
  String get obsTagSkinReaction;

  /// Observation tag for sleep disruption
  ///
  /// In en, this message translates to:
  /// **'Sleep Disruption'**
  String get obsTagSleepDisruption;

  /// Observation tag for mood change
  ///
  /// In en, this message translates to:
  /// **'Mood Change'**
  String get obsTagMoodChange;

  /// Observation tag for headache
  ///
  /// In en, this message translates to:
  /// **'Headache'**
  String get obsTagHeadache;

  /// Theme mode option following OS setting
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeModeSystem;

  /// Light theme mode option
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeModeLight;

  /// Dark theme mode option
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeModeDark;

  /// Statistics date range filter for last 30 days
  ///
  /// In en, this message translates to:
  /// **'Last 30 Days'**
  String get dateRangeLast30Days;

  /// Statistics date range filter for last 6 months
  ///
  /// In en, this message translates to:
  /// **'6 Months'**
  String get dateRange6Months;

  /// Statistics date range filter for all time
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get dateRangeAllTime;

  /// Compact countdown format with days and hours
  ///
  /// In en, this message translates to:
  /// **'{days}d {hours}h'**
  String countdownDaysHours(int days, int hours);

  /// Compact countdown format with hours and minutes
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String countdownHoursMinutes(int hours, int minutes);

  /// Settings screen title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Settings section heading for appearance
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearanceSection;

  /// Accessibility label for theme selector
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeSemantics;

  /// Title of the inline language accordion picker
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageTitle;

  /// Option to follow device OS language
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystemDefault;

  /// Subtitle under System default showing the active OS language endonym
  ///
  /// In en, this message translates to:
  /// **'Using {resolvedLanguage}'**
  String languageSystemDefaultSubtitle(String resolvedLanguage);

  /// Accessibility label for collapsed/expanded language picker header
  ///
  /// In en, this message translates to:
  /// **'Language, currently {language}'**
  String languageAccordionSemantics(String language);

  /// Screen reader announcement when user changes app language
  ///
  /// In en, this message translates to:
  /// **'Language changed to {language}'**
  String languageChangedAnnouncement(String language);

  /// Settings section heading for accessibility toggles
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get settingsAccessibilitySection;

  /// Toggle label to reduce animations
  ///
  /// In en, this message translates to:
  /// **'Reduce Motion'**
  String get settingsReduceMotion;

  /// Toggle label to boost text size
  ///
  /// In en, this message translates to:
  /// **'Large Text'**
  String get settingsLargeText;

  /// Toggle label to increase visual contrast
  ///
  /// In en, this message translates to:
  /// **'Increase Contrast'**
  String get settingsIncreaseContrast;

  /// Settings section heading for data and backup
  ///
  /// In en, this message translates to:
  /// **'Data & Backup'**
  String get settingsDataBackupSection;

  /// Action row to export JSON backup
  ///
  /// In en, this message translates to:
  /// **'Back Up All Data'**
  String get settingsBackUpAllData;

  /// Action row to export CSV spreadsheet
  ///
  /// In en, this message translates to:
  /// **'Export as Spreadsheet'**
  String get settingsExportCsv;

  /// Action row to import JSON backup
  ///
  /// In en, this message translates to:
  /// **'Import Data'**
  String get settingsImportData;

  /// Action row to erase all local data
  ///
  /// In en, this message translates to:
  /// **'Delete All Data'**
  String get settingsDeleteAllData;

  /// Loading label during export
  ///
  /// In en, this message translates to:
  /// **'Exporting…'**
  String get settingsExporting;

  /// Loading label during import
  ///
  /// In en, this message translates to:
  /// **'Importing…'**
  String get settingsImporting;

  /// Loading label during deletion
  ///
  /// In en, this message translates to:
  /// **'Deleting…'**
  String get settingsDeleting;

  /// Settings section heading for notifications
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotificationsSection;

  /// Error text when notification permission check fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read notification settings.'**
  String get settingsNotificationsError;

  /// Row title for notification permission status
  ///
  /// In en, this message translates to:
  /// **'Stage & Check-In Alerts'**
  String get settingsAlertsTitle;

  /// Subtitle when notification permission was already requested
  ///
  /// In en, this message translates to:
  /// **'Turn on in system settings'**
  String get settingsAlertsTurnOnInOs;

  /// Subtitle prompting user to enable notifications
  ///
  /// In en, this message translates to:
  /// **'Allow reminders for stage timers and daily check-ins'**
  String get settingsAlertsSubtitle;

  /// Button label to enable notifications
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get settingsEnable;

  /// Badge showing notifications are enabled
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get settingsAllowedBadge;

  /// Settings section heading for about links
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAboutSection;

  /// Navigation row title for About screen
  ///
  /// In en, this message translates to:
  /// **'About the App'**
  String get settingsAboutTheApp;

  /// Navigation row title to replay intro tour
  ///
  /// In en, this message translates to:
  /// **'Replay Intro'**
  String get settingsReplayIntro;

  /// Uppercase version label at bottom of Settings
  ///
  /// In en, this message translates to:
  /// **'VERSION {version}'**
  String settingsVersionLabel(String version);

  /// Error snackbar when saving a setting fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save that setting. Please try again.'**
  String get settingsSaveError;

  /// Error snackbar when updating notification settings fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update notification settings. Please try again.'**
  String get settingsNotificationUpdateError;

  /// Title of export destination dialog
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get settingsExportDialogTitle;

  /// Export option to save file locally
  ///
  /// In en, this message translates to:
  /// **'Save to device'**
  String get settingsExportSaveToDevice;

  /// Export option to share file
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get settingsExportShare;

  /// Success snackbar when export file is saved
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get settingsSaved;

  /// Error snackbar when export fails
  ///
  /// In en, this message translates to:
  /// **'Export failed. Please try again.'**
  String get settingsExportFailed;

  /// Confirmation title before importing backup
  ///
  /// In en, this message translates to:
  /// **'Import data?'**
  String get settingsImportConfirmTitle;

  /// Confirmation message before importing backup
  ///
  /// In en, this message translates to:
  /// **'Foods, categories, and trial history from the backup are added to this device. Matching entries are overwritten.'**
  String get settingsImportConfirmMessage;

  /// Confirm button label to open file picker
  ///
  /// In en, this message translates to:
  /// **'Choose File'**
  String get settingsImportChooseFile;

  /// Summary snackbar after importing backup
  ///
  /// In en, this message translates to:
  /// **'Imported {foods, plural, =1{1 food} other{{foods} foods}}, {categories, plural, =1{1 category} other{{categories} categories}}, and {trials, plural, =1{1 trial history entry} other{{trials} trial history entries}}.'**
  String settingsImportSuccess(int foods, int categories, int trials);

  /// Error snackbar when import fails
  ///
  /// In en, this message translates to:
  /// **'Import failed. Please try again.'**
  String get settingsImportFailed;

  /// Confirmation title before erasing all data
  ///
  /// In en, this message translates to:
  /// **'Delete all data?'**
  String get settingsDeleteAllTitle;

  /// Confirmation warning before erasing all data
  ///
  /// In en, this message translates to:
  /// **'Permanently erases your journal and settings from this app. This can\'t be undone. Backup files you exported or shared are kept wherever you saved or sent them and are not deleted.'**
  String get settingsDeleteAllMessage;

  /// Confirm button for deleting all data
  ///
  /// In en, this message translates to:
  /// **'Delete Everything'**
  String get settingsDeleteAllConfirm;

  /// Error snackbar when deleting all data fails
  ///
  /// In en, this message translates to:
  /// **'Failed to delete data. Please try again.'**
  String get settingsDeleteAllFailed;

  /// Title of startup error screen
  ///
  /// In en, this message translates to:
  /// **'Reintro Log couldn\'t start'**
  String get startupErrorTitle;

  /// Body of startup error screen
  ///
  /// In en, this message translates to:
  /// **'Your saved data hasn\'t been changed. Please try again. If it keeps happening, restart your phone. Please don’t uninstall the app, as that would delete your saved data.'**
  String get startupErrorBody;

  /// Retry button on startup error screen
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get startupErrorTryAgain;

  /// Button to copy startup error details
  ///
  /// In en, this message translates to:
  /// **'Copy details'**
  String get startupErrorCopyDetails;

  /// Confirmation when startup error details are copied
  ///
  /// In en, this message translates to:
  /// **'Details copied'**
  String get startupErrorDetailsCopied;

  /// AppBar title for Home/Active Trial screen
  ///
  /// In en, this message translates to:
  /// **'Active Trial'**
  String get homeTitle;

  /// Tooltip for overflow menu on active trial
  ///
  /// In en, this message translates to:
  /// **'Trial options'**
  String get homeTrialOptionsTooltip;

  /// Menu item and confirm button to discard active trial
  ///
  /// In en, this message translates to:
  /// **'Discard Trial'**
  String get homeDiscardTrialCta;

  /// Empty state title when no trial is active
  ///
  /// In en, this message translates to:
  /// **'No Active Food Trial'**
  String get homeNoActiveTrialTitle;

  /// Empty state body when no trial is active
  ///
  /// In en, this message translates to:
  /// **'Pick a food from your Food Vault to begin.'**
  String get homeNoActiveTrialBody;

  /// Primary CTA to start a new food trial
  ///
  /// In en, this message translates to:
  /// **'Start a Food Trial'**
  String get homeStartTrialCta;

  /// Error snackbar when starting timer fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the timer. Please try again.'**
  String get homeStartTimerError;

  /// Error snackbar when advancing stage fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t move to the next stage. Please try again.'**
  String get homeAdvanceStageError;

  /// Confirm dialog title for discarding active trial
  ///
  /// In en, this message translates to:
  /// **'Discard this food trial?'**
  String get homeDiscardTrialTitle;

  /// Confirm dialog message for discarding active trial
  ///
  /// In en, this message translates to:
  /// **'Discards all progress without saving it to history. The food\'s status stays unchanged.'**
  String get homeDiscardTrialMessage;

  /// Cancel button label when discarding active trial
  ///
  /// In en, this message translates to:
  /// **'Keep Going'**
  String get homeKeepGoing;

  /// Error snackbar when discarding active trial fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t discard this trial. Please try again.'**
  String get homeDiscardTrialError;

  /// Button label to finish trial as successful
  ///
  /// In en, this message translates to:
  /// **'Mark Successful'**
  String get homeMarkSuccessful;

  /// Confirmation dialog title when ending a trial
  ///
  /// In en, this message translates to:
  /// **'{label}?'**
  String homeEndTrialConfirmTitle(String label);

  /// Confirmation message when marking trial successful
  ///
  /// In en, this message translates to:
  /// **'This closes the trial and marks this food as successful in your Food Vault.'**
  String get homeEndTrialSuccessfulMessage;

  /// Confirmation message when marking trial needs review
  ///
  /// In en, this message translates to:
  /// **'This closes the trial and marks this food as needing review in your Food Vault.'**
  String get homeEndTrialNeedsReviewMessage;

  /// Error snackbar when updating trial outcome fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update this trial. Please try again.'**
  String get homeUpdateTrialError;

  /// Card heading for current stage check-ins on dashboard
  ///
  /// In en, this message translates to:
  /// **'Stage check-ins'**
  String get homeStageCheckInsTitle;

  /// Count of logged check-ins for current stage
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 logged} other{{count} logged}}'**
  String homeLoggedCount(int count);

  /// Empty copy inside stage check-ins card
  ///
  /// In en, this message translates to:
  /// **'No check-ins for this stage yet.'**
  String get homeNoStageCheckInsYet;

  /// Header eyebrow label for active trial card
  ///
  /// In en, this message translates to:
  /// **'Current food trial'**
  String get homeCurrentFoodTrialLabel;

  /// Badge text when trial stages are all complete
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get homeCompleteBadge;

  /// Badge showing current stage progress
  ///
  /// In en, this message translates to:
  /// **'Stage {current} of {total}'**
  String homeStageProgressBadge(int current, int total);

  /// Semantics label when all stages are complete
  ///
  /// In en, this message translates to:
  /// **'All {total} stages complete'**
  String homeAllStagesCompleteSemantics(int total);

  /// Semantics label for stage stepper
  ///
  /// In en, this message translates to:
  /// **'Stage {current} of {total}: {stageLabel}'**
  String homeStageProgressSemantics(int current, int total, String stageLabel);

  /// Heading above countdown ring
  ///
  /// In en, this message translates to:
  /// **'Stage observation timer'**
  String get homeStageTimerHeader;

  /// Label below countdown value inside ring
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get homeTimerRemaining;

  /// Accessibility label for countdown ring
  ///
  /// In en, this message translates to:
  /// **'Time remaining {duration}'**
  String homeTimeRemainingSemantics(String duration);

  /// Indicator text while stage timer is counting down
  ///
  /// In en, this message translates to:
  /// **'In progress…'**
  String get homeTimerInProgress;

  /// Button to move to the next stage
  ///
  /// In en, this message translates to:
  /// **'Continue to Next Stage'**
  String get homeProceedToNextStage;

  /// Button to finish the final trial stage
  ///
  /// In en, this message translates to:
  /// **'Finish Food Trial'**
  String get homeFinishTrial;

  /// Button when moving forward after Felt Bad or Not Sure
  ///
  /// In en, this message translates to:
  /// **'Continue with Caution'**
  String get homeProceedWithCaution;

  /// Warning banner when user logged Felt Bad in current stage
  ///
  /// In en, this message translates to:
  /// **'You logged \"Felt Bad\" during this stage. Take a look at your notes before moving on.'**
  String get homeFeltBadCautionWarning;

  /// Secondary button to open check-in sheet
  ///
  /// In en, this message translates to:
  /// **'Log Check-In'**
  String get homeLogCheckInCta;

  /// Title of trial completion card
  ///
  /// In en, this message translates to:
  /// **'Food Trial Complete'**
  String get homeTrialCompleteTitle;

  /// Subtitle question on trial completion card
  ///
  /// In en, this message translates to:
  /// **'How did this food go overall?'**
  String get homeTrialCompleteQuestion;

  /// Spinner semantics while saving final trial outcome
  ///
  /// In en, this message translates to:
  /// **'Saving trial outcome'**
  String get homeSavingOutcomeSemantics;

  /// Title when 5-day observation window ends
  ///
  /// In en, this message translates to:
  /// **'5-Day Observation Complete'**
  String get dayProgressCompleteTitle;

  /// Day counter label inside 5-day observation timeline
  ///
  /// In en, this message translates to:
  /// **'Day {current} of {total}'**
  String dayProgressTitle(int current, int total);

  /// Right-side label when 5-day observation finishes
  ///
  /// In en, this message translates to:
  /// **'All 5 days observed'**
  String get dayProgressAllObserved;

  /// Remaining days in the 5-day observation window
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day left} other{{count} days left}}'**
  String dayProgressRemaining(int count);

  /// Accessibility label when all 5 observation days finish
  ///
  /// In en, this message translates to:
  /// **'All 5 observation days complete'**
  String get dayProgressCompleteSemantics;

  /// Accessibility label for day progress dots
  ///
  /// In en, this message translates to:
  /// **'Day {current} of {total} in the observation window'**
  String dayProgressSemantics(int current, int total);

  /// AppBar title for Food Vault screen
  ///
  /// In en, this message translates to:
  /// **'Food Vault'**
  String get foodVaultTitle;

  /// Filter chip showing all foods
  ///
  /// In en, this message translates to:
  /// **'All Foods'**
  String get foodVaultFilterAll;

  /// Tooltip for Manage Categories button
  ///
  /// In en, this message translates to:
  /// **'Manage Categories'**
  String get foodVaultManageCategoriesTooltip;

  /// Search input label in Food Vault and Start Trial
  ///
  /// In en, this message translates to:
  /// **'Search foods or categories'**
  String get foodVaultSearchHint;

  /// FAB tooltip to add a food
  ///
  /// In en, this message translates to:
  /// **'Add Food'**
  String get foodVaultAddFoodTooltip;

  /// Empty state title when search returns no foods
  ///
  /// In en, this message translates to:
  /// **'No foods found'**
  String get foodVaultNoSearchTitle;

  /// Empty state body when search in All Foods finds nothing
  ///
  /// In en, this message translates to:
  /// **'Nothing in your Food Vault matches \"{query}\" by name or category.'**
  String foodVaultNoSearchAllBody(String query);

  /// Empty state body when search in filtered list finds nothing
  ///
  /// In en, this message translates to:
  /// **'Nothing in \"{filter}\" matches \"{query}\" by name or category.'**
  String foodVaultNoSearchFilterBody(String filter, String query);

  /// Empty state title for empty vault
  ///
  /// In en, this message translates to:
  /// **'No foods yet'**
  String get foodVaultEmptyAllTitle;

  /// Empty state body for empty vault
  ///
  /// In en, this message translates to:
  /// **'Add a food to get started tracking reintroductions.'**
  String get foodVaultEmptyAllBody;

  /// Empty state title for untested filter
  ///
  /// In en, this message translates to:
  /// **'No untested foods yet'**
  String get foodVaultEmptyUntestedTitle;

  /// Empty state body for untested filter
  ///
  /// In en, this message translates to:
  /// **'Foods you add will start out here, untested.'**
  String get foodVaultEmptyUntestedBody;

  /// Empty state title for successful filter
  ///
  /// In en, this message translates to:
  /// **'No successful foods yet'**
  String get foodVaultEmptySuccessfulTitle;

  /// Empty state body for successful filter
  ///
  /// In en, this message translates to:
  /// **'Foods that complete a full trial will land here.'**
  String get foodVaultEmptySuccessfulBody;

  /// Empty state title for needs review filter
  ///
  /// In en, this message translates to:
  /// **'Nothing needs review'**
  String get foodVaultEmptyReviewTitle;

  /// Empty state body for needs review filter
  ///
  /// In en, this message translates to:
  /// **'Foods from an ended trial will show up here.'**
  String get foodVaultEmptyReviewBody;

  /// Notice when trying to delete a food with an active trial
  ///
  /// In en, this message translates to:
  /// **'This food has an active trial running. End or discard that trial first.'**
  String get foodDeleteActiveTrialBlocked;

  /// Error snackbar when deleting a food fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete \"{name}\". Please try again.'**
  String foodDeleteError(String name);

  /// Confirm dialog title for deleting a single food
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String foodDeleteConfirmTitle(String name);

  /// Confirm dialog message for deleting a single food
  ///
  /// In en, this message translates to:
  /// **'Removes it from your Food Vault. Trial history is kept.'**
  String get foodDeleteConfirmMessage;

  /// Confirm dialog title for bulk deleting foods
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 food?} other{Delete {count} foods?}}'**
  String foodBulkDeleteConfirmTitle(int count);

  /// Confirm dialog message for bulk deleting foods
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Removes the selected food from your Food Vault. Trial history is kept.} other{Removes the selected foods from your Food Vault. Trial history is kept.}}'**
  String foodBulkDeleteConfirmMessage(int count);

  /// Snackbar when bulk delete skips foods with active trials
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 food has an active trial running. End or discard that trial first.} other{{count} foods have an active trial running. End or discard that trial first.}}'**
  String foodBulkDeleteSkipped(int count);

  /// Error snackbar when bulk deleting foods fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the selected foods. Please try again.'**
  String get foodBulkDeleteError;

  /// Tooltip for food tile overflow menu
  ///
  /// In en, this message translates to:
  /// **'More options for {name}'**
  String foodMoreOptionsTooltip(String name);

  /// AppBar title for food detail screen
  ///
  /// In en, this message translates to:
  /// **'Food Details'**
  String get foodDetailTitle;

  /// Tooltip to edit food from detail screen
  ///
  /// In en, this message translates to:
  /// **'Edit Food'**
  String get foodDetailEditTooltip;

  /// Tooltip to delete food from detail screen
  ///
  /// In en, this message translates to:
  /// **'Delete Food'**
  String get foodDetailDeleteTooltip;

  /// Tooltip when delete button is disabled during active trial
  ///
  /// In en, this message translates to:
  /// **'End or discard the active trial first'**
  String get foodDetailDeleteBlockedTooltip;

  /// Shown if food record is not found
  ///
  /// In en, this message translates to:
  /// **'This food no longer exists.'**
  String get foodDetailMissing;

  /// Error snackbar when deleting food from detail screen fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete this food. Please try again.'**
  String get foodDetailDeleteError;

  /// Semantics label for spinner when starting a trial
  ///
  /// In en, this message translates to:
  /// **'Starting trial'**
  String get foodDetailStartingTrialSemantics;

  /// Disabled button label when this food already has an active trial
  ///
  /// In en, this message translates to:
  /// **'Trial Ongoing…'**
  String get foodDetailTrialOngoing;

  /// Disabled button label when another food has an active trial
  ///
  /// In en, this message translates to:
  /// **'Finish your current trial first'**
  String get foodDetailFinishCurrentFirst;

  /// Section heading for trial history
  ///
  /// In en, this message translates to:
  /// **'Trial History'**
  String get foodDetailHistoryTitle;

  /// Button to open full check-in timeline sheet
  ///
  /// In en, this message translates to:
  /// **'View Full History'**
  String get foodDetailViewFullHistory;

  /// Semantics label while loading food history
  ///
  /// In en, this message translates to:
  /// **'Loading trial history'**
  String get foodDetailLoadingHistorySemantics;

  /// Inline error when food history fails to load
  ///
  /// In en, this message translates to:
  /// **'Trial history couldn\'t be loaded.'**
  String get foodDetailHistoryLoadError;

  /// Empty state title for food with no history
  ///
  /// In en, this message translates to:
  /// **'No past trials yet'**
  String get foodDetailNoPastTrialsTitle;

  /// Empty state body for food with no history
  ///
  /// In en, this message translates to:
  /// **'Once you run a trial for this food, it\'ll show up here.'**
  String get foodDetailNoPastTrialsBody;

  /// Custom semantics action to delete a trial
  ///
  /// In en, this message translates to:
  /// **'Delete trial'**
  String get foodDetailDeleteTrialAction;

  /// AppBar title for manage categories screen
  ///
  /// In en, this message translates to:
  /// **'Manage Categories'**
  String get categoriesTitle;

  /// Button and dialog title for creating a category
  ///
  /// In en, this message translates to:
  /// **'New Category'**
  String get categoriesNewCta;

  /// Empty state title for categories
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get categoriesEmptyTitle;

  /// Empty state body for categories
  ///
  /// In en, this message translates to:
  /// **'Your categories appear here.'**
  String get categoriesEmptyBody;

  /// Search label for categories screen
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get categoriesSearchHint;

  /// Empty state title when category search returns nothing
  ///
  /// In en, this message translates to:
  /// **'No categories found'**
  String get categoriesNoSearchTitle;

  /// Empty state body when category search returns nothing
  ///
  /// In en, this message translates to:
  /// **'Nothing matches \"{query}\".'**
  String categoriesNoSearchBody(String query);

  /// Confirm dialog title for deleting category
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String categoryDeleteConfirmTitle(String name);

  /// Confirm dialog message for deleting category
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get categoryDeleteConfirmMessage;

  /// Snackbar when trying to delete a non-empty category
  ///
  /// In en, this message translates to:
  /// **'This category still has foods in it. Move or delete those first.'**
  String get categoryDeleteInUse;

  /// Error snackbar when deleting a category fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete \"{name}\". Please try again.'**
  String categoryDeleteError(String name);

  /// Confirm title for bulk deleting categories
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 category?} other{Delete {count} categories?}}'**
  String categoryBulkDeleteConfirmTitle(int count);

  /// Snackbar when bulk category delete skips non-empty categories
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 category still has foods in it. Move or delete those first.} other{{count} categories still have foods in them. Move or delete those first.}}'**
  String categoryBulkDeleteSkipped(int count);

  /// Error snackbar when bulk category delete fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the selected categories. Please try again.'**
  String get categoryBulkDeleteError;

  /// Dialog title when renaming a category
  ///
  /// In en, this message translates to:
  /// **'Rename Category'**
  String get addCategoryRenameTitle;

  /// Discard guard hint for add/rename category dialog
  ///
  /// In en, this message translates to:
  /// **'Tap Cancel to discard this category.'**
  String get addCategoryDiscardHint;

  /// Text field label for category name
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get addCategoryNameLabel;

  /// Text field hint for category name
  ///
  /// In en, this message translates to:
  /// **'e.g. Nightshades'**
  String get addCategoryNameHint;

  /// Validation error for empty category name
  ///
  /// In en, this message translates to:
  /// **'Enter a category name.'**
  String get addCategoryValidationEmpty;

  /// Validation error for duplicate category name
  ///
  /// In en, this message translates to:
  /// **'A category named \"{name}\" already exists.'**
  String addCategoryValidationDuplicate(String name);

  /// Error saving category
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save \"{name}\". Please try again.'**
  String addCategorySaveError(String name);

  /// Dialog title when adding a food
  ///
  /// In en, this message translates to:
  /// **'Add Food'**
  String get addFoodTitle;

  /// Dialog title when editing a food
  ///
  /// In en, this message translates to:
  /// **'Edit Food'**
  String get addFoodEditTitle;

  /// Discard guard hint for add/edit food dialog
  ///
  /// In en, this message translates to:
  /// **'Tap Cancel to discard this food.'**
  String get addFoodDiscardHint;

  /// Text field label for food name
  ///
  /// In en, this message translates to:
  /// **'Food name'**
  String get addFoodNameLabel;

  /// Text field hint for food name
  ///
  /// In en, this message translates to:
  /// **'e.g. White Rice'**
  String get addFoodNameHint;

  /// Section label for food category picker
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get addFoodCategoryLabel;

  /// Inline error when categories fail to load in add food dialog
  ///
  /// In en, this message translates to:
  /// **'Categories couldn\'t be loaded.'**
  String get addFoodCategoriesLoadError;

  /// Validation error when no category is selected
  ///
  /// In en, this message translates to:
  /// **'Choose a category, or tap \"New Category\" to add one.'**
  String get addFoodCategoryRequired;

  /// Validation error for empty food name
  ///
  /// In en, this message translates to:
  /// **'Enter a food name.'**
  String get addFoodValidationEmpty;

  /// Validation error for duplicate food name
  ///
  /// In en, this message translates to:
  /// **'A food named \"{name}\" already exists.'**
  String addFoodValidationDuplicate(String name);

  /// Error saving food
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save \"{name}\". Please try again.'**
  String addFoodSaveError(String name);

  /// Search label showing total category count
  ///
  /// In en, this message translates to:
  /// **'Search {count} categories'**
  String addFoodSearchCategoriesCount(int count);

  /// Empty filter message in category picker
  ///
  /// In en, this message translates to:
  /// **'No categories match \"{query}\".'**
  String addFoodNoCategoriesMatch(String query);

  /// Empty state body on Start Trial screen
  ///
  /// In en, this message translates to:
  /// **'Add a food to your Food Vault before starting a trial.'**
  String get startTrialEmptyVaultBody;

  /// CTA to navigate to Food Vault from Start Trial screen
  ///
  /// In en, this message translates to:
  /// **'Go to Food Vault'**
  String get startTrialGoToVault;

  /// Empty search message with category filter active
  ///
  /// In en, this message translates to:
  /// **'Nothing matches \"{query}\" in the selected category.'**
  String startTrialNoMatchCategory(String query);

  /// Empty message when selected category has no foods
  ///
  /// In en, this message translates to:
  /// **'No foods in the selected category.'**
  String get startTrialNoFoodsInCategory;

  /// Error snackbar when starting a trial fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start this trial. Please try again.'**
  String get couldntStartTrial;

  /// Title of dialog summarizing most recent past trial
  ///
  /// In en, this message translates to:
  /// **'Past Trial on This Food'**
  String get pastTrialDialogTitle;

  /// Confirm button to start a new trial anyway
  ///
  /// In en, this message translates to:
  /// **'Start New Trial'**
  String get pastTrialStartNew;

  /// Summary when previous trial succeeded
  ///
  /// In en, this message translates to:
  /// **'You previously completed a trial on {foodName} with no concerns noted.'**
  String pastTrialSummarySuccessful(String foodName);

  /// Summary when previous trial had a most common observation tag
  ///
  /// In en, this message translates to:
  /// **'You previously ended a trial on {foodName}. Your most common observation was \"{tag}\".'**
  String pastTrialSummaryWithTag(String foodName, String tag);

  /// Summary when previous trial ended without tags
  ///
  /// In en, this message translates to:
  /// **'You previously ended a trial on {foodName} that needed a closer look.'**
  String pastTrialSummaryNeedsLook(String foodName);

  /// AppBar title for check-in sheet
  ///
  /// In en, this message translates to:
  /// **'Wellness Check-In'**
  String get checkInTitle;

  /// Intro text showing current trial stage on check-in sheet
  ///
  /// In en, this message translates to:
  /// **'Log your current experience during Stage {stageNumber}: {stageLabel}.'**
  String checkInStagePrompt(int stageNumber, String stageLabel);

  /// Section header for mood options
  ///
  /// In en, this message translates to:
  /// **'How are you feeling?'**
  String get checkInHowFeeling;

  /// Section header for observation tags
  ///
  /// In en, this message translates to:
  /// **'Personal observations (optional)'**
  String get checkInObservationsHeader;

  /// Section header for intensity rating
  ///
  /// In en, this message translates to:
  /// **'Intensity (optional)'**
  String get checkInIntensityHeader;

  /// Section header for time after eating
  ///
  /// In en, this message translates to:
  /// **'Time after eating (optional)'**
  String get checkInTimeHeader;

  /// Section header for personal notes
  ///
  /// In en, this message translates to:
  /// **'Personal notes'**
  String get checkInNotesHeader;

  /// Label on personal notes input field
  ///
  /// In en, this message translates to:
  /// **'Personal Notes (optional)'**
  String get checkInNotesLabel;

  /// Hint inside personal notes input field
  ///
  /// In en, this message translates to:
  /// **'Note any specific details or context...'**
  String get checkInNotesHint;

  /// Action pill to expand remaining observation tags
  ///
  /// In en, this message translates to:
  /// **'{count} more'**
  String checkInMoreTags(int count);

  /// Action pill to collapse extra observation tags
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get checkInShowLess;

  /// Primary save button for check-in form
  ///
  /// In en, this message translates to:
  /// **'Save Check-In'**
  String get checkInSaveCta;

  /// Switch label when logging Felt Bad
  ///
  /// In en, this message translates to:
  /// **'End this trial and mark Needs Review'**
  String get checkInEndTrialSwitch;

  /// Confirm dialog title when discarding check-in draft
  ///
  /// In en, this message translates to:
  /// **'Discard check-in?'**
  String get checkInDiscardTitle;

  /// Confirm dialog message when discarding check-in draft
  ///
  /// In en, this message translates to:
  /// **'Your notes and observations won\'t be saved.'**
  String get checkInDiscardMessage;

  /// Confirm button to discard check-in draft
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get checkInDiscardConfirm;

  /// Cancel button to stay in check-in editor
  ///
  /// In en, this message translates to:
  /// **'Keep Editing'**
  String get checkInKeepEditing;

  /// Error snackbar when saving check-in fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save check-in. Please try again.'**
  String get checkInSaveError;

  /// Error snackbar when ending trial from check-in fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t end trial. Please try again.'**
  String get checkInEndTrialError;

  /// Calm inline emergency guidance shown when Felt Bad is selected during check-in
  ///
  /// In en, this message translates to:
  /// **'If you have trouble breathing, swelling of the face or throat, or feel faint, seek emergency care right away.'**
  String get checkInEmergencyGuidance;

  /// Primary submit button label when the end-trial switch is enabled during a Felt Bad check-in
  ///
  /// In en, this message translates to:
  /// **'Save & End Trial'**
  String get checkInSaveAndEndTrialCta;

  /// Title of confirmation dialog before saving a check-in that ends the active trial
  ///
  /// In en, this message translates to:
  /// **'End this trial?'**
  String get checkInEndTrialConfirmTitle;

  /// Body of confirmation dialog before saving a check-in that ends the active trial and marks the food Needs Review
  ///
  /// In en, this message translates to:
  /// **'This will save your check-in, close the active trial, and mark this food as Needs Review.'**
  String get checkInEndTrialConfirmMessage;

  /// Container semantics when no intensity is selected
  ///
  /// In en, this message translates to:
  /// **'Intensity, optional'**
  String get intensitySemanticsUnset;

  /// Container semantics when an intensity is selected
  ///
  /// In en, this message translates to:
  /// **'Intensity, optional, currently {label}'**
  String intensitySemanticsSet(String label);

  /// Accessibility label for an intensity pill
  ///
  /// In en, this message translates to:
  /// **'{label}, intensity {level} of 5'**
  String intensityPillSemantics(String label, int level);

  /// Container semantics when no timing is selected
  ///
  /// In en, this message translates to:
  /// **'Time after eating, optional'**
  String get timeAfterSemanticsUnset;

  /// Container semantics when a timing bucket is selected
  ///
  /// In en, this message translates to:
  /// **'Time after eating, optional, currently {label}'**
  String timeAfterSemanticsSet(String label);

  /// Badge showing logged intensity rating out of 5
  ///
  /// In en, this message translates to:
  /// **'Intensity {level}/5'**
  String checkInIntensityBadge(int level);

  /// Sheet title for current stage check-ins
  ///
  /// In en, this message translates to:
  /// **'Check-Ins for This Stage'**
  String get currentStageCheckInsTitle;

  /// Empty state title inside current stage check-ins sheet
  ///
  /// In en, this message translates to:
  /// **'No check-ins for this stage'**
  String get currentStageCheckInsEmptyTitle;

  /// Empty state body inside current stage check-ins sheet
  ///
  /// In en, this message translates to:
  /// **'Check-ins for this stage appear here.'**
  String get currentStageCheckInsEmptyBody;

  /// Title of check-in timeline sheet
  ///
  /// In en, this message translates to:
  /// **'{foodName}: Check-In History'**
  String timelineSheetTitle(String foodName);

  /// Error when check-in history fails to load
  ///
  /// In en, this message translates to:
  /// **'Check-in history couldn\'t be loaded.'**
  String get timelineLoadError;

  /// Empty title in check-in timeline sheet
  ///
  /// In en, this message translates to:
  /// **'No check-ins logged yet'**
  String get timelineEmptyTitle;

  /// Empty body in check-in timeline sheet
  ///
  /// In en, this message translates to:
  /// **'Check-ins for this food appear here.'**
  String get timelineEmptyBody;

  /// Section title for active trial in timeline
  ///
  /// In en, this message translates to:
  /// **'Current Trial (Began {date})'**
  String timelineCurrentTrialTitle(String date);

  /// Empty note for active trial in timeline
  ///
  /// In en, this message translates to:
  /// **'No check-ins logged for this trial yet.'**
  String get timelineCurrentTrialEmpty;

  /// Accordion title for a past trial in timeline
  ///
  /// In en, this message translates to:
  /// **'Previous Trial ({startDate} – {endDate})'**
  String timelinePreviousTrialTitle(String startDate, String endDate);

  /// Empty note for past trial in timeline
  ///
  /// In en, this message translates to:
  /// **'No check-ins were logged during this trial.'**
  String get timelinePreviousTrialEmpty;

  /// Custom semantics action to edit check-in
  ///
  /// In en, this message translates to:
  /// **'Edit check-in'**
  String get checkInEditAction;

  /// Custom semantics action to delete check-in
  ///
  /// In en, this message translates to:
  /// **'Delete check-in'**
  String get checkInDeleteAction;

  /// Confirm dialog title for deleting a check-in
  ///
  /// In en, this message translates to:
  /// **'Delete this check-in?'**
  String get checkInDeleteConfirmTitle;

  /// Error message when deleting a check-in fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete this check-in. Please try again.'**
  String get checkInDeleteError;

  /// Dialog title for editing a check-in
  ///
  /// In en, this message translates to:
  /// **'Edit Check-In'**
  String get editCheckInTitle;

  /// Discard guard hint for edit check-in dialog
  ///
  /// In en, this message translates to:
  /// **'Tap Cancel to discard these changes.'**
  String get editCheckInDiscardHint;

  /// Section heading for observations inside edit dialog
  ///
  /// In en, this message translates to:
  /// **'Observations'**
  String get editCheckInObservationsLabel;

  /// Section heading for intensity inside edit dialog
  ///
  /// In en, this message translates to:
  /// **'Intensity'**
  String get editCheckInIntensityLabel;

  /// Section heading for time after eating inside edit dialog
  ///
  /// In en, this message translates to:
  /// **'Time After Eating'**
  String get editCheckInTimeLabel;

  /// Error message when saving edited check-in fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save this check-in. Please try again.'**
  String get editCheckInSaveError;

  /// Subtitle when food was deleted but trial history remains
  ///
  /// In en, this message translates to:
  /// **'Removed from Food Vault, history preserved'**
  String get trialHistoryDetailDeletedFood;

  /// Error when trial history detail fails to load
  ///
  /// In en, this message translates to:
  /// **'This trial\'s history couldn\'t be loaded.'**
  String get trialHistoryDetailLoadError;

  /// Message when requested trial entry no longer exists
  ///
  /// In en, this message translates to:
  /// **'This trial is no longer available.'**
  String get trialHistoryDetailUnavailable;

  /// Empty state title inside trial history detail sheet
  ///
  /// In en, this message translates to:
  /// **'No check-ins logged'**
  String get trialHistoryDetailEmpty;

  /// Empty state title for trial history screen
  ///
  /// In en, this message translates to:
  /// **'No Completed Trials Yet'**
  String get historyEmptyTitle;

  /// Empty state body for trial history screen
  ///
  /// In en, this message translates to:
  /// **'Finished trials appear here with their outcome.'**
  String get historyEmptyBody;

  /// Subtitle on history row when food was deleted
  ///
  /// In en, this message translates to:
  /// **'Food deleted, history kept'**
  String get historyFoodDeletedKept;

  /// Confirm dialog title for deleting a single trial
  ///
  /// In en, this message translates to:
  /// **'Delete this trial?'**
  String get historyDeleteTrialConfirmTitle;

  /// Confirm dialog message for deleting a single trial
  ///
  /// In en, this message translates to:
  /// **'Removes this {foodName} trial and its check-ins. This can\'t be undone.'**
  String historyDeleteTrialConfirmMessage(String foodName);

  /// Error snackbar when deleting a trial fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete this trial. Please try again.'**
  String get historyDeleteTrialError;

  /// Confirm dialog title for bulk deleting trials
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Delete 1 trial?} other{Delete {count} trials?}}'**
  String historyBulkDeleteConfirmTitle(int count);

  /// Confirm dialog message for bulk deleting trials
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Removes the selected trial and check-ins. This can\'t be undone.} other{Removes the selected trials and check-ins. This can\'t be undone.}}'**
  String historyBulkDeleteConfirmMessage(int count);

  /// Error snackbar when bulk deleting trials fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the selected trials. Please try again.'**
  String get historyBulkDeleteError;

  /// Relative completion time for today
  ///
  /// In en, this message translates to:
  /// **'Today at {time}'**
  String historyTodayAt(String time);

  /// Relative completion time for yesterday
  ///
  /// In en, this message translates to:
  /// **'Yesterday at {time}'**
  String historyYesterdayAt(String time);

  /// Relative completion date in days ago
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day ago} other{{days} days ago}}'**
  String historyDaysAgo(int days);

  /// Tooltip for check-in count badge in history row
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 check-ins} =1{1 check-in} other{{count} check-ins}}'**
  String historyCheckInCountTooltip(int count);

  /// AppBar title for Statistics screen
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statisticsTitle;

  /// Empty state title when no trials have been completed
  ///
  /// In en, this message translates to:
  /// **'No Statistics Yet'**
  String get statisticsEmptyTitle;

  /// Empty state body when no trials have been completed
  ///
  /// In en, this message translates to:
  /// **'Complete a trial to see your results here.'**
  String get statisticsEmptyBody;

  /// Accessibility label for date range chip bar
  ///
  /// In en, this message translates to:
  /// **'Time range filter'**
  String get statisticsTimeRangeSemantics;

  /// Title when selected range contains no completed trials
  ///
  /// In en, this message translates to:
  /// **'No trials in this period'**
  String get statisticsNoTrialsInRangeTitle;

  /// Body when selected range contains no completed trials
  ///
  /// In en, this message translates to:
  /// **'Nothing finished in the selected range. Try a longer one.'**
  String get statisticsNoTrialsInRangeBody;

  /// Button to reset date range filter to all time
  ///
  /// In en, this message translates to:
  /// **'Show All Time'**
  String get statisticsShowAllTime;

  /// Announcement after switching filter to all time
  ///
  /// In en, this message translates to:
  /// **'Showing all time'**
  String get statisticsShowingAllTime;

  /// KPI label for total trials
  ///
  /// In en, this message translates to:
  /// **'Total Trials'**
  String get statisticsKpiTotalTrials;

  /// KPI label for success rate
  ///
  /// In en, this message translates to:
  /// **'Success Rate'**
  String get statisticsKpiSuccessRate;

  /// KPI label for total check-ins logged
  ///
  /// In en, this message translates to:
  /// **'Check-ins Logged'**
  String get statisticsKpiCheckInsLogged;

  /// KPI label for average check-ins per trial
  ///
  /// In en, this message translates to:
  /// **'Avg Check-ins / Trial'**
  String get statisticsKpiAvgCheckIns;

  /// Chart card title for outcome distribution
  ///
  /// In en, this message translates to:
  /// **'Outcome Distribution'**
  String get statisticsOutcomeDistributionTitle;

  /// Semantics summary for outcome pie chart
  ///
  /// In en, this message translates to:
  /// **'Outcome distribution across {total, plural, =1{1 trial} other{{total} trials}}. {summary}.'**
  String statisticsOutcomeDistributionSemantics(int total, String summary);

  /// Chart card title for intensity by outcome
  ///
  /// In en, this message translates to:
  /// **'Intensity by Outcome'**
  String get statisticsIntensityTitle;

  /// Subtitle for intensity by outcome chart
  ///
  /// In en, this message translates to:
  /// **'Average of 1–5 ratings'**
  String get statisticsIntensitySubtitle;

  /// Sample size note for intensity chart
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 rated check-in} other{{count} rated check-ins}}'**
  String statisticsRatedCheckInsCount(int count);

  /// Note when an outcome has no rated check-ins
  ///
  /// In en, this message translates to:
  /// **'No ratings logged yet'**
  String get statisticsNoRatingsLogged;

  /// Semantics label for intensity bar row with data
  ///
  /// In en, this message translates to:
  /// **'{label}, average intensity {average} of 5, from {sampleNote}'**
  String statisticsIntensityRowSemantics(
    String label,
    String average,
    String sampleNote,
  );

  /// Chart card title for top observations
  ///
  /// In en, this message translates to:
  /// **'Top Reported Observations'**
  String get statisticsTopObservationsTitle;

  /// Subtitle for top observations chart
  ///
  /// In en, this message translates to:
  /// **'From Needs Review trials'**
  String get statisticsTopObservationsSubtitle;

  /// Empty note for top observations chart
  ///
  /// In en, this message translates to:
  /// **'Observations from Needs Review trials appear here.'**
  String get statisticsTopObservationsEmpty;

  /// Semantics label for observation frequency row
  ///
  /// In en, this message translates to:
  /// **'{tag}, logged {count, plural, =1{1 time} other{{count} times}}'**
  String statisticsObservationLoggedSemantics(String tag, int count);

  /// Chart card title for reaction timing
  ///
  /// In en, this message translates to:
  /// **'Reaction Timing'**
  String get statisticsReactionTimingTitle;

  /// Subtitle for reaction timing chart
  ///
  /// In en, this message translates to:
  /// **'Time after eating, Needs Review trials'**
  String get statisticsReactionTimingSubtitle;

  /// Empty note for reaction timing chart
  ///
  /// In en, this message translates to:
  /// **'Log when a reaction showed up after eating to see timing.'**
  String get statisticsReactionTimingEmpty;

  /// Semantics summary for reaction timing donut
  ///
  /// In en, this message translates to:
  /// **'Reaction timing across rated reactions. {summary}.'**
  String statisticsReactionTimingSemantics(String summary);

  /// Single bucket entry inside reaction timing semantics
  ///
  /// In en, this message translates to:
  /// **'{label}: {percent} percent'**
  String statisticsReactionTimingEntrySemantics(String label, int percent);

  /// Chart card title for category performance
  ///
  /// In en, this message translates to:
  /// **'Category Performance'**
  String get statisticsCategoryPerfTitle;

  /// Empty note for category performance chart
  ///
  /// In en, this message translates to:
  /// **'Complete trials in a few categories to compare them.'**
  String get statisticsCategoryPerfEmpty;

  /// Semantics label for category performance row
  ///
  /// In en, this message translates to:
  /// **'{categoryName}, {percent} percent success rate, {successful} of {total} trials successful'**
  String statisticsCategoryPerfSemantics(
    String categoryName,
    int percent,
    int successful,
    int total,
  );

  /// Main welcome headline on onboarding screen
  ///
  /// In en, this message translates to:
  /// **'Reintroduce foods with confidence, one stage at a time.'**
  String get onboardingTagline;

  /// Headline when returning users must re-accept updated terms
  ///
  /// In en, this message translates to:
  /// **'We\'ve Updated Our Terms'**
  String get onboardingReconsentTitle;

  /// Subtitle when returning users must re-accept updated terms
  ///
  /// In en, this message translates to:
  /// **'Please review and re-confirm the Terms of Service and Privacy Policy to continue.'**
  String get onboardingReconsentTagline;

  /// Trust badge label on onboarding
  ///
  /// In en, this message translates to:
  /// **'Private by Default'**
  String get onboardingTrustPrivate;

  /// Trust badge label clarifying non-medical nature
  ///
  /// In en, this message translates to:
  /// **'Not Medical Advice'**
  String get onboardingTrustNotMedical;

  /// Hint text below consent checkbox
  ///
  /// In en, this message translates to:
  /// **'Agree to the terms to continue.'**
  String get onboardingAgreementHint;

  /// Label for age gate row and sheet
  ///
  /// In en, this message translates to:
  /// **'Birth month & year'**
  String get onboardingAgeGateLabel;

  /// Selected birth month and year text
  ///
  /// In en, this message translates to:
  /// **'{label}: {month} {year}'**
  String onboardingAgeGateValue(String label, String month, int year);

  /// Privacy note under age gate
  ///
  /// In en, this message translates to:
  /// **'Not saved. Only used for the age check.'**
  String get onboardingAgeGateHint;

  /// Shown if age check evaluates under 16
  ///
  /// In en, this message translates to:
  /// **'Reintro Log is intended for people 16 and older. Please check back once you meet the minimum age.'**
  String get onboardingAgeGateUnderageBody;

  /// Semantics label for birth month picker wheel
  ///
  /// In en, this message translates to:
  /// **'Birth month'**
  String get onboardingBirthMonthSemantics;

  /// Semantics label for birth year picker wheel
  ///
  /// In en, this message translates to:
  /// **'Birth year'**
  String get onboardingBirthYearSemantics;

  /// Validation error shown when an entered birth year is outside the supported range
  ///
  /// In en, this message translates to:
  /// **'Enter a year between {minYear} and {maxYear}.'**
  String onboardingBirthYearRangeError(int minYear, int maxYear);

  /// Semantics label for consent checkbox
  ///
  /// In en, this message translates to:
  /// **'Agree to Terms of Service and Privacy Policy'**
  String get onboardingAgreeCheckboxSemantics;

  /// Primary CTA button on onboarding and tour screens
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStartedCta;

  /// Spinner semantics while saving consent
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get onboardingGettingStartedSemantics;

  /// Error snackbar when saving consent fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your consent. Please try again.'**
  String get onboardingConsentSaveError;

  /// Rich text consent sentence containing link placeholders for Terms and Privacy
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the {terms} and {privacy}.'**
  String consentAgreementTemplate(String terms, String privacy);

  /// Headline on onboarding tour screen
  ///
  /// In en, this message translates to:
  /// **'How Reintro Log works'**
  String get tourTitle;

  /// Badge overlaid on sample preview widget
  ///
  /// In en, this message translates to:
  /// **'SAMPLE'**
  String get tourSampleBadge;

  /// Sample food name used in onboarding preview card
  ///
  /// In en, this message translates to:
  /// **'Oats'**
  String get tourSampleFoodName;

  /// Sample timer caption in onboarding preview
  ///
  /// In en, this message translates to:
  /// **'Next check-in in'**
  String get tourNextCheckInIn;

  /// Accessibility label for onboarding preview graphic
  ///
  /// In en, this message translates to:
  /// **'Sample of a trial in progress: the food, its stage out of four, and a countdown to the next check-in'**
  String get tourPreviewSemantics;

  /// Tour feature 1 title
  ///
  /// In en, this message translates to:
  /// **'Guided Trials'**
  String get tourFeatureGuidedTrialsTitle;

  /// Tour feature 1 description
  ///
  /// In en, this message translates to:
  /// **'Reintroduce one food at a time in staged portions, with timers that prompt your next check-in.'**
  String get tourFeatureGuidedTrialsBody;

  /// Tour feature 2 title
  ///
  /// In en, this message translates to:
  /// **'Wellness Check-Ins'**
  String get tourFeatureCheckInsTitle;

  /// Tour feature 2 description
  ///
  /// In en, this message translates to:
  /// **'Log how you feel in seconds: mood, observations, intensity and timing, all optional.'**
  String get tourFeatureCheckInsBody;

  /// Tour feature 3 title
  ///
  /// In en, this message translates to:
  /// **'Review Trial Outcomes'**
  String get tourFeaturePatternsTitle;

  /// Tour feature 3 description
  ///
  /// In en, this message translates to:
  /// **'Statistics turn completed trials into outcomes and average intensity.'**
  String get tourFeaturePatternsBody;

  /// Consent note on replay intro when date is unavailable
  ///
  /// In en, this message translates to:
  /// **'You agreed to the Terms of Service and Privacy Policy.'**
  String get tourReplayConsentNote;

  /// Consent note on replay intro showing accepted date
  ///
  /// In en, this message translates to:
  /// **'You agreed to the Terms of Service and Privacy Policy on {date}.'**
  String tourReplayConsentNoteDated(String date);

  /// Title on starter kit onboarding screen
  ///
  /// In en, this message translates to:
  /// **'Start your Food Vault'**
  String get starterKitTitle;

  /// Body on starter kit onboarding screen
  ///
  /// In en, this message translates to:
  /// **'Tap a few foods to add them to your Food Vault. You can change them later.'**
  String get starterKitBody;

  /// Section title for starter food suggestions
  ///
  /// In en, this message translates to:
  /// **'Popular first foods'**
  String get starterKitSectionLabel;

  /// Hint text for starter food chips
  ///
  /// In en, this message translates to:
  /// **'Tap to add'**
  String get starterKitSectionHint;

  /// Button to add a custom food during starter kit
  ///
  /// In en, this message translates to:
  /// **'Add Your Own'**
  String get starterKitAddOwnCta;

  /// Continue button showing how many foods were added
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Continue} other{Continue with {count} added}}'**
  String starterKitContinueCta(int count);

  /// Summary count of foods added in starter kit
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 food added to your Food Vault} other{{count} foods added to your Food Vault}}'**
  String starterKitCountLabel(int count);

  /// Progress text showing suggested foods added out of total
  ///
  /// In en, this message translates to:
  /// **'{added} of {total} added'**
  String starterKitProgressLabel(int added, int total);

  /// Snackbar when starter food is added
  ///
  /// In en, this message translates to:
  /// **'Added {foodName} to your Food Vault.'**
  String starterKitAddedSnack(String foodName);

  /// Undo action for starter food addition
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get starterKitUndo;

  /// Error when undoing starter food addition fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t undo adding \"{foodName}\".'**
  String starterKitUndoError(String foodName);

  /// Error when adding a starter food fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add \"{foodName}\". Please try again.'**
  String starterKitAddError(String foodName);

  /// Error when completing onboarding fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t finish setup. Please try again.'**
  String get starterKitFinishError;

  /// Spinner semantics while finishing onboarding
  ///
  /// In en, this message translates to:
  /// **'Finishing setup'**
  String get starterKitFinishingSemantics;

  /// Starter kit category name for Dairy
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get starterCatDairy;

  /// Starter kit category name for Gluten
  ///
  /// In en, this message translates to:
  /// **'Gluten'**
  String get starterCatGluten;

  /// Starter kit category name for Eggs
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get starterCatEggs;

  /// Starter kit category name for Nuts
  ///
  /// In en, this message translates to:
  /// **'Nuts'**
  String get starterCatNuts;

  /// Starter kit category name for Soy
  ///
  /// In en, this message translates to:
  /// **'Soy'**
  String get starterCatSoy;

  /// Starter kit category name for Nightshades
  ///
  /// In en, this message translates to:
  /// **'Nightshades'**
  String get starterCatNightshades;

  /// Starter kit category name for Legumes
  ///
  /// In en, this message translates to:
  /// **'Legumes'**
  String get starterCatLegumes;

  /// Starter kit food name for Milk
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get starterFoodMilk;

  /// Starter kit food name for Cheese
  ///
  /// In en, this message translates to:
  /// **'Cheese'**
  String get starterFoodCheese;

  /// Starter kit food name for Pasta
  ///
  /// In en, this message translates to:
  /// **'Pasta'**
  String get starterFoodPasta;

  /// Starter kit food name for Eggs
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get starterFoodEggs;

  /// Starter kit food name for Peanuts
  ///
  /// In en, this message translates to:
  /// **'Peanuts'**
  String get starterFoodPeanuts;

  /// Starter kit food name for Almonds
  ///
  /// In en, this message translates to:
  /// **'Almonds'**
  String get starterFoodAlmonds;

  /// Starter kit food name for Tofu
  ///
  /// In en, this message translates to:
  /// **'Tofu'**
  String get starterFoodTofu;

  /// Starter kit food name for Tomatoes
  ///
  /// In en, this message translates to:
  /// **'Tomatoes'**
  String get starterFoodTomatoes;

  /// Starter kit food name for Chickpeas
  ///
  /// In en, this message translates to:
  /// **'Chickpeas'**
  String get starterFoodChickpeas;

  /// Title on first trial onboarding screen
  ///
  /// In en, this message translates to:
  /// **'Start your first trial'**
  String get firstTrialTitle;

  /// Body on first trial onboarding screen
  ///
  /// In en, this message translates to:
  /// **'Pick a food below to begin your first guided reintroduction.'**
  String get firstTrialBody;

  /// Skip button on first trial onboarding screen
  ///
  /// In en, this message translates to:
  /// **'I\'ll start one later'**
  String get firstTrialSkipCta;

  /// Fallback when food list is unexpectedly empty on first trial screen
  ///
  /// In en, this message translates to:
  /// **'No foods to pick from yet. You can start a trial anytime from the Home screen.'**
  String get firstTrialEmptyFallback;

  /// Shown when package version fails to load
  ///
  /// In en, this message translates to:
  /// **'Version unavailable'**
  String get aboutVersionUnavailable;

  /// Version text on About screen
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String aboutVersionLabel(String version);

  /// Section title on About screen
  ///
  /// In en, this message translates to:
  /// **'What it does'**
  String get aboutWhatItDoesTitle;

  /// Description of what the app does
  ///
  /// In en, this message translates to:
  /// **'Reintro Log helps you reintroduce foods after an elimination diet: step through staged portions, log check-ins, and see what works for you.'**
  String get aboutWhatItDoesBody;

  /// Mission section title on About screen
  ///
  /// In en, this message translates to:
  /// **'How your data stays local'**
  String get aboutMissionTitle;

  /// Mission description on About screen
  ///
  /// In en, this message translates to:
  /// **'Reintro Log stores your food list, stage timers, and check-ins on your device with no account or cloud sync.'**
  String get aboutMissionBody;

  /// Regulatory disclaimer heading on About screen
  ///
  /// In en, this message translates to:
  /// **'Not a certified medical device'**
  String get aboutNotCertifiedTitle;

  /// Regulatory disclaimer text on About screen
  ///
  /// In en, this message translates to:
  /// **'This app is not certified, cleared, or approved by the FDA, any Ministry of Health, or other regulatory body. It is a personal journaling tool. Please see the Terms of Service for full details.'**
  String get aboutUncertifiedNotice;

  /// Personal journal disclaimer on About screen
  ///
  /// In en, this message translates to:
  /// **'Reintro Log is a personal food journal designed to help you organize and track your eating experiences. It is not an assessment tool and does not provide professional guidance. Always consult a qualified professional before making major dietary or lifestyle changes.'**
  String get aboutWellnessDisclaimer;

  /// Section label for legal links
  ///
  /// In en, this message translates to:
  /// **'Legal Information'**
  String get aboutLegalSectionLabel;

  /// Link and screen title for Terms of Service
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get aboutTermsNavTitle;

  /// Link and screen title for Privacy Policy
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get aboutPrivacyNavTitle;

  /// Button to email feedback
  ///
  /// In en, this message translates to:
  /// **'Send Feedback'**
  String get aboutSendFeedback;

  /// Text in fallback sheet when no mail app is installed
  ///
  /// In en, this message translates to:
  /// **'Reach out any time at:'**
  String get aboutFeedbackFallbackBody;

  /// Tooltip to copy feedback email
  ///
  /// In en, this message translates to:
  /// **'Copy Email'**
  String get aboutCopyEmailTooltip;

  /// Tooltip after feedback email is copied
  ///
  /// In en, this message translates to:
  /// **'Email copied'**
  String get aboutEmailCopiedTooltip;

  /// Warning dialog title before enabling developer mode
  ///
  /// In en, this message translates to:
  /// **'Enable Developer Mode?'**
  String get devModeWarningTitle;

  /// Warning dialog body before enabling developer mode
  ///
  /// In en, this message translates to:
  /// **'Developer Mode shortens stage timers to a few seconds, removing the waiting period a reaction needs to show up. Use it only for testing, never during a real reintroduction.'**
  String get devModeWarningBody;

  /// Confirm button for enabling developer mode
  ///
  /// In en, this message translates to:
  /// **'Enable Anyway'**
  String get devModeWarningConfirm;

  /// Snackbar when developer mode is enabled
  ///
  /// In en, this message translates to:
  /// **'Developer Mode enabled.'**
  String get devModeEnabled;

  /// Snackbar when developer mode is disabled
  ///
  /// In en, this message translates to:
  /// **'Developer Mode disabled.'**
  String get devModeDisabled;

  /// Error snackbar when updating developer mode fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update Developer Mode. Please try again.'**
  String get devModeUpdateError;

  /// Countdown snackbar for hidden developer mode gesture
  ///
  /// In en, this message translates to:
  /// **'{remaining, plural, =1{One more tap to toggle Developer Mode.} other{{remaining} more taps to toggle Developer Mode.}}'**
  String devModeTapHint(int remaining);

  /// Last updated line on legal document screen
  ///
  /// In en, this message translates to:
  /// **'Last updated: {date}'**
  String legalLastUpdated(String date);

  /// Tooltip to copy full legal document
  ///
  /// In en, this message translates to:
  /// **'Copy text'**
  String get legalCopyTextTooltip;

  /// Tooltip to email support from legal screen
  ///
  /// In en, this message translates to:
  /// **'Email support'**
  String get legalEmailSupportTooltip;

  /// Title of notification primer bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Get a nudge when a stage ends'**
  String get notifPrimerTitle;

  /// Body of notification primer bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Get stage updates and daily check-in reminders. You can change this anytime in Settings.'**
  String get notifPrimerBody;

  /// Primary CTA in notification primer sheet
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get notifPrimerEnableCta;

  /// Secondary CTA in notification primer sheet
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get notifPrimerNotNowCta;

  /// Android notification channel name for stage timers
  ///
  /// In en, this message translates to:
  /// **'Stage Timer Complete'**
  String get notifChannelStageName;

  /// Android notification channel description for stage timers
  ///
  /// In en, this message translates to:
  /// **'Notifies when a food trial stage timer finishes'**
  String get notifChannelStageDesc;

  /// Android notification channel name for daily check-in reminders
  ///
  /// In en, this message translates to:
  /// **'Daily Check-In Reminder'**
  String get notifChannelDailyName;

  /// Android notification channel description for daily check-in reminders
  ///
  /// In en, this message translates to:
  /// **'A friendly daily nudge to log how you\'re feeling during your 5-day observation window'**
  String get notifChannelDailyDesc;

  /// Notification title when a stage timer ends
  ///
  /// In en, this message translates to:
  /// **'Stage complete'**
  String get notifStageCompleteTitle;

  /// Notification body when stage prompt is empty
  ///
  /// In en, this message translates to:
  /// **'Your stage timer finished. Time for a quick check-in.'**
  String get notifStageCompleteBodyFallback;

  /// Notification body when a named stage timer finishes
  ///
  /// In en, this message translates to:
  /// **'Stage timer finished ({stagePrompt}). Time for a quick check-in.'**
  String notifStageCompleteBody(String stagePrompt);

  /// Notification title for daily check-in reminder
  ///
  /// In en, this message translates to:
  /// **'Time for your check-in'**
  String get notifDailyReminderTitle;

  /// Notification body for daily check-in reminder
  ///
  /// In en, this message translates to:
  /// **'Take a moment to log how you feel today.'**
  String get notifDailyReminderBody;

  /// Subject passed to OS share sheet when exporting
  ///
  /// In en, this message translates to:
  /// **'Reintro Log Export'**
  String get exportShareSubject;

  /// CSV column header for food name
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get csvColFood;

  /// CSV column header for category name
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get csvColCategory;

  /// CSV column header for trial outcome
  ///
  /// In en, this message translates to:
  /// **'Trial Outcome'**
  String get csvColTrialOutcome;

  /// CSV column header for trial start timestamp
  ///
  /// In en, this message translates to:
  /// **'Trial Started'**
  String get csvColTrialStarted;

  /// CSV column header for trial end timestamp
  ///
  /// In en, this message translates to:
  /// **'Trial Ended'**
  String get csvColTrialEnded;

  /// CSV column header for check-in timestamp
  ///
  /// In en, this message translates to:
  /// **'Check-In Date'**
  String get csvColCheckInDate;

  /// CSV column header for trial stage
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get csvColStage;

  /// CSV column header for mood
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get csvColMood;

  /// CSV column header for observation tags
  ///
  /// In en, this message translates to:
  /// **'Observation Tags'**
  String get csvColObservationTags;

  /// CSV column header for notes
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get csvColNotes;

  /// CSV column header for intensity 1-5
  ///
  /// In en, this message translates to:
  /// **'Intensity (1-5)'**
  String get csvColIntensity;

  /// CSV column header for time after eating
  ///
  /// In en, this message translates to:
  /// **'Time After Eating'**
  String get csvColTimeAfterEating;

  /// Import error when backup file exceeds max size
  ///
  /// In en, this message translates to:
  /// **'This file is too large to be a Reintro Log backup.'**
  String get importErrTooLarge;

  /// Import error when backup file is invalid UTF-8 or JSON
  ///
  /// In en, this message translates to:
  /// **'This file could not be read as a Reintro Log backup.'**
  String get importErrUnreadable;

  /// Import error when file read fails
  ///
  /// In en, this message translates to:
  /// **'Could not read the selected file.'**
  String get importErrReadFile;

  /// Import error when JSON lacks required backup keys
  ///
  /// In en, this message translates to:
  /// **'This file is not a Reintro Log export.'**
  String get importErrNotExport;

  /// Import error when backup schemaVersion is newer
  ///
  /// In en, this message translates to:
  /// **'This backup was made by a newer version of the app. Please update the app and try again.'**
  String get importErrNewerVersion;

  /// Import error when backup fields cannot be decoded
  ///
  /// In en, this message translates to:
  /// **'This backup contains data the app could not understand.'**
  String get importErrBadData;

  /// Import error when a food references a missing category
  ///
  /// In en, this message translates to:
  /// **'The food \"{detail}\" in this backup refers to a category that is missing from the file.'**
  String importErrMissingCategory(String detail);

  /// Generic import validation error when a backup file has an invalid structure or field
  ///
  /// In en, this message translates to:
  /// **'This backup file has an invalid format.'**
  String get importErrInvalidFormat;

  /// Formatted inclusive date range with en-dash separator
  ///
  /// In en, this message translates to:
  /// **'{startDate} – {endDate}'**
  String commonDateRange(String startDate, String endDate);

  /// Accessibility label combining a language option title and its subtitle
  ///
  /// In en, this message translates to:
  /// **'{title}, {subtitle}'**
  String languageOptionWithSubtitleSemantics(String title, String subtitle);

  /// Latest stage check-in summary combining mood label and formatted timestamp
  ///
  /// In en, this message translates to:
  /// **'{mood}, {when}'**
  String homeStageCheckInSummary(String mood, String when);

  /// Subtitle inside edit check-in dialog combining mood and timestamp
  ///
  /// In en, this message translates to:
  /// **'{mood} · {dateTime}'**
  String editCheckInMetaSummary(String mood, String dateTime);

  /// Subtitle combining trial outcome and start/end dates
  ///
  /// In en, this message translates to:
  /// **'{outcome} · {startDate} – {endDate}'**
  String trialHistoryOutcomeDateSummary(
    String outcome,
    String startDate,
    String endDate,
  );

  /// Accessibility label combining a statistics KPI title and formatted value
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String statisticsKpiSemantics(String label, String value);

  /// Single outcome count entry inside outcome pie chart semantics summary
  ///
  /// In en, this message translates to:
  /// **'{label}: {count}'**
  String statisticsOutcomeSliceSemantics(String label, String count);

  /// Chart legend entry combining label and parenthesized count or percentage
  ///
  /// In en, this message translates to:
  /// **'{label} ({value})'**
  String statisticsLegendEntry(String label, String value);

  /// Accessibility label for an outcome intensity row with zero rated check-ins
  ///
  /// In en, this message translates to:
  /// **'{label}, {note}'**
  String statisticsIntensityEmptyRowSemantics(String label, String note);

  /// Pre-filled email subject line when sending feedback
  ///
  /// In en, this message translates to:
  /// **'Reintro Log - Feedback / Issue Report'**
  String get aboutFeedbackEmailSubject;

  /// Fallback version label in feedback email draft when package info is unavailable
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get aboutFeedbackVersionUnknown;

  /// Pre-filled email body template when sending feedback
  ///
  /// In en, this message translates to:
  /// **'App Version: {version}\nDevice OS: {os}\n\nDescribe your issue here (please don\'t include health details you\'d rather keep private):\n'**
  String aboutFeedbackEmailBody(String version, String os);

  /// Separator used to join localized items in screen-reader summary lists
  ///
  /// In en, this message translates to:
  /// **', '**
  String get commonListSeparator;

  /// Parenthesized successful-to-total trial ratio shown beside a category success percentage
  ///
  /// In en, this message translates to:
  /// **'({successful}/{total})'**
  String statisticsCategoryPerfRatio(String successful, String total);

  /// Accessibility label announcing character count and limit for the personal notes field
  ///
  /// In en, this message translates to:
  /// **'{current} of {max} characters'**
  String notesCharacterCounterSemantics(String current, String max);

  /// About row and screen title for open-source licenses
  ///
  /// In en, this message translates to:
  /// **'Open-Source Licenses'**
  String get aboutLicensesNavTitle;

  /// Error message when open-source licenses fail to load
  ///
  /// In en, this message translates to:
  /// **'Could not load open-source licenses.'**
  String get licensesLoadError;

  /// Group heading for license entries without a valid package name
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get licensesOtherGroup;

  /// Localized legal copy for termsS1Heading
  ///
  /// In en, this message translates to:
  /// **'1. Agreeing to the Terms'**
  String get termsS1Heading;

  /// Localized legal copy for termsS1Body
  ///
  /// In en, this message translates to:
  /// **'By downloading or using {appName} (the \"App\"), you agree to these Terms of Service. If you don\'t agree, please don\'t use the App. The App is published by {publisher} (\"we\", \"us\", or \"our\").\n\nYou must be at least 16 years old to use the App. At setup the App asks for your birth month and year and will not let you continue if they show you are under 16. Because the App never asks for your day of birth, the check is cautious: you pass once your 16th birthday month has fully ended. The check is self-declared, and by continuing you confirm that you are at least 16. The App does not save what you enter, only that the check was passed.'**
  String termsS1Body(String appName, String publisher);

  /// Localized legal copy for termsS2Heading
  ///
  /// In en, this message translates to:
  /// **'2. Not a Medical Device (Informational Only)'**
  String get termsS2Heading;

  /// Localized legal copy for termsS2Body
  ///
  /// In en, this message translates to:
  /// **'{appName} is strictly for personal record-keeping. It helps you track foods and log how you feel during a reintroduction phase.\n\nTHE APP DOES NOT PROVIDE MEDICAL ADVICE, DIAGNOSIS, OR TREATMENT. It does not treat, cure, or monitor any medical condition. {appName} is not reviewed or approved by the FDA, any Ministry of Health, or any other regulator. It is not a medical device.\n\nAlways talk to a qualified healthcare professional before changing your diet, especially if you have known allergies or intolerances. If you experience a medical emergency or allergic reaction, stop using the App and get medical help immediately. Do not rely on this App for urgent health situations.'**
  String termsS2Body(String appName);

  /// Localized legal copy for termsS3Heading
  ///
  /// In en, this message translates to:
  /// **'3. No Guarantee of Accuracy'**
  String get termsS3Heading;

  /// Localized legal copy for termsS3Body
  ///
  /// In en, this message translates to:
  /// **'The App hasn\'t been evaluated by any clinical or dietary board. There is no guarantee that the App or its educational content is entirely accurate, complete, or suitable for your specific situation. Please use your own judgment and your healthcare professional\'s advice.'**
  String get termsS3Body;

  /// Localized legal copy for termsS4Heading
  ///
  /// In en, this message translates to:
  /// **'4. Your Responsibilities'**
  String get termsS4Heading;

  /// Localized legal copy for termsS4Body
  ///
  /// In en, this message translates to:
  /// **'You are responsible for: (a) the accuracy of what you type into the App; (b) your own diet and lifestyle decisions; and (c) keeping your phone and any files you export or share secure, since your data lives locally on your device. You also agree not to misrepresent the App to others as a certified medical tool.'**
  String get termsS4Body;

  /// Localized legal copy for termsS5Heading
  ///
  /// In en, this message translates to:
  /// **'5. No Warranties'**
  String get termsS5Heading;

  /// Localized legal copy for termsS5Body
  ///
  /// In en, this message translates to:
  /// **'TO THE EXTENT PERMITTED BY LAW, THE APP IS PROVIDED \"AS IS\" AND \"AS AVAILABLE,\" WITHOUT WARRANTIES OF ANY KIND, EXPRESS OR IMPLIED. WE DO NOT PROMISE THAT THE APP WILL BE ERROR-FREE, UNINTERRUPTED, OR COMPLETELY SECURE, OR THAT DEFECTS WILL BE FIXED. NOTHING IN THESE TERMS REMOVES RIGHTS THAT YOU HAVE UNDER MANDATORY CONSUMER PROTECTION LAW.'**
  String get termsS5Body;

  /// Localized legal copy for termsS6Heading
  ///
  /// In en, this message translates to:
  /// **'6. Limiting Liability'**
  String get termsS6Heading;

  /// Localized legal copy for termsS6Body
  ///
  /// In en, this message translates to:
  /// **'TO THE MAXIMUM EXTENT ALLOWED BY LAW, WE ARE NOT LIABLE FOR INDIRECT, INCIDENTAL, OR CONSEQUENTIAL DAMAGES, FOR LOSS OF DATA OR PROFITS, OR FOR DECISIONS YOU MAKE ABOUT YOUR DIET OR HEALTH BASED ON YOUR USE OF THE APP. OUR TOTAL LIABILITY SHALL NOT EXCEED THE GREATER OF (A) WHAT YOU PAID FOR THE APP IN THE PAST 12 MONTHS, OR (B) \$10 USD.\n\nNOTHING IN THESE TERMS EXCLUDES OR LIMITS LIABILITY THAT CANNOT BE EXCLUDED OR LIMITED BY LAW, INCLUDING LIABILITY FOR DEATH OR PERSONAL INJURY CAUSED BY NEGLIGENCE, FOR FRAUD, OR FOR ANY RIGHT YOU HAVE UNDER MANDATORY CONSUMER PROTECTION LAW. Some regions do not allow certain exclusions, so these limits apply to you only to the extent your local law permits.'**
  String get termsS6Body;

  /// Localized legal copy for termsS7Heading
  ///
  /// In en, this message translates to:
  /// **'7. Your Own Dietary Decisions'**
  String get termsS7Heading;

  /// Localized legal copy for termsS7Body
  ///
  /// In en, this message translates to:
  /// **'Reintroducing foods can carry risks, including the possibility of an allergic reaction. The App is a record-keeping tool: built-in stage amounts and timers are general logging templates, not personalized dietary or medical directives, and the decisions you make about your diet are yours. Please discuss them with a qualified healthcare professional. This section does not limit any right you have that cannot be waived by law.'**
  String get termsS7Body;

  /// Localized legal copy for termsS8Heading
  ///
  /// In en, this message translates to:
  /// **'8. Updates to the App and Terms'**
  String get termsS8Heading;

  /// Localized legal copy for termsS8Body
  ///
  /// In en, this message translates to:
  /// **'The App may be updated, changed, or discontinued at any time. These Terms may also change; the date at the top shows the latest update. If we make a material change, the App will ask you to review and accept the new Terms before you continue using it.'**
  String get termsS8Body;

  /// Localized legal copy for termsS9Heading
  ///
  /// In en, this message translates to:
  /// **'9. Stopping Use'**
  String get termsS9Heading;

  /// Localized legal copy for termsS9Body
  ///
  /// In en, this message translates to:
  /// **'You can stop using the App at any time. Deleting the App removes the data it stores on your phone. The App\'s data is not included in device backups, so it cannot be restored from them (see the Privacy Policy). Files you exported, saved, or shared are not removed when you delete the App or your data; they are yours to manage. If the App is ever discontinued, it won\'t affect the data already saved on your device.'**
  String get termsS9Body;

  /// Localized legal copy for termsS10Heading
  ///
  /// In en, this message translates to:
  /// **'10. Governing Law'**
  String get termsS10Heading;

  /// Localized legal copy for termsS10Body
  ///
  /// In en, this message translates to:
  /// **'These Terms are governed by the laws of Malaysia, except where the mandatory consumer protection laws of your own country override this and give you additional rights.\n\nTranslations of these Terms and of the Privacy Policy are provided for convenience. If a translation differs from the English version, the English version applies, unless the law where you live says otherwise.'**
  String get termsS10Body;

  /// Localized legal copy for termsS11Heading
  ///
  /// In en, this message translates to:
  /// **'11. Contact'**
  String get termsS11Heading;

  /// Localized legal copy for termsS11Body
  ///
  /// In en, this message translates to:
  /// **'If you have questions about these Terms, reach out at {contactEmail}.'**
  String termsS11Body(String contactEmail);

  /// Localized legal copy for privacyS1Heading
  ///
  /// In en, this message translates to:
  /// **'1. The Short Version'**
  String get privacyS1Heading;

  /// Localized legal copy for privacyS1Body
  ///
  /// In en, this message translates to:
  /// **'{appName} is published by {publisher} (\"we\", \"us\", or \"our\"); you can reach us at {contactEmail}.\n\nAs of this version, {appName} does not use a backend server or require an account, and the App itself does not use the internet. Everything you enter is stored locally on your device. This policy explains where your data lives today and how you control it. If a future version changes this (for example, by adding an online feature), we\'ll update this policy first and ask you to review it before you continue.'**
  String privacyS1Body(String appName, String contactEmail, String publisher);

  /// Localized legal copy for privacyS2Heading
  ///
  /// In en, this message translates to:
  /// **'2. The Data You Enter'**
  String get privacyS2Heading;

  /// Localized legal copy for privacyS2Body
  ///
  /// In en, this message translates to:
  /// **'The App saves the foods you add, your check-ins, your notes, and your settings (including a record that you accepted these documents, and when). Check-ins and notes about how you feel may be health-related, so treat them as sensitive. The App does not ask for or use your location, your name, or your contact details, and it does not pull health records from other sources. There are no analytics, advertising, or tracking tools built into the App, and nothing in it sends your entries over the internet. We never receive your entries unless you choose to email or share them with us.'**
  String get privacyS2Body;

  /// Localized legal copy for privacyS3Heading
  ///
  /// In en, this message translates to:
  /// **'3. Everything Stays Local'**
  String get privacyS3Heading;

  /// Localized legal copy for privacyS3Body
  ///
  /// In en, this message translates to:
  /// **'In this version, everything you type stays in a local database on your device. There is no backend server, and the App does not automatically sync your data to the cloud or to anyone else.\n\nReminders are handled locally by your phone’s operating system. No push-notification servers are involved, and your check-in alerts are created on your device.\n\nYour phone, your operating system, and the app store you downloaded the App from run separately from the App. For example, if you have switched on crash or usage diagnostics on your device, the platform provider (such as Google or Apple) may receive crash information under its own privacy policy. The App does not send this itself and we do not control it.'**
  String get privacyS3Body;

  /// Localized legal copy for privacyS4Heading
  ///
  /// In en, this message translates to:
  /// **'4. Moving Your Data'**
  String get privacyS4Heading;

  /// Localized legal copy for privacyS4Body
  ///
  /// In en, this message translates to:
  /// **'The ways the App itself lets data leave your phone are: exporting or sharing a backup or spreadsheet file (from the Data & Backup section of Settings), which happens only when you press the button, and any email you choose to send us (see section 5). Importing a backup only reads a file you choose; nothing is uploaded.\n\nExport files can include sensitive details you\'ve logged, such as reactions and how you were feeling, so think about where you save or share them. Once you create a file, you are completely responsible for where you save or share it.\n\nTo share a file, the App first writes a temporary copy in its own private storage. The App removes old temporary copies when it starts, before it makes a new one, and when you use Delete All Data. Files you save to your device or send to other apps are outside the App\'s control and are not removed by Delete All Data.'**
  String get privacyS4Body;

  /// Localized legal copy for privacyS5Heading
  ///
  /// In en, this message translates to:
  /// **'5. Reaching Out to Support'**
  String get privacyS5Heading;

  /// Localized legal copy for privacyS5Body
  ///
  /// In en, this message translates to:
  /// **'If you email {contactEmail} (for example, using the \"Send Feedback\" button), we receive your email address and whatever you choose to include in the message. The App pre-fills your operating system name and app version into the draft to help with troubleshooting; you can delete this before sending. Please don\'t include health details you\'d rather keep private.\n\nOur email is provided by Google (Gmail), which processes messages under its own terms. We use support emails only to respond to you and to improve the App. We keep them until the issue is resolved and then for up to 12 months, after which we delete them. You can ask us at any time to give you a copy of, correct, or delete emails you sent us by writing to the same address.'**
  String privacyS5Body(String contactEmail);

  /// Localized legal copy for privacyS6Heading
  ///
  /// In en, this message translates to:
  /// **'6. You Are in Control'**
  String get privacyS6Heading;

  /// Localized legal copy for privacyS6Body
  ///
  /// In en, this message translates to:
  /// **'Because your data lives on your device, you have direct control over it:\n\n• View or edit anything right inside the App.\n• Export a full copy at any time from Settings.\n• Use \"Delete All Data\" in Settings to erase your journal and settings from the App. The App then rebuilds its database file so deleted entries are not left behind in it. Backup files you exported or shared elsewhere are not touched.\n• Uninstall the App to remove its data from your phone. Important: because there is no cloud sync, uninstalling will permanently delete your food logs unless you export them first.\n\nDevice backups: the App opts out of device backup on both Android and iPhone, so its data is not included in Google, iCloud or computer backups. If you lose, reset or replace your phone, your journal cannot be restored from a device backup. Use \"Back Up All Data\" in Settings to keep your own copy, and store that file somewhere safe.'**
  String get privacyS6Body;

  /// Localized legal copy for privacyS7Heading
  ///
  /// In en, this message translates to:
  /// **'7. Age Requirements'**
  String get privacyS7Heading;

  /// Localized legal copy for privacyS7Body
  ///
  /// In en, this message translates to:
  /// **'This App is not designed for children under 16. At setup, the App asks for your birth month and year to check this. That information is used only for that one-time check and is never saved; the App only keeps a yes/no record that the check was passed. The check is self-declared and we cannot verify it. The App has no user accounts or user identifiers, and we do not knowingly collect personal data from anyone under 16. If you believe a child has emailed us, please contact {contactEmail} and we will delete it.'**
  String privacyS7Body(String contactEmail);

  /// Localized legal copy for privacyS8Heading
  ///
  /// In en, this message translates to:
  /// **'8. Keeping Things Secure'**
  String get privacyS8Heading;

  /// Localized legal copy for privacyS8Body
  ///
  /// In en, this message translates to:
  /// **'Your journal is stored in a database file inside the App\'s private storage on your device. It is protected by your operating system\'s app protections, your lock screen, and device encryption, but the file itself is not separately encrypted by the App. The safety of your data therefore depends heavily on your phone\'s own security. The App is built carefully, but we cannot guarantee the safety of data on a device that is lost, shared, or compromised, or of files you export or share.'**
  String get privacyS8Body;

  /// Localized legal copy for privacyS9Heading
  ///
  /// In en, this message translates to:
  /// **'9. Your Rights'**
  String get privacyS9Heading;

  /// Localized legal copy for privacyS9Body
  ///
  /// In en, this message translates to:
  /// **'For the data in the App, you can see, change, export, and delete it yourself, as described above. For emails you send us, you can ask for access, correction, or deletion by writing to {contactEmail}. If privacy law where you live gives you other rights (for example, the right to complain to your local data protection authority), nothing in this policy limits them.'**
  String privacyS9Body(String contactEmail);

  /// Localized legal copy for privacyS10Heading
  ///
  /// In en, this message translates to:
  /// **'10. Policy Updates'**
  String get privacyS10Heading;

  /// Localized legal copy for privacyS10Body
  ///
  /// In en, this message translates to:
  /// **'This policy may change occasionally. The date at the top shows when it was last updated. If a change is material, the App will ask you to review it before you continue. You can always review it from the About screen.'**
  String get privacyS10Body;

  /// Localized legal copy for privacyS11Heading
  ///
  /// In en, this message translates to:
  /// **'11. Questions?'**
  String get privacyS11Heading;

  /// Localized legal copy for privacyS11Body
  ///
  /// In en, this message translates to:
  /// **'If you have any questions about your privacy, you can email {contactEmail}.'**
  String privacyS11Body(String contactEmail);

  /// Undo action label on snackbars
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get commonUndo;

  /// Neutral guidance shown below the reference stage portion on Home
  ///
  /// In en, this message translates to:
  /// **'Adjust per your clinician\'s plan.'**
  String get homeStageReferenceNote;

  /// Snackbar shown after advancing to the next trial stage
  ///
  /// In en, this message translates to:
  /// **'Moved to Stage {stageNumber}: {stageLabel}.'**
  String homeStageAdvancedSnack(int stageNumber, String stageLabel);

  /// Snackbar shown after advancing from the final timed stage to completion
  ///
  /// In en, this message translates to:
  /// **'All stages complete.'**
  String get homeStageAdvancedCompleteSnack;

  /// Error snackbar when undoing a stage advance fails
  ///
  /// In en, this message translates to:
  /// **'Could not restore the previous stage.'**
  String get homeUndoAdvanceError;

  /// Secondary caution shown when one earlier stage had a Felt Bad check-in
  ///
  /// In en, this message translates to:
  /// **'Earlier reaction logged in Stage {stageNumber}.'**
  String homeEarlierReactionSingleStage(int stageNumber);

  /// Secondary caution shown when multiple earlier stages had a Felt Bad check-in
  ///
  /// In en, this message translates to:
  /// **'Earlier reactions logged in Stages {stages}.'**
  String homeEarlierReactionMultipleStages(String stages);

  /// Hint text shown inside the birth year numeric text field
  ///
  /// In en, this message translates to:
  /// **'e.g. 1990'**
  String get onboardingBirthYearHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ms', 'ta', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ms':
      return AppLocalizationsMs();
    case 'ta':
      return AppLocalizationsTa();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
