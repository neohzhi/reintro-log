// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'Reintro Log';

  @override
  String get commonCancel => 'ரத்து செய்';

  @override
  String get commonDelete => 'நீக்கு';

  @override
  String get commonSave => 'சேமி';

  @override
  String get commonAdd => 'சேர்';

  @override
  String get commonEdit => 'திருத்து';

  @override
  String get commonRename => 'பெயர் மாற்று';

  @override
  String get commonClose => 'மூடு';

  @override
  String get commonDone => 'முடிந்தது';

  @override
  String get commonSkip => 'தவிர்';

  @override
  String get commonRetry => 'மீண்டும் முயற்சி';

  @override
  String get commonTryAgain => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get commonLoading => 'ஏற்றப்படுகிறது';

  @override
  String get commonDetails => 'விவரங்கள்';

  @override
  String get commonError => 'பிழை';

  @override
  String get commonSelect => 'தேர்ந்தெடு';

  @override
  String get commonSaving => 'சேமிக்கப்படுகிறது';

  @override
  String get commonAdding => 'சேர்க்கப்படுகிறது';

  @override
  String get commonErrorLoadTitle => 'ஏற்ற முடியவில்லை';

  @override
  String get commonErrorLoadBody =>
      'இதை ஏற்ற முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get commonInlineLoadError => 'இதை ஏற்ற முடியவில்லை.';

  @override
  String get commonClearSearchTooltip => 'தேடலை அழி';

  @override
  String get commonCancelSelectionTooltip => 'தேர்வை ரத்து செய்';

  @override
  String get commonSelectAllTooltip => 'அனைத்தையும் தேர்ந்தெடு';

  @override
  String get commonDeselectAllTooltip => 'தேர்வை நீக்கு';

  @override
  String get commonDeleteSelectedTooltip => 'தேர்ந்தெடுத்தவற்றை நீக்கு';

  @override
  String commonSelectedCountTitle(int count) {
    return '$count தேர்ந்தெடுக்கப்பட்டன';
  }

  @override
  String get commonActionCannotBeUndone =>
      'இந்தச் செயலைத் திரும்பப் பெற முடியாது.';

  @override
  String get commonCopiedToClipboard => 'கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது.';

  @override
  String get commonEmailCopied => 'மின்னஞ்சல் முகவரி நகலெடுக்கப்பட்டது.';

  @override
  String get commonNotSelected => 'தேர்ந்தெடுக்கப்படவில்லை';

  @override
  String get commonDeletedFoodName => 'நீக்கப்பட்ட உணவு';

  @override
  String get commonFoodUnavailable => 'உணவு கிடைக்கவில்லை';

  @override
  String get navActiveTrial => 'நடப்பு முயற்சி';

  @override
  String get navFoodVault => 'உணவுப் பெட்டகம்';

  @override
  String get navStatistics => 'புள்ளிவிவரம்';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get statusSuccessful => 'வெற்றிகரமானது';

  @override
  String get statusNeedsReview => 'மதிப்பாய்வு தேவை';

  @override
  String get statusUntested => 'சோதிக்கப்படாதது';

  @override
  String statusSemantics(String label) {
    return 'நிலை: $label';
  }

  @override
  String get stagePromptHalfTeaspoon => '½ தேக்கரண்டி முயற்சிக்கவும்';

  @override
  String get stagePromptOneTeaspoon => '1 தேக்கரண்டி முயற்சிக்கவும்';

  @override
  String get stagePromptOneAndHalfTeaspoon => '1½ தேக்கரண்டி முயற்சிக்கவும்';

  @override
  String get stagePromptFiveDayObservation => 'வழக்கமான அளவு முயற்சிக்கவும்';

  @override
  String get stagePromptComplete => 'உணவு முயற்சி முடிந்தது';

  @override
  String get stageShortHalfTeaspoon => '½ தேக்கரண்டி';

  @override
  String get stageShortOneTeaspoon => '1 தேக்கரண்டி';

  @override
  String get stageShortOneAndHalfTeaspoon => '1½ தேக்கரண்டி';

  @override
  String get stageShortFiveDayObservation => 'வழக்கமான அளவு';

  @override
  String get stageShortComplete => 'முயற்சி முடிந்தது';

  @override
  String get stageButtonStart15Min => '15 நிமிட டைமரைத் தொடங்கு';

  @override
  String get stageButtonStart2Hour => '2 மணி நேர டைமரைத் தொடங்கு';

  @override
  String get stageButtonStart5Day => '5 நாள் டைமரைத் தொடங்கு';

  @override
  String stageGroupHeader(int stageNumber, String stageLabel) {
    return 'நிலை $stageNumber: $stageLabel';
  }

  @override
  String get stageOtherCheckIns => 'பிற பதிவுகள்';

  @override
  String get moodFeltGood => 'நன்றாக உணர்ந்தேன்';

  @override
  String get moodNotSure => 'உறுதியாகத் தெரியவில்லை';

  @override
  String get moodFeltBad => 'சிரமமாக உணர்ந்தேன்';

  @override
  String get moodEndTrial => 'முயற்சியை முடி';

  @override
  String get timeAfterUnder30Min => '< 30 நிமி.';

  @override
  String get timeAfter30To60Min => '30–60 நிமி.';

  @override
  String get timeAfter1To2Hrs => '1–2 மணி';

  @override
  String get timeAfter2To4Hrs => '2–4 மணி';

  @override
  String get timeAfter4To8Hrs => '4–8 மணி';

  @override
  String get timeAfterOver8Hrs => '8+ மணி';

  @override
  String timeAfterEatingDisplay(String duration) {
    return 'சாப்பிட்டு $duration கழித்து';
  }

  @override
  String get intensityLevel1 => 'லேசானது';

  @override
  String get intensityLevel2 => 'சிறியது';

  @override
  String get intensityLevel3 => 'மிதமானது';

  @override
  String get intensityLevel4 => 'அதிகம்';

  @override
  String get intensityLevel5 => 'மிக அதிகம்';

  @override
  String get obsTagLowEnergy => 'ஆற்றல் குறைவு';

  @override
  String get obsTagBrainFog => 'கவனக்குறைவு';

  @override
  String get obsTagDigestiveDiscomfort => 'செரிமான அசௌகரியம்';

  @override
  String get obsTagJointDiscomfort => 'மூட்டு அசௌகரியம்';

  @override
  String get obsTagSkinReaction => 'தோல் எதிர்வினை';

  @override
  String get obsTagSleepDisruption => 'தூக்கத் தடை';

  @override
  String get obsTagMoodChange => 'மனநிலை மாற்றம்';

  @override
  String get obsTagHeadache => 'தலைவலி';

  @override
  String get themeModeSystem => 'சாதனம்';

  @override
  String get themeModeLight => 'ஒளி';

  @override
  String get themeModeDark => 'இருள்';

  @override
  String get dateRangeLast30Days => 'கடந்த 30 நாட்கள்';

  @override
  String get dateRange6Months => '6 மாதங்கள்';

  @override
  String get dateRangeAllTime => 'எல்லா காலமும்';

  @override
  String countdownDaysHours(int days, int hours) {
    return '$daysநா $hoursம';
  }

  @override
  String countdownHoursMinutes(int hours, int minutes) {
    return '$hoursம $minutesநி';
  }

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get settingsAppearanceSection => 'தோற்றம்';

  @override
  String get settingsThemeSemantics => 'தீம்';

  @override
  String get settingsLanguageTitle => 'மொழி';

  @override
  String get languageSystemDefault => 'சாதன இயல்பு';

  @override
  String languageSystemDefaultSubtitle(String resolvedLanguage) {
    return '$resolvedLanguage பயன்படுத்தப்படுகிறது';
  }

  @override
  String languageAccordionSemantics(String language) {
    return 'மொழி, தற்போது $language';
  }

  @override
  String languageChangedAnnouncement(String language) {
    return 'மொழி $language ஆக மாற்றப்பட்டது';
  }

  @override
  String get settingsAccessibilitySection => 'அணுகல்தன்மை';

  @override
  String get settingsReduceMotion => 'அசைவைக் குறை';

  @override
  String get settingsLargeText => 'பெரிய எழுத்து';

  @override
  String get settingsIncreaseContrast => 'மாறுபாட்டை அதிகரி';

  @override
  String get settingsDataBackupSection => 'தரவு மற்றும் காப்புப்பிரதி';

  @override
  String get settingsBackUpAllData => 'அனைத்துத் தரவையும் காப்பு எடு';

  @override
  String get settingsExportCsv => 'விரிதாளாக ஏற்றுமதி செய்';

  @override
  String get settingsImportData => 'தரவை இறக்குமதி செய்';

  @override
  String get settingsDeleteAllData => 'அனைத்துத் தரவையும் நீக்கு';

  @override
  String get settingsExporting => 'ஏற்றுமதி ஆகிறது…';

  @override
  String get settingsImporting => 'இறக்குமதி ஆகிறது…';

  @override
  String get settingsDeleting => 'நீக்கப்படுகிறது…';

  @override
  String get settingsNotificationsSection => 'அறிவிப்புகள்';

  @override
  String get settingsNotificationsError =>
      'அறிவிப்பு அமைப்புகளைப் படிக்க முடியவில்லை.';

  @override
  String get settingsAlertsTitle => 'நிலை & பதிவு நினைவூட்டல்கள்';

  @override
  String get settingsAlertsTurnOnInOs => 'சாதன அமைப்புகளில் இயக்கவும்';

  @override
  String get settingsAlertsSubtitle =>
      'நிலை டைமர்கள் மற்றும் தினசரிப் பதிவு நினைவூட்டல்களை அனுமதிக்கவும்';

  @override
  String get settingsEnable => 'இயக்கு';

  @override
  String get settingsAllowedBadge => 'அனுமதி உள்ளது';

  @override
  String get settingsAboutSection => 'பற்றி';

  @override
  String get settingsAboutTheApp => 'செயலியைப் பற்றி';

  @override
  String get settingsReplayIntro => 'அறிமுகத்தை மீண்டும் காட்டு';

  @override
  String settingsVersionLabel(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get settingsSaveError =>
      'அந்த அமைப்பைச் சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get settingsNotificationUpdateError =>
      'அறிவிப்பு அமைப்புகளைப் புதுப்பிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get settingsExportDialogTitle => 'ஏற்றுமதி';

  @override
  String get settingsExportSaveToDevice => 'சாதனத்தில் சேமி';

  @override
  String get settingsExportShare => 'பகிர்';

  @override
  String get settingsSaved => 'சேமிக்கப்பட்டது.';

  @override
  String get settingsExportFailed =>
      'ஏற்றுமதி தோல்வியடைந்தது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get settingsImportConfirmTitle => 'தரவை இறக்குமதி செய்யவா?';

  @override
  String get settingsImportConfirmMessage =>
      'காப்புப்பிரதியிலுள்ள உணவுகள், வகைகள் மற்றும் முயற்சி வரலாறு இந்தச் சாதனத்தில் சேர்க்கப்படும். பொருந்தும் பதிவுகள் புதுப்பிக்கப்படும்.';

  @override
  String get settingsImportChooseFile => 'கோப்பைத் தேர்ந்தெடு';

  @override
  String settingsImportSuccess(int foods, int categories, int trials) {
    return '$foods உணவுகள், $categories வகைகள் மற்றும் $trials முயற்சி வரலாற்றுப் பதிவுகள் இறக்குமதி செய்யப்பட்டன.';
  }

  @override
  String get settingsImportFailed =>
      'இறக்குமதி தோல்வியடைந்தது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get settingsDeleteAllTitle => 'அனைத்துத் தரவையும் நீக்கவா?';

  @override
  String get settingsDeleteAllMessage =>
      'இந்தச் செயலியிலுள்ள உங்கள் பதிவேடும் அமைப்புகளும் நிரந்தரமாக நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது. நீங்கள் முன்பு ஏற்றுமதி செய்த அல்லது பகிர்ந்த காப்புக் கோப்புகள் நீக்கப்படாது.';

  @override
  String get settingsDeleteAllConfirm => 'அனைத்தையும் நீக்கு';

  @override
  String get settingsDeleteAllFailed =>
      'தரவை நீக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get startupErrorTitle => 'Reintro Log தொடங்க முடியவில்லை';

  @override
  String get startupErrorBody =>
      'உங்கள் சேமித்த தரவு மாறவில்லை. மீண்டும் முயற்சிக்கவும். தொடர்ந்து நடந்தால் தொலைபேசியை மீண்டும் தொடங்கவும். செயலியை நீக்க வேண்டாம்; அது உங்கள் தரவை அழித்துவிடும்.';

  @override
  String get startupErrorTryAgain => 'மீண்டும் முயற்சி';

  @override
  String get startupErrorCopyDetails => 'விவரங்களை நகலெடு';

  @override
  String get startupErrorDetailsCopied => 'விவரங்கள் நகலெடுக்கப்பட்டன';

  @override
  String get homeTitle => 'நடப்பு முயற்சி';

  @override
  String get homeTrialOptionsTooltip => 'முயற்சி விருப்பங்கள்';

  @override
  String get homeDiscardTrialCta => 'முயற்சியை விலக்கு';

  @override
  String get homeNoActiveTrialTitle => 'நடப்பு உணவு முயற்சி இல்லை';

  @override
  String get homeNoActiveTrialBody =>
      'தொடங்க உங்கள் உணவுப் பெட்டகத்திலிருந்து ஒரு உணவைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get homeStartTrialCta => 'உணவு முயற்சியைத் தொடங்கு';

  @override
  String get homeStartTimerError =>
      'டைமரைத் தொடங்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get homeAdvanceStageError =>
      'அடுத்த நிலைக்குச் செல்ல முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get homeDiscardTrialTitle => 'இந்த உணவு முயற்சியை விலக்கவா?';

  @override
  String get homeDiscardTrialMessage =>
      'வரலாற்றில் சேமிக்காமல் அனைத்து முன்னேற்றமும் நீக்கப்படும். உணவின் நிலை மாறாது.';

  @override
  String get homeKeepGoing => 'தொடரவும்';

  @override
  String get homeDiscardTrialError =>
      'இந்த முயற்சியை விலக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get homeMarkSuccessful => 'வெற்றிகரமானது எனக் குறி';

  @override
  String homeEndTrialConfirmTitle(String label) {
    return '$label?';
  }

  @override
  String get homeEndTrialSuccessfulMessage =>
      'இது முயற்சியை முடித்து, உங்கள் உணவுப் பெட்டகத்தில் இந்த உணவை வெற்றிகரமானது எனக் குறிக்கும்.';

  @override
  String get homeEndTrialNeedsReviewMessage =>
      'இது முயற்சியை முடித்து, உங்கள் உணவுப் பெட்டகத்தில் இந்த உணவை மதிப்பாய்வு தேவை எனக் குறிக்கும்.';

  @override
  String get homeUpdateTrialError =>
      'இந்த முயற்சியைப் புதுப்பிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get homeStageCheckInsTitle => 'நிலை பதிவுகள்';

  @override
  String homeLoggedCount(int count) {
    return '$count பதிவுகள்';
  }

  @override
  String get homeNoStageCheckInsYet => 'இந்த நிலைக்கு இன்னும் பதிவுகள் இல்லை.';

  @override
  String get homeCurrentFoodTrialLabel => 'தற்போதைய உணவு முயற்சி';

  @override
  String get homeCompleteBadge => 'முடிந்தது';

  @override
  String homeStageProgressBadge(int current, int total) {
    return 'நிலை $current / $total';
  }

  @override
  String homeAllStagesCompleteSemantics(int total) {
    return 'மொத்த $total நிலைகளும் முடிந்தன';
  }

  @override
  String homeStageProgressSemantics(int current, int total, String stageLabel) {
    return 'நிலை $current / $total: $stageLabel';
  }

  @override
  String get homeStageTimerHeader => 'நிலை கண்காணிப்பு டைமர்';

  @override
  String get homeTimerRemaining => 'மீதம்';

  @override
  String homeTimeRemainingSemantics(String duration) {
    return 'மீதமுள்ள நேரம் $duration';
  }

  @override
  String get homeTimerInProgress => 'நடைபெறுகிறது…';

  @override
  String get homeProceedToNextStage => 'அடுத்த நிலைக்குச் செல்';

  @override
  String get homeFinishTrial => 'உணவு முயற்சியை முடி';

  @override
  String get homeProceedWithCaution => 'கவனத்துடன் தொடர்';

  @override
  String get homeFeltBadCautionWarning =>
      'இந்த நிலையில் \"சிரமமாக உணர்ந்தேன்\" என்று பதிவு செய்துள்ளீர்கள். தொடர்வதற்கு முன் உங்கள் குறிப்புகளைப் பாருங்கள்.';

  @override
  String get homeLogCheckInCta => 'பதிவு செய்';

  @override
  String get homeTrialCompleteTitle => 'உணவு முயற்சி முடிந்தது';

  @override
  String get homeTrialCompleteQuestion =>
      'மொத்தத்தில் இந்த உணவு எப்படி இருந்தது?';

  @override
  String get homeSavingOutcomeSemantics => 'முயற்சி முடிவு சேமிக்கப்படுகிறது';

  @override
  String get dayProgressCompleteTitle => '5 நாள் கண்காணிப்பு முடிந்தது';

  @override
  String dayProgressTitle(int current, int total) {
    return 'நாள் $current / $total';
  }

  @override
  String get dayProgressAllObserved => '5 நாட்களும் கண்காணிக்கப்பட்டன';

  @override
  String dayProgressRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்னும் $count நாட்கள்',
      one: 'இன்னும் 1 நாள்',
    );
    return '$_temp0';
  }

  @override
  String get dayProgressCompleteSemantics => '5 கண்காணிப்பு நாட்களும் முடிந்தன';

  @override
  String dayProgressSemantics(int current, int total) {
    return 'கண்காணிப்பு காலத்தில் நாள் $current / $total';
  }

  @override
  String get foodVaultTitle => 'உணவுப் பெட்டகம்';

  @override
  String get foodVaultFilterAll => 'அனைத்து உணவுகள்';

  @override
  String get foodVaultManageCategoriesTooltip => 'வகைகளை நிர்வகி';

  @override
  String get foodVaultSearchHint => 'உணவுகள் அல்லது வகைகளைத் தேடு';

  @override
  String get foodVaultAddFoodTooltip => 'உணவு சேர்';

  @override
  String get foodVaultNoSearchTitle => 'உணவுகள் கிடைக்கவில்லை';

  @override
  String foodVaultNoSearchAllBody(String query) {
    return 'உங்கள் உணவுப் பெட்டகத்தில் \"$query\" உடன் பொருந்தும் உணவு அல்லது வகை இல்லை.';
  }

  @override
  String foodVaultNoSearchFilterBody(String filter, String query) {
    return '\"$filter\" இல் \"$query\" உடன் பொருந்தும் உணவு அல்லது வகை இல்லை.';
  }

  @override
  String get foodVaultEmptyAllTitle => 'இன்னும் உணவுகள் இல்லை';

  @override
  String get foodVaultEmptyAllBody =>
      'மீண்டும் அறிமுகப் பதிவைத் தொடங்க ஒரு உணவைச் சேர்க்கவும்.';

  @override
  String get foodVaultEmptyUntestedTitle => 'சோதிக்கப்படாத உணவுகள் இல்லை';

  @override
  String get foodVaultEmptyUntestedBody =>
      'நீங்கள் சேர்க்கும் உணவுகள் முதலில் இங்கு சோதிக்கப்படாதவையாக இருக்கும்.';

  @override
  String get foodVaultEmptySuccessfulTitle =>
      'வெற்றிகரமான உணவுகள் இன்னும் இல்லை';

  @override
  String get foodVaultEmptySuccessfulBody =>
      'முழு முயற்சியை முடித்த உணவுகள் இங்கு தோன்றும்.';

  @override
  String get foodVaultEmptyReviewTitle => 'மதிப்பாய்வு தேவைப்படும் உணவு இல்லை';

  @override
  String get foodVaultEmptyReviewBody =>
      'இடையில் முடிக்கப்பட்ட முயற்சிகளின் உணவுகள் இங்கு தோன்றும்.';

  @override
  String get foodDeleteActiveTrialBlocked =>
      'இந்த உணவில் நடப்பு முயற்சி உள்ளது — முதலில் அதை முடிக்கவும் அல்லது விலக்கவும்.';

  @override
  String foodDeleteError(String name) {
    return '\"$name\"-ஐ நீக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String foodDeleteConfirmTitle(String name) {
    return '\"$name\"-ஐ நீக்கவா?';
  }

  @override
  String get foodDeleteConfirmMessage =>
      'உணவுப் பெட்டகத்திலிருந்து நீக்கப்படும். முயற்சி வரலாறு பாதுகாக்கப்படும்.';

  @override
  String foodBulkDeleteConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count உணவுகளை நீக்கவா?',
      one: '1 உணவை நீக்கவா?',
    );
    return '$_temp0';
  }

  @override
  String foodBulkDeleteConfirmMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'தேர்ந்தெடுக்கப்பட்ட உணவுகள் உணவுப் பெட்டகத்திலிருந்து நீக்கப்படும். முயற்சி வரலாறு பாதுகாக்கப்படும்.',
      one: 'தேர்ந்தெடுக்கப்பட்ட உணவு உணவுப் பெட்டகத்திலிருந்து நீக்கப்படும். முயற்சி வரலாறு பாதுகாக்கப்படும்.',
    );
    return '$_temp0';
  }

  @override
  String foodBulkDeleteSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count உணவுகளில் நடப்பு முயற்சிகள் உள்ளன — முதலில் அவற்றை முடிக்கவும் அல்லது விலக்கவும்.',
      one: '1 உணவில் நடப்பு முயற்சி உள்ளது — முதலில் அதை முடிக்கவும் அல்லது விலக்கவும்.',
    );
    return '$_temp0';
  }

  @override
  String get foodBulkDeleteError =>
      'தேர்ந்தெடுக்கப்பட்ட உணவுகளை நீக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String foodMoreOptionsTooltip(String name) {
    return '$name-க்கான கூடுதல் விருப்பங்கள்';
  }

  @override
  String get foodDetailTitle => 'உணவு விவரங்கள்';

  @override
  String get foodDetailEditTooltip => 'உணவைத் திருத்து';

  @override
  String get foodDetailDeleteTooltip => 'உணவை நீக்கு';

  @override
  String get foodDetailDeleteBlockedTooltip =>
      'முதலில் நடப்பு முயற்சியை முடிக்கவும் அல்லது விலக்கவும்';

  @override
  String get foodDetailMissing => 'இந்த உணவு இனி இல்லை.';

  @override
  String get foodDetailDeleteError =>
      'இந்த உணவை நீக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get foodDetailStartingTrialSemantics => 'முயற்சி தொடங்கப்படுகிறது';

  @override
  String get foodDetailTrialOngoing => 'முயற்சி நடைபெறுகிறது…';

  @override
  String get foodDetailFinishCurrentFirst =>
      'முதலில் தற்போதைய முயற்சியை முடிக்கவும்';

  @override
  String get foodDetailHistoryTitle => 'முயற்சி வரலாறு';

  @override
  String get foodDetailViewFullHistory => 'முழு வரலாற்றைப் பார்';

  @override
  String get foodDetailLoadingHistorySemantics =>
      'முயற்சி வரலாறு ஏற்றப்படுகிறது';

  @override
  String get foodDetailHistoryLoadError => 'முயற்சி வரலாற்றை ஏற்ற முடியவில்லை.';

  @override
  String get foodDetailNoPastTrialsTitle => 'முந்தைய முயற்சிகள் இல்லை';

  @override
  String get foodDetailNoPastTrialsBody =>
      'இந்த உணவிற்கு முயற்சி செய்ததும் அது இங்கு தோன்றும்.';

  @override
  String get foodDetailDeleteTrialAction => 'முயற்சியை நீக்கு';

  @override
  String get categoriesTitle => 'வகைகளை நிர்வகி';

  @override
  String get categoriesNewCta => 'புதிய வகை';

  @override
  String get categoriesEmptyTitle => 'இன்னும் வகைகள் இல்லை';

  @override
  String get categoriesEmptyBody => 'உங்கள் வகைகள் இங்கு தோன்றும்.';

  @override
  String get categoriesSearchHint => 'வகைகளைத் தேடு';

  @override
  String get categoriesNoSearchTitle => 'வகைகள் கிடைக்கவில்லை';

  @override
  String categoriesNoSearchBody(String query) {
    return '\"$query\" உடன் எதுவும் பொருந்தவில்லை.';
  }

  @override
  String categoryDeleteConfirmTitle(String name) {
    return '\"$name\"-ஐ நீக்கவா?';
  }

  @override
  String get categoryDeleteConfirmMessage => 'இதைத் திரும்பப் பெற முடியாது.';

  @override
  String get categoryDeleteInUse =>
      'இந்த வகையில் இன்னும் உணவுகள் உள்ளன — முதலில் அவற்றை மாற்றவும் அல்லது நீக்கவும்.';

  @override
  String categoryDeleteError(String name) {
    return '\"$name\"-ஐ நீக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String categoryBulkDeleteConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வகைகளை நீக்கவா?',
      one: '1 வகையை நீக்கவா?',
    );
    return '$_temp0';
  }

  @override
  String categoryBulkDeleteSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count வகைகளில் இன்னும் உணவுகள் உள்ளன — முதலில் அவற்றை மாற்றவும் அல்லது நீக்கவும்.',
      one: '1 வகையில் இன்னும் உணவுகள் உள்ளன — முதலில் அவற்றை மாற்றவும் அல்லது நீக்கவும்.',
    );
    return '$_temp0';
  }

  @override
  String get categoryBulkDeleteError =>
      'தேர்ந்தெடுக்கப்பட்ட வகைகளை நீக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get addCategoryRenameTitle => 'வகையின் பெயரை மாற்று';

  @override
  String get addCategoryDiscardHint =>
      'இந்த வகையை விலக்க ரத்து செய் என்பதைத் தட்டவும்.';

  @override
  String get addCategoryNameLabel => 'வகைப் பெயர்';

  @override
  String get addCategoryNameHint => 'எ.கா. தக்காளி வகை';

  @override
  String get addCategoryValidationEmpty => 'வகைப் பெயரை உள்ளிடவும்.';

  @override
  String addCategoryValidationDuplicate(String name) {
    return '\"$name\" என்ற வகை ஏற்கனவே உள்ளது.';
  }

  @override
  String addCategorySaveError(String name) {
    return '\"$name\"-ஐச் சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String get addFoodTitle => 'உணவு சேர்';

  @override
  String get addFoodEditTitle => 'உணவைத் திருத்து';

  @override
  String get addFoodDiscardHint =>
      'இந்த உணவை விலக்க ரத்து செய் என்பதைத் தட்டவும்.';

  @override
  String get addFoodNameLabel => 'உணவின் பெயர்';

  @override
  String get addFoodNameHint => 'எ.கா. வெள்ளை அரிசி';

  @override
  String get addFoodCategoryLabel => 'வகை';

  @override
  String get addFoodCategoriesLoadError => 'வகைகளை ஏற்ற முடியவில்லை.';

  @override
  String get addFoodCategoryRequired =>
      'ஒரு வகையைத் தேர்ந்தெடுக்கவும், அல்லது \"புதிய வகை\" தட்டிச் சேர்க்கவும்.';

  @override
  String get addFoodValidationEmpty => 'உணவின் பெயரை உள்ளிடவும்.';

  @override
  String addFoodValidationDuplicate(String name) {
    return '\"$name\" என்ற உணவு ஏற்கனவே உள்ளது.';
  }

  @override
  String addFoodSaveError(String name) {
    return '\"$name\"-ஐச் சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String addFoodSearchCategoriesCount(int count) {
    return '$count வகைகளைத் தேடு';
  }

  @override
  String addFoodNoCategoriesMatch(String query) {
    return '\"$query\" உடன் எந்த வகையும் பொருந்தவில்லை.';
  }

  @override
  String get startTrialEmptyVaultBody =>
      'முயற்சியைத் தொடங்கும் முன் உணவுப் பெட்டகத்தில் ஒரு உணவைச் சேர்க்கவும்.';

  @override
  String get startTrialGoToVault => 'உணவுப் பெட்டகத்திற்குச் செல்';

  @override
  String startTrialNoMatchCategory(String query) {
    return 'தேர்ந்தெடுக்கப்பட்ட வகையில் \"$query\" உடன் எதுவும் பொருந்தவில்லை.';
  }

  @override
  String get startTrialNoFoodsInCategory =>
      'தேர்ந்தெடுக்கப்பட்ட வகையில் உணவுகள் இல்லை.';

  @override
  String get couldntStartTrial =>
      'இந்த முயற்சியைத் தொடங்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get pastTrialDialogTitle => 'இந்த உணவின் முந்தைய முயற்சி';

  @override
  String get pastTrialStartNew => 'புதிய முயற்சி தொடங்கு';

  @override
  String pastTrialSummarySuccessful(String foodName) {
    return 'முன்பு $foodName முயற்சியை எந்தக் கவலையும் இன்றி முடித்துள்ளீர்கள்.';
  }

  @override
  String pastTrialSummaryWithTag(String foodName, String tag) {
    return 'முன்பு $foodName முயற்சியை முடித்துள்ளீர்கள். அதிகம் பதிவான அவதானிப்பு \"$tag\".';
  }

  @override
  String pastTrialSummaryNeedsLook(String foodName) {
    return 'முன்பு $foodName முயற்சியை கூடுதல் கவனம் தேவைப்பட்டதால் முடித்துள்ளீர்கள்.';
  }

  @override
  String get checkInTitle => 'நலன் பதிவு';

  @override
  String checkInStagePrompt(int stageNumber, String stageLabel) {
    return 'நிலை $stageNumber: $stageLabel இல் உங்கள் தற்போதைய அனுபவத்தைப் பதிவு செய்யுங்கள்.';
  }

  @override
  String get checkInHowFeeling => 'நீங்கள் எப்படி உணர்கிறீர்கள்?';

  @override
  String get checkInObservationsHeader => 'தனிப்பட்ட அவதானிப்புகள் (விருப்பம்)';

  @override
  String get checkInIntensityHeader => 'தீவிரம் (விருப்பம்)';

  @override
  String get checkInTimeHeader => 'சாப்பிட்ட பிறகு நேரம் (விருப்பம்)';

  @override
  String get checkInNotesHeader => 'தனிப்பட்ட குறிப்புகள்';

  @override
  String get checkInNotesLabel => 'தனிப்பட்ட குறிப்புகள் (விருப்பம்)';

  @override
  String get checkInNotesHint =>
      'குறிப்பிட்ட விவரங்கள் அல்லது சூழலை எழுதுங்கள்...';

  @override
  String checkInMoreTags(int count) {
    return 'மேலும் $count';
  }

  @override
  String get checkInShowLess => 'குறைவாகக் காட்டு';

  @override
  String get checkInSaveCta => 'பதிவைச் சேமி';

  @override
  String get checkInEndTrialSwitch =>
      'இந்த முயற்சியை முடித்து மதிப்பாய்வு தேவை எனக் குறி';

  @override
  String get checkInDiscardTitle => 'பதிவை விலக்கவா?';

  @override
  String get checkInDiscardMessage =>
      'உங்கள் குறிப்புகளும் அவதானிப்புகளும் சேமிக்கப்படாது.';

  @override
  String get checkInDiscardConfirm => 'விலக்கு';

  @override
  String get checkInKeepEditing => 'தொடர்ந்து திருத்து';

  @override
  String get checkInSaveError =>
      'பதிவைச் சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get checkInEndTrialError =>
      'முயற்சியை முடிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get intensitySemanticsUnset => 'தீவிரம், விருப்பம்';

  @override
  String intensitySemanticsSet(String label) {
    return 'தீவிரம், விருப்பம், தற்போது $label';
  }

  @override
  String intensityPillSemantics(String label, int level) {
    return '$label, தீவிரம் $level / 5';
  }

  @override
  String get timeAfterSemanticsUnset => 'சாப்பிட்ட பிறகு நேரம், விருப்பம்';

  @override
  String timeAfterSemanticsSet(String label) {
    return 'சாப்பிட்ட பிறகு நேரம், விருப்பம், தற்போது $label';
  }

  @override
  String checkInIntensityBadge(int level) {
    return 'தீவிரம் $level/5';
  }

  @override
  String get currentStageCheckInsTitle => 'இந்த நிலைக்கான பதிவுகள்';

  @override
  String get currentStageCheckInsEmptyTitle => 'இந்த நிலைக்குப் பதிவுகள் இல்லை';

  @override
  String get currentStageCheckInsEmptyBody =>
      'இந்த நிலைக்கான பதிவுகள் இங்கு தோன்றும்.';

  @override
  String timelineSheetTitle(String foodName) {
    return '$foodName — பதிவு வரலாறு';
  }

  @override
  String get timelineLoadError => 'பதிவு வரலாற்றை ஏற்ற முடியவில்லை.';

  @override
  String get timelineEmptyTitle => 'இன்னும் பதிவுகள் இல்லை';

  @override
  String get timelineEmptyBody => 'இந்த உணவுக்கான பதிவுகள் இங்கு தோன்றும்.';

  @override
  String timelineCurrentTrialTitle(String date) {
    return 'தற்போதைய முயற்சி ($date தொடங்கியது)';
  }

  @override
  String get timelineCurrentTrialEmpty =>
      'இந்த முயற்சிக்கு இன்னும் பதிவுகள் இல்லை.';

  @override
  String timelinePreviousTrialTitle(String startDate, String endDate) {
    return 'முந்தைய முயற்சி ($startDate – $endDate)';
  }

  @override
  String get timelinePreviousTrialEmpty =>
      'இந்த முயற்சியின் போது பதிவுகள் எதுவும் செய்யப்படவில்லை.';

  @override
  String get checkInEditAction => 'பதிவைத் திருத்து';

  @override
  String get checkInDeleteAction => 'பதிவை நீக்கு';

  @override
  String get checkInDeleteConfirmTitle => 'இந்தப் பதிவை நீக்கவா?';

  @override
  String get checkInDeleteError =>
      'இந்தப் பதிவை நீக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get editCheckInTitle => 'பதிவைத் திருத்து';

  @override
  String get editCheckInDiscardHint =>
      'மாற்றங்களை விலக்க ரத்து செய் என்பதைத் தட்டவும்.';

  @override
  String get editCheckInObservationsLabel => 'அவதானிப்புகள்';

  @override
  String get editCheckInIntensityLabel => 'தீவிரம்';

  @override
  String get editCheckInTimeLabel => 'சாப்பிட்ட பிறகு நேரம்';

  @override
  String get editCheckInSaveError =>
      'இந்தப் பதிவைச் சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get trialHistoryDetailDeletedFood =>
      'உணவுப் பெட்டகத்திலிருந்து நீக்கப்பட்டது — வரலாறு காக்கப்பட்டது';

  @override
  String get trialHistoryDetailLoadError =>
      'இந்த முயற்சியின் வரலாற்றை ஏற்ற முடியவில்லை.';

  @override
  String get trialHistoryDetailUnavailable => 'இந்த முயற்சி இனி இல்லை.';

  @override
  String get trialHistoryDetailEmpty => 'பதிவுகள் எதுவும் இல்லை';

  @override
  String get historyEmptyTitle => 'முடிந்த முயற்சிகள் இன்னும் இல்லை';

  @override
  String get historyEmptyBody =>
      'முடிந்த முயற்சிகள் அவற்றின் முடிவுகளுடன் இங்கு தோன்றும்.';

  @override
  String get historyFoodDeletedKept =>
      'உணவு நீக்கப்பட்டது — வரலாறு காக்கப்பட்டது';

  @override
  String get historyDeleteTrialConfirmTitle => 'இந்த முயற்சியை நீக்கவா?';

  @override
  String historyDeleteTrialConfirmMessage(String foodName) {
    return 'இந்த $foodName முயற்சியும் அதன் பதிவுகளும் நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது.';
  }

  @override
  String get historyDeleteTrialError =>
      'இந்த முயற்சியை நீக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String historyBulkDeleteConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count முயற்சிகளை நீக்கவா?',
      one: '1 முயற்சியை நீக்கவா?',
    );
    return '$_temp0';
  }

  @override
  String historyBulkDeleteConfirmMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'தேர்ந்தெடுக்கப்பட்ட முயற்சிகளும் பதிவுகளும் நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது.',
      one: 'தேர்ந்தெடுக்கப்பட்ட முயற்சியும் பதிவுகளும் நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது.',
    );
    return '$_temp0';
  }

  @override
  String get historyBulkDeleteError =>
      'தேர்ந்தெடுக்கப்பட்ட முயற்சிகளை நீக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String historyTodayAt(String time) {
    return 'இன்று $time';
  }

  @override
  String historyYesterdayAt(String time) {
    return 'நேற்று $time';
  }

  @override
  String historyDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days நாட்களுக்கு முன்',
      one: '1 நாளுக்கு முன்',
    );
    return '$_temp0';
  }

  @override
  String historyCheckInCountTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பதிவுகள்',
      one: '1 பதிவு',
      zero: '0 பதிவுகள்',
    );
    return '$_temp0';
  }

  @override
  String get statisticsTitle => 'புள்ளிவிவரம்';

  @override
  String get statisticsEmptyTitle => 'புள்ளிவிவரம் இன்னும் இல்லை';

  @override
  String get statisticsEmptyBody =>
      'முடிவுகளை இங்கு பார்க்க ஒரு முயற்சியை முடிக்கவும்.';

  @override
  String get statisticsTimeRangeSemantics => 'கால அளவு வடிகட்டி';

  @override
  String get statisticsNoTrialsInRangeTitle =>
      'இந்தக் காலத்தில் முயற்சிகள் இல்லை';

  @override
  String get statisticsNoTrialsInRangeBody =>
      'தேர்ந்தெடுத்த கால அளவில் எதுவும் முடியவில்லை. நீண்ட காலத்தை முயற்சிக்கவும்.';

  @override
  String get statisticsShowAllTime => 'எல்லா காலத்தையும் காட்டு';

  @override
  String get statisticsShowingAllTime => 'எல்லா காலமும் காட்டப்படுகிறது';

  @override
  String get statisticsKpiTotalTrials => 'மொத்த முயற்சிகள்';

  @override
  String get statisticsKpiSuccessRate => 'வெற்றி விகிதம்';

  @override
  String get statisticsKpiCheckInsLogged => 'செய்யப்பட்ட பதிவுகள்';

  @override
  String get statisticsKpiAvgCheckIns => 'சராசரி பதிவு / முயற்சி';

  @override
  String get statisticsOutcomeDistributionTitle => 'முடிவுப் பகிர்வு';

  @override
  String statisticsOutcomeDistributionSemantics(int total, String summary) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total முயற்சிகளின் முடிவுப் பகிர்வு. $summary.',
      one: '1 முயற்சியின் முடிவுப் பகிர்வு. $summary.',
    );
    return '$_temp0';
  }

  @override
  String get statisticsIntensityTitle => 'முடிவு வாரியான தீவிரம்';

  @override
  String get statisticsIntensitySubtitle => '1–5 மதிப்பீடுகளின் சராசரி';

  @override
  String statisticsRatedCheckInsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மதிப்பிட்ட பதிவுகள்',
      one: '1 மதிப்பிட்ட பதிவு',
    );
    return '$_temp0';
  }

  @override
  String get statisticsNoRatingsLogged => 'இன்னும் மதிப்பீடுகள் இல்லை';

  @override
  String statisticsIntensityRowSemantics(
    String label,
    String average,
    String sampleNote,
  ) {
    return '$label, சராசரி தீவிரம் 5 இல் $average, $sampleNote';
  }

  @override
  String get statisticsTopObservationsTitle => 'அதிகம் பதிவான அவதானிப்புகள்';

  @override
  String get statisticsTopObservationsSubtitle =>
      'மதிப்பாய்வு தேவை முயற்சிகளிலிருந்து';

  @override
  String get statisticsTopObservationsEmpty =>
      'மதிப்பாய்வு தேவை முயற்சிகளின் அவதானிப்புகள் இங்கு தோன்றும்.';

  @override
  String statisticsObservationLoggedSemantics(String tag, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count முறை',
      one: '1 முறை',
    );
    return '$tag, $_temp0 பதிவு செய்யப்பட்டது';
  }

  @override
  String get statisticsReactionTimingTitle => 'எதிர்வினை நேரம்';

  @override
  String get statisticsReactionTimingSubtitle =>
      'சாப்பிட்ட பிறகு நேரம், மதிப்பாய்வு தேவை முயற்சிகள்';

  @override
  String get statisticsReactionTimingEmpty =>
      'நேர விவரத்தைப் பார்க்க சாப்பிட்ட பிறகு எதிர்வினை எப்போது தோன்றியது என்பதைப் பதிவு செய்யவும்.';

  @override
  String statisticsReactionTimingSemantics(String summary) {
    return 'மதிப்பிடப்பட்ட எதிர்வினைகளின் நேரம். $summary.';
  }

  @override
  String statisticsReactionTimingEntrySemantics(String label, int percent) {
    return '$label: $percent சதவீதம்';
  }

  @override
  String get statisticsCategoryPerfTitle => 'வகை வாரியான முடிவு';

  @override
  String get statisticsCategoryPerfEmpty =>
      'ஒப்பிட சில வகைகளில் முயற்சிகளை முடிக்கவும்.';

  @override
  String statisticsCategoryPerfSemantics(
    String categoryName,
    int percent,
    int successful,
    int total,
  ) {
    return '$categoryName, $percent சதவீதம் வெற்றி, $total இல் $successful முயற்சிகள் வெற்றிகரமானவை';
  }

  @override
  String get onboardingTagline =>
      'ஒவ்வொரு நிலையாக நம்பிக்கையுடன் உணவுகளை மீண்டும் அறிமுகப்படுத்துங்கள்.';

  @override
  String get onboardingReconsentTitle =>
      'எங்கள் விதிமுறைகளைப் புதுப்பித்துள்ளோம்';

  @override
  String get onboardingReconsentTagline =>
      'தொடர சேவை விதிமுறைகள் மற்றும் தனியுரிமைக் கொள்கையைப் பார்த்து மீண்டும் உறுதிப்படுத்தவும்.';

  @override
  String get onboardingTrustPrivate => 'இயல்பாகவே தனிப்பட்டது';

  @override
  String get onboardingTrustNotMedical => 'மருத்துவ ஆலோசனை அல்ல';

  @override
  String get onboardingAgreementHint => 'தொடர விதிமுறைகளுக்கு சம்மதிக்கவும்.';

  @override
  String get onboardingAgeGateLabel => 'பிறந்த மாதம் & ஆண்டு';

  @override
  String onboardingAgeGateValue(String label, String month, int year) {
    return '$label: $month $year';
  }

  @override
  String get onboardingAgeGateHint =>
      'சேமிக்கப்படாது — வயதுச் சரிபார்ப்புக்கு மட்டுமே.';

  @override
  String get onboardingAgeGateUnderageBody =>
      'Reintro Log 16 வயது மற்றும் அதற்கு மேற்பட்டவர்களுக்கானது. குறைந்தபட்ச வயதை அடைந்ததும் மீண்டும் வாருங்கள்.';

  @override
  String get onboardingBirthMonthSemantics => 'பிறந்த மாதம்';

  @override
  String get onboardingBirthYearSemantics => 'பிறந்த ஆண்டு';

  @override
  String get onboardingAgreeCheckboxSemantics =>
      'சேவை விதிமுறைகள் மற்றும் தனியுரிமைக் கொள்கைக்கு சம்மதி';

  @override
  String get onboardingGetStartedCta => 'தொடங்கு';

  @override
  String get onboardingGettingStartedSemantics => 'தொடங்கப்படுகிறது';

  @override
  String get onboardingConsentSaveError =>
      'உங்கள் சம்மதத்தைச் சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String consentAgreementTemplate(String terms, String privacy) {
    return '$terms மற்றும் $privacy ஆகியவற்றைப் படித்துச் சம்மதிக்கிறேன்.';
  }

  @override
  String get tourTitle => 'Reintro Log எவ்வாறு செயல்படுகிறது';

  @override
  String get tourSampleBadge => 'மாதிரி';

  @override
  String get tourSampleFoodName => 'ஓட்ஸ்';

  @override
  String get tourNextCheckInIn => 'அடுத்த பதிவு இன்னும்';

  @override
  String get tourPreviewSemantics =>
      'நடைபெறும் முயற்சியின் மாதிரி: உணவுப் பெயர், நான்கில் அதன் நிலை, அடுத்த பதிவுக்கான நேர எண்ணிக்கை';

  @override
  String get tourFeatureGuidedTrialsTitle => 'வழிகாட்டப்பட்ட முயற்சிகள்';

  @override
  String get tourFeatureGuidedTrialsBody =>
      'ஒவ்வொரு நிலையாக ஒரு நேரத்தில் ஒரு உணவை மீண்டும் அறிமுகப்படுத்தி, அடுத்த பதிவுக்கான டைமர்களைப் பெறுங்கள்.';

  @override
  String get tourFeatureCheckInsTitle => 'நலன் பதிவுகள்';

  @override
  String get tourFeatureCheckInsBody =>
      'நீங்கள் எப்படி உணர்கிறீர்கள் என்பதை நொடிகளில் பதிவு செய்யுங்கள்: மனநிலை, அவதானிப்புகள், தீவிரம் மற்றும் நேரம் அனைத்தும் விருப்பமானவை.';

  @override
  String get tourFeaturePatternsTitle => 'முறைகளைக் கண்டறியுங்கள்';

  @override
  String get tourFeaturePatternsBody =>
      'புள்ளிவிவரங்கள் முடிந்த முயற்சிகளை முடிவுகளாகவும் சராசரி தீவிரமாகவும் காட்டும்.';

  @override
  String get tourReplayConsentNote =>
      'நீங்கள் சேவை விதிமுறைகள் மற்றும் தனியுரிமைக் கொள்கைக்கு சம்மதித்துள்ளீர்கள்.';

  @override
  String tourReplayConsentNoteDated(String date) {
    return '$date அன்று நீங்கள் சேவை விதிமுறைகள் மற்றும் தனியுரிமைக் கொள்கைக்கு சம்மதித்துள்ளீர்கள்.';
  }

  @override
  String get starterKitTitle => 'உங்கள் உணவுப் பெட்டகத்தைத் தொடங்குங்கள்';

  @override
  String get starterKitBody =>
      'சில உணவுகளைத் தட்டி உணவுப் பெட்டகத்தில் சேர்க்கவும். பிறகு மாற்றிக் கொள்ளலாம்.';

  @override
  String get starterKitSectionLabel => 'பொதுவான முதல் உணவுகள்';

  @override
  String get starterKitSectionHint => 'சேர்க்க தட்டவும்';

  @override
  String get starterKitAddOwnCta => 'நீங்களாகச் சேர்க்கவும்';

  @override
  String starterKitContinueCta(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count சேர்த்துத் தொடரவும்',
      zero: 'தொடரவும்',
    );
    return '$_temp0';
  }

  @override
  String starterKitCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'உணவுப் பெட்டகத்தில் $count உணவுகள் சேர்க்கப்பட்டன',
      one: 'உணவுப் பெட்டகத்தில் 1 உணவு சேர்க்கப்பட்டது',
    );
    return '$_temp0';
  }

  @override
  String starterKitProgressLabel(int added, int total) {
    return '$total இல் $added சேர்க்கப்பட்டன';
  }

  @override
  String starterKitAddedSnack(String foodName) {
    return '$foodName உங்கள் உணவுப் பெட்டகத்தில் சேர்க்கப்பட்டது.';
  }

  @override
  String get starterKitUndo => 'செயல்தவிர்';

  @override
  String starterKitUndoError(String foodName) {
    return '\"$foodName\" சேர்த்ததை நீக்க முடியவில்லை.';
  }

  @override
  String starterKitAddError(String foodName) {
    return '\"$foodName\"-ஐச் சேர்க்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';
  }

  @override
  String get starterKitFinishError =>
      'அமைப்பை முடிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get starterKitFinishingSemantics => 'அமைப்பு முடிக்கப்படுகிறது';

  @override
  String get starterCatDairy => 'பால் பொருட்கள்';

  @override
  String get starterCatGluten => 'குளூட்டன்';

  @override
  String get starterCatEggs => 'முட்டை';

  @override
  String get starterCatNuts => 'பருப்புகள்';

  @override
  String get starterCatSoy => 'சோயா';

  @override
  String get starterCatNightshades => 'தக்காளி வகை';

  @override
  String get starterCatLegumes => 'பயறு வகைகள்';

  @override
  String get starterFoodMilk => 'பால்';

  @override
  String get starterFoodCheese => 'பாலாடைக்கட்டி';

  @override
  String get starterFoodPasta => 'பாஸ்தா';

  @override
  String get starterFoodEggs => 'முட்டை';

  @override
  String get starterFoodPeanuts => 'நிலக்கடலை';

  @override
  String get starterFoodAlmonds => 'பாதாம்';

  @override
  String get starterFoodTofu => 'டோஃபு';

  @override
  String get starterFoodTomatoes => 'தக்காளி';

  @override
  String get starterFoodChickpeas => 'கொண்டைக்கடலை';

  @override
  String get firstTrialTitle => 'உங்கள் முதல் முயற்சியைத் தொடங்குங்கள்';

  @override
  String get firstTrialBody =>
      'முதல் வழிகாட்டப்பட்ட அறிமுகத்தைத் தொடங்க கீழே ஒரு உணவைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get firstTrialSkipCta => 'பிறகு தொடங்குகிறேன்';

  @override
  String get firstTrialEmptyFallback =>
      'தேர்ந்தெடுக்க உணவுகள் இன்னும் இல்லை — முகப்புத் திரையிலிருந்து எப்போது வேண்டுமானாலும் முயற்சியைத் தொடங்கலாம்.';

  @override
  String get aboutVersionUnavailable => 'பதிப்பு கிடைக்கவில்லை';

  @override
  String aboutVersionLabel(String version) {
    return 'பதிப்பு $version';
  }

  @override
  String get aboutWhatItDoesTitle => 'இது என்ன செய்கிறது';

  @override
  String get aboutWhatItDoesBody =>
      'தவிர்ப்பு உணவுக்குப் பிறகு உணவுகளை மீண்டும் அறிமுகப்படுத்த Reintro Log உதவுகிறது: நிலை வாரியான அளவுகளைப் பின்பற்றி, பதிவுகள் செய்து, உங்களுக்குப் பொருந்துவதை அறியலாம்.';

  @override
  String get aboutMissionTitle => 'எங்கள் நோக்கம்';

  @override
  String get aboutMissionBody =>
      'உணவு மீண்டும் அறிமுகக் கண்காணிப்பை எளிதாகவும் மன அழுத்தமின்றியும் மாற்றுவதே Reintro Log இன் நோக்கம். உங்கள் வரலாறும் பதிவுகளும் சாதனத்திலேயே தனிப்பட்டதாக இருக்கும்.';

  @override
  String get aboutNotCertifiedTitle =>
      'சான்றளிக்கப்பட்ட மருத்துவச் சாதனம் அல்ல';

  @override
  String get aboutUncertifiedNotice =>
      'இந்தச் செயலி FDA, எந்த சுகாதார அமைச்சகம் அல்லது பிற ஒழுங்குமுறை அமைப்பாலும் சான்றளிக்கப்படவோ அங்கீகரிக்கப்படவோ இல்லை. இது ஒரு தனிப்பட்ட பதிவேடு கருவி. முழு விவரங்களுக்கு சேவை விதிமுறைகளைப் பார்க்கவும்.';

  @override
  String get aboutWellnessDisclaimer =>
      'Reintro Log என்பது உங்கள் உணவு அனுபவங்களை ஒழுங்கமைத்துப் பதிவு செய்ய உதவும் தனிப்பட்ட உணவுப் பதிவேடு. இது மதிப்பீட்டுக் கருவியோ தொழில்முறை வழிகாட்டலோ அல்ல. பெரிய உணவு அல்லது வாழ்க்கை முறை மாற்றங்களைச் செய்யும் முன் தகுதியான நிபுணரைக் கலந்தாலோசிக்கவும்.';

  @override
  String get aboutLegalSectionLabel => 'சட்டத் தகவல்';

  @override
  String get aboutTermsNavTitle => 'சேவை விதிமுறைகள்';

  @override
  String get aboutPrivacyNavTitle => 'தனியுரிமைக் கொள்கை';

  @override
  String get aboutSendFeedback => 'கருத்து அனுப்பு';

  @override
  String get aboutFeedbackFallbackBody => 'எப்போதும் தொடர்பு கொள்ள:';

  @override
  String get aboutCopyEmailTooltip => 'மின்னஞ்சலை நகலெடு';

  @override
  String get aboutEmailCopiedTooltip => 'மின்னஞ்சல் நகலெடுக்கப்பட்டது';

  @override
  String get devModeWarningTitle => 'டெவலப்பர் பயன்முறையை இயக்கவா?';

  @override
  String get devModeWarningBody =>
      'டெவலப்பர் பயன்முறை நிலை டைமர்களைச் சில வினாடிகளாகக் குறைக்கும்; இதனால் எதிர்வினை தெரியத் தேவையான காத்திருப்பு நேரம் நீக்கப்படும். சோதனைக்கு மட்டுமே பயன்படுத்தவும்; உண்மையான முயற்சியின் போது பயன்படுத்த வேண்டாம்.';

  @override
  String get devModeWarningConfirm => 'எனினும் இயக்கு';

  @override
  String get devModeEnabled => 'டெவலப்பர் பயன்முறை இயக்கப்பட்டது.';

  @override
  String get devModeDisabled => 'டெவலப்பர் பயன்முறை முடக்கப்பட்டது.';

  @override
  String get devModeUpdateError =>
      'டெவலப்பர் பயன்முறையைப் புதுப்பிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String devModeTapHint(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: 'டெவலப்பர் பயன்முறையை மாற்ற இன்னும் $remaining தட்டுகள்.',
      one: 'டெவலப்பர் பயன்முறையை மாற்ற இன்னும் 1 தட்டு.',
    );
    return '$_temp0';
  }

  @override
  String legalLastUpdated(String date) {
    return 'கடைசியாகப் புதுப்பிக்கப்பட்டது: $date';
  }

  @override
  String get legalCopyTextTooltip => 'உரையை நகலெடு';

  @override
  String get legalEmailSupportTooltip => 'ஆதரவுக்கு மின்னஞ்சல்';

  @override
  String get notifPrimerTitle => 'நிலை முடிந்ததும் நினைவூட்டல் பெறுங்கள்';

  @override
  String get notifPrimerBody =>
      'நிலை அறிவிப்புகளையும் தினசரிப் பதிவு நினைவூட்டல்களையும் பெறுங்கள். அமைப்புகளில் எப்போது வேண்டுமானாலும் மாற்றலாம்.';

  @override
  String get notifPrimerEnableCta => 'அறிவிப்புகளை இயக்கு';

  @override
  String get notifPrimerNotNowCta => 'இப்போது வேண்டாம்';

  @override
  String get notifPrimerDiscardHint =>
      'தொடர இயக்கு அல்லது இப்போது வேண்டாம் என்பதைத் தட்டவும்.';

  @override
  String get notifChannelStageName => 'நிலை டைமர் முடிந்தது';

  @override
  String get notifChannelStageDesc =>
      'உணவு முயற்சி நிலை டைமர் முடிந்ததும் அறிவிக்கும்';

  @override
  String get notifChannelDailyName => 'தினசரிப் பதிவு நினைவூட்டல்';

  @override
  String get notifChannelDailyDesc =>
      '5 நாள் கண்காணிப்பின் போது உங்கள் உணர்வுகளைப் பதிவு செய்ய நட்பான தினசரி நினைவூட்டல்';

  @override
  String get notifStageCompleteTitle => 'நிலை முடிந்தது';

  @override
  String get notifStageCompleteBodyFallback =>
      'உங்கள் நிலை டைமர் முடிந்தது — சுருக்கமான பதிவு செய்ய நேரம்!';

  @override
  String notifStageCompleteBody(String stagePrompt) {
    return '$stagePrompt முடிந்தது — சுருக்கமான பதிவு செய்ய நேரம்!';
  }

  @override
  String get notifDailyReminderTitle => 'உங்கள் பதிவுக்கான நேரம்';

  @override
  String get notifDailyReminderBody =>
      'இன்று நீங்கள் எப்படி உணர்கிறீர்கள் என்பதைப் பதிவு செய்ய ஒரு நிமிடம் ஒதுக்குங்கள்.';

  @override
  String get exportShareSubject => 'Reintro Log ஏற்றுமதி';

  @override
  String get csvColFood => 'உணவு';

  @override
  String get csvColCategory => 'வகை';

  @override
  String get csvColTrialOutcome => 'முயற்சி முடிவு';

  @override
  String get csvColTrialStarted => 'முயற்சி தொடக்கம்';

  @override
  String get csvColTrialEnded => 'முயற்சி முடிவு நேரம்';

  @override
  String get csvColCheckInDate => 'பதிவு தேதி';

  @override
  String get csvColStage => 'நிலை';

  @override
  String get csvColMood => 'மனநிலை';

  @override
  String get csvColObservationTags => 'அவதானிப்பு குறிச்சொற்கள்';

  @override
  String get csvColNotes => 'குறிப்புகள்';

  @override
  String get csvColIntensity => 'தீவிரம் (1-5)';

  @override
  String get csvColTimeAfterEating => 'சாப்பிட்ட பிறகு நேரம்';

  @override
  String get importErrTooLarge =>
      'இந்தக் கோப்பு Reintro Log காப்புப்பிரதியாக இருக்க முடியாத அளவுக்குப் பெரியது.';

  @override
  String get importErrUnreadable =>
      'இந்தக் கோப்பை Reintro Log காப்புப்பிரதியாகப் படிக்க முடியவில்லை.';

  @override
  String get importErrReadFile => 'தேர்ந்தெடுத்த கோப்பைப் படிக்க முடியவில்லை.';

  @override
  String get importErrNotExport => 'இந்தக் கோப்பு Reintro Log ஏற்றுமதி அல்ல.';

  @override
  String get importErrNewerVersion =>
      'இந்தக் காப்புப்பிரதி செயலியின் புதிய பதிப்பில் உருவாக்கப்பட்டது. செயலியைப் புதுப்பித்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get importErrBadData =>
      'இந்தக் காப்புப்பிரதியில் செயலியால் புரிந்துகொள்ள முடியாத தரவு உள்ளது.';

  @override
  String importErrMissingCategory(String detail) {
    return 'இந்தக் காப்புப்பிரதியில் உள்ள \"$detail\" உணவு கோப்பில் இல்லாத ஒரு வகையைக் குறிப்பிடுகிறது.';
  }

  @override
  String get importErrInvalidFormat =>
      'இந்தக் காப்புக் கோப்பின் வடிவம் செல்லுபடியாகாதது.';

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
    return '$mood — $when';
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
      'Reintro Log - கருத்து / சிக்கல் அறிக்கை';

  @override
  String get aboutFeedbackVersionUnknown => 'தெரியவில்லை';

  @override
  String aboutFeedbackEmailBody(String version, String os) {
    return 'செயலி பதிப்பு: $version\nசாதன OS: $os\n\nஉங்கள் சிக்கலை இங்கே விவரிக்கவும் (தனிப்பட்டதாக வைத்திருக்க விரும்பும் உடல்நல விவரங்களைத் தவிர்க்கவும்):\n';
  }

  @override
  String get legalEnglishOnlyNotice =>
      'இந்த சட்ட ஆவணம் தற்போது ஆங்கிலத்தில் மட்டுமே வழங்கப்படுகிறது.';

  @override
  String get commonListSeparator => ', ';

  @override
  String statisticsCategoryPerfRatio(String successful, String total) {
    return '($successful/$total)';
  }

  @override
  String notesCharacterCounterSemantics(String current, String max) {
    return '$max எழுத்துகளில் $current';
  }

  @override
  String get aboutLicensesNavTitle => 'திறந்த மூல உரிமங்கள்';

  @override
  String get licensesLoadError => 'திறந்த மூல உரிமங்களை ஏற்ற முடியவில்லை.';

  @override
  String get licensesOtherGroup => 'மற்றவை';
}
