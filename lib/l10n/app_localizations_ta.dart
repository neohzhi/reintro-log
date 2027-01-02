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
  String get commonContinue => 'தொடரவும்';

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
  String get stagePromptHalfTeaspoon => 'குறிப்பு அளவு: ½ தேக்கரண்டி';

  @override
  String get stagePromptOneTeaspoon => 'குறிப்பு அளவு: 1 தேக்கரண்டி';

  @override
  String get stagePromptOneAndHalfTeaspoon => 'குறிப்பு அளவு: 1½ தேக்கரண்டி';

  @override
  String get stagePromptFiveDayObservation => 'குறிப்பு அளவு: வழக்கமான அளவு';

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
  String get intensityLevel1 => 'சிறியது';

  @override
  String get intensityLevel2 => 'லேசானது';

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
      'இந்த உணவில் நடப்பு முயற்சி உள்ளது. முதலில் அதை முடிக்கவும் அல்லது விலக்கவும்.';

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
          '$count உணவுகளில் நடப்பு முயற்சிகள் உள்ளன. முதலில் அவற்றை முடிக்கவும் அல்லது விலக்கவும்.',
      one: '1 உணவில் நடப்பு முயற்சி உள்ளது. முதலில் அதை முடிக்கவும் அல்லது விலக்கவும்.',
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
      'இந்த வகையில் இன்னும் உணவுகள் உள்ளன. முதலில் அவற்றை மாற்றவும் அல்லது நீக்கவும்.';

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
          '$count வகைகளில் இன்னும் உணவுகள் உள்ளன. முதலில் அவற்றை மாற்றவும் அல்லது நீக்கவும்.',
      one: '1 வகையில் இன்னும் உணவுகள் உள்ளன. முதலில் அவற்றை மாற்றவும் அல்லது நீக்கவும்.',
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
  String get checkInEmergencyGuidance =>
      'மூச்சு விடுவதில் சிரமம், முகம் அல்லது தொண்டை வீக்கம், அல்லது மயக்கம் ஏற்படும் உணர்வு இருந்தால் உடனடியாக அவசர உதவியை நாடுங்கள்.';

  @override
  String get checkInSaveAndEndTrialCta => 'சேமித்து முயற்சியை முடி';

  @override
  String get checkInEndTrialConfirmTitle => 'இந்த முயற்சியை முடிக்கவா?';

  @override
  String get checkInEndTrialConfirmMessage =>
      'இது உங்கள் பதிவைச் சேமித்து, நடப்பு முயற்சியை முடித்து, இந்த உணவை மதிப்பாய்வு தேவை எனக் குறிக்கும்.';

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
    return '$foodName: பதிவு வரலாறு';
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
      'உணவுப் பெட்டகத்திலிருந்து நீக்கப்பட்டது, வரலாறு காக்கப்பட்டது';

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
      'உணவு நீக்கப்பட்டது, வரலாறு காக்கப்பட்டது';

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
      'சேமிக்கப்படாது. வயதுச் சரிபார்ப்புக்கு மட்டுமே.';

  @override
  String get onboardingAgeGateUnderageBody =>
      'Reintro Log 16 வயது மற்றும் அதற்கு மேற்பட்டவர்களுக்கானது. குறைந்தபட்ச வயதை அடைந்ததும் மீண்டும் வாருங்கள்.';

  @override
  String get onboardingBirthMonthSemantics => 'பிறந்த மாதம்';

  @override
  String get onboardingBirthYearSemantics => 'பிறந்த ஆண்டு';

  @override
  String onboardingBirthYearRangeError(int minYear, int maxYear) {
    return '$minYear முதல் $maxYear வரை உள்ள ஆண்டை உள்ளிடவும்.';
  }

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
  String get tourFeaturePatternsTitle => 'முயற்சி முடிவுகளைப் பார்க்கவும்';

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
      'தேர்ந்தெடுக்க உணவுகள் இன்னும் இல்லை. முகப்புத் திரையிலிருந்து எப்போது வேண்டுமானாலும் முயற்சியைத் தொடங்கலாம்.';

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
  String get aboutMissionTitle => 'உங்கள் தரவு உள்ளூரிலேயே இருக்கும் விதம்';

  @override
  String get aboutMissionBody =>
      'கணக்கு அல்லது கிளவுட் ஒத்திசைவு இல்லாமல், Reintro Log உங்கள் உணவுப் பட்டியல், நிலை டைமர்கள் மற்றும் பதிவுகளை உங்கள் சாதனத்திலேயே சேமிக்கிறது.';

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
      'உங்கள் நிலை டைமர் முடிந்தது. சுருக்கமான பதிவு செய்ய நேரம்.';

  @override
  String notifStageCompleteBody(String stagePrompt) {
    return 'நிலை டைமர் முடிந்தது ($stagePrompt). சுருக்கமான பதிவு செய்ய நேரம்.';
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
      'Reintro Log - கருத்து / சிக்கல் அறிக்கை';

  @override
  String get aboutFeedbackVersionUnknown => 'தெரியவில்லை';

  @override
  String aboutFeedbackEmailBody(String version, String os) {
    return 'செயலி பதிப்பு: $version\nசாதன OS: $os\n\nஉங்கள் சிக்கலை இங்கே விவரிக்கவும் (தனிப்பட்டதாக வைத்திருக்க விரும்பும் உடல்நல விவரங்களைத் தவிர்க்கவும்):\n';
  }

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

  @override
  String get termsS1Heading => '1. விதிமுறைகளை ஏற்றுக்கொள்ளுதல்';

  @override
  String termsS1Body(String appName, String publisher) {
    return '$appName (\"செயலி\") செயலியைப் பதிவிறக்குவதன் அல்லது பயன்படுத்துவதன் மூலம், இந்தச் சேவை விதிமுறைகளை நீங்கள் ஏற்றுக்கொள்கிறீர்கள். நீங்கள் ஏற்காவிட்டால், தயவுசெய்து செயலியைப் பயன்படுத்த வேண்டாம். இந்தச் செயலி $publisher (\"நாங்கள்\", \"எங்கள்\", \"எங்களுக்கு\") என்பவரால் வெளியிடப்படுகிறது.\n\nசெயலியைப் பயன்படுத்த உங்களுக்குக் குறைந்தது 16 வயது இருக்க வேண்டும். அமைப்பின் போது, செயலி உங்கள் பிறந்த மாதம் மற்றும் ஆண்டைக் கேட்கும்; நீங்கள் 16 வயதுக்குட்பட்டவராக இருந்தால் தொடர அனுமதிக்காது. உங்கள் பிறந்த நாளைச் செயலி ஒருபோதும் கேட்பதில்லை என்பதால், இந்தச் சரிபார்ப்பு எச்சரிக்கையாகச் செயல்படுகிறது: உங்கள் 16-வது பிறந்தநாள் மாதம் முழுமையாக முடிந்த பிறகே நீங்கள் தேர்ச்சி பெறுவீர்கள். இது சுய அறிவிப்புச் சரிபார்ப்பாகும், தொடர்வதன் மூலம் உங்களுக்குக் குறைந்தது 16 வயது என்பதை உறுதிப்படுத்துகிறீர்கள். நீங்கள் உள்ளிடுவதைச் செயலி சேமிக்காது; சரிபார்ப்பில் தேர்ச்சி பெற்றதை மட்டுமே சேமிக்கும்.';
  }

  @override
  String get termsS2Heading => '2. மருத்துவச் சாதனம் அல்ல (தகவலுக்காக மட்டுமே)';

  @override
  String termsS2Body(String appName) {
    return '$appName முற்றிலும் தனிப்பட்ட பதிவேடு பராமரிப்புக்காக மட்டுமே. உணவு மறுஅறிமுகக் கட்டத்தில் உணவுகளைக் கண்காணிக்கவும் உங்கள் உணர்வுகளைப் பதிவு செய்யவும் இது உதவுகிறது.\n\nஇந்தச் செயலி மருத்துவ ஆலோசனை, நோயறிதல் அல்லது சிகிச்சை எதுவும் வழங்காது. இது எந்தவொரு மருத்துவ நிலையையும் குணப்படுத்தவோ, சிகிச்சையளிக்கவோ அல்லது கண்காணிக்கவோ இல்லை. $appName ஆனது FDA, எந்தவொரு சுகாதார அமைச்சகம் அல்லது பிற ஒழுங்குமுறை அமைப்பால் மதிப்பாய்வு செய்யப்படவோ அங்கீகரிக்கப்படவோ இல்லை. இது ஒரு மருத்துவச் சாதனம் அல்ல.\n\nஉங்கள் உணவை மாற்றுவதற்கு முன், குறிப்பாக உங்களுக்குத் தெரிந்த ஒவ்வாமை அல்லது சகிப்பின்மை இருந்தால், எப்போதும் தகுதிவாய்ந்த சுகாதார நிபுணருடன் கலந்தாலோசிக்கவும். மருத்துவ அவசரநிலை அல்லது ஒவ்வாமை எதிர்வினை ஏற்பட்டால், செயலியைப் பயன்படுத்துவதை நிறுத்தி உடனடியாக மருத்துவ உதவியை நாடுங்கள். அவசர சுகாதாரச் சூழ்நிலைகளுக்கு இந்தச் செயலியை நம்பியிருக்க வேண்டாம்.';
  }

  @override
  String get termsS3Heading => '3. துல்லியத்திற்கான உத்தரவாதம் இல்லை';

  @override
  String get termsS3Body =>
      'இந்தச் செயலி எந்தவொரு மருத்துவ அல்லது உணவுமுறைக் குழுவாலும் மதிப்பிடப்படவில்லை. செயலி அல்லது அதன் கல்வி உள்ளடக்கம் முற்றிலும் துல்லியமானது, முழுமையானது அல்லது உங்கள் குறிப்பிட்ட சூழ்நிலைக்கு ஏற்றது என்பதற்கு எந்த உத்தரவாதமும் இல்லை. உங்கள் சொந்தத் தீர்ப்பையும் உங்கள் சுகாதார நிபுணரின் ஆலோசனையையும் பயன்படுத்தவும்.';

  @override
  String get termsS4Heading => '4. உங்கள் பொறுப்புகள்';

  @override
  String get termsS4Body =>
      'நீங்கள் பொறுப்பேற்பவை: (a) செயலியில் நீங்கள் உள்ளிடும் தகவல்களின் துல்லியம்; (b) உங்கள் சொந்த உணவு மற்றும் வாழ்க்கை முறை முடிவுகள்; மற்றும் (c) உங்கள் தரவு உங்கள் சாதனத்தில் உள்ளூரில் சேமிக்கப்படுவதால், உங்கள் தொலைபேசியையும் நீங்கள் ஏற்றுமதி செய்யும் அல்லது பகிரும் எந்தக் கோப்புகளையும் பாதுகாப்பாக வைத்திருத்தல். இந்தச் செயலியைச் சான்றளிக்கப்பட்ட மருத்துவக் கருவியாக மற்றவர்களுக்குத் தவறாகச் சித்தரிக்க மாட்டீர்கள் என்றும் ஒப்புக்கொள்கிறீர்கள்.';

  @override
  String get termsS5Heading => '5. உத்தரவாதம் இல்லை';

  @override
  String get termsS5Body =>
      'சட்டம் அனுமதிக்கும் வரம்பிற்குள், இந்தச் செயலி வெளிப்படையான அல்லது மறைமுகமான எந்த உத்தரவாதங்களும் இன்றி \"உள்ளது உள்ளபடி\" மற்றும் \"கிடைக்கும்போது\" என்ற அடிப்படையில் வழங்கப்படுகிறது. செயலி பிழையின்றி, தடையின்றி அல்லது முற்றிலும் பாதுகாப்பாக இருக்கும் என்றோ, குறைபாடுகள் சரிசெய்யப்படும் என்றோ நாங்கள் உறுதியளிக்கவில்லை. கட்டாய நுகர்வோர் பாதுகாப்புச் சட்டத்தின் கீழ் உங்களுக்கு உள்ள எந்த உரிமைகளையும் இந்த விதிமுறைகளில் உள்ள எதுவும் நீக்காது.';

  @override
  String get termsS6Heading => '6. பொறுப்பு வரம்பு';

  @override
  String get termsS6Body =>
      'சட்டம் அனுமதிக்கும் அதிகபட்ச வரம்பிற்குள், மறைமுக, தற்செயலான அல்லது விளைவான சேதங்களுக்கும், தரவு அல்லது இலாப இழப்புக்கும், செயலியைப் பயன்படுத்தி உங்கள் உணவு அல்லது உடல்நலம் குறித்து நீங்கள் எடுக்கும் முடிவுகளுக்கும் நாங்கள் பொறுப்பல்ல. எங்கள் மொத்தப் பொறுப்பு (A) கடந்த 12 மாதங்களில் செயலிக்காக நீங்கள் செலுத்திய தொகை, அல்லது (B) \$10 USD ஆகியவற்றில் எது அதிகமோ அதைவிட அதிகமாக இருக்காது.\n\nஅலட்சியத்தால் ஏற்படும் மரணம் அல்லது தனிப்பட்ட காயம், மோசடி அல்லது கட்டாய நுகர்வோர் பாதுகாப்புச் சட்டத்தின் கீழ் உங்களுக்கு உள்ள எந்த உரிமையும் உட்பட, சட்டத்தால் விலக்கவோ வரம்பிடவோ முடியாத பொறுப்பை இந்த விதிமுறைகளில் உள்ள எதுவும் விலக்கவோ வரம்பிடவோ இல்லை. சில பிராந்தியங்கள் சில விலக்குகளை அனுமதிப்பதில்லை என்பதால், உங்கள் உள்ளூர் சட்டம் அனுமதிக்கும் அளவிற்கே இந்த வரம்புகள் உங்களுக்குப் பொருந்தும்.';

  @override
  String get termsS7Heading => '7. உங்கள் சொந்த உணவு முடிவுகள்';

  @override
  String get termsS7Body =>
      'உணவுகளை மறுஅறிமுகம் செய்வது ஒவ்வாமை எதிர்வினை உட்பட சில அபாயங்களைக் கொண்டிருக்கலாம். இந்தச் செயலி ஒரு பதிவேடு பராமரிப்புக் கருவியாகும்: இதில் உள்ள நிலை அளவுகளும் டைமர்களும் பொதுவான பதிவு வார்ப்புருக்கள் மட்டுமே, தனிப்பயனாக்கப்பட்ட உணவு அல்லது மருத்துவ வழிகாட்டுதல்கள் அல்ல; உங்கள் உணவு குறித்த முடிவுகள் உங்களுடையதே. அவற்றைத் தகுதிவாய்ந்த சுகாதார நிபுணருடன் விவாதிக்கவும். சட்டத்தால் தள்ளுபடி செய்ய முடியாத எந்த உரிமையையும் இந்தப் பிரிவு வரம்பிடாது.';

  @override
  String get termsS8Heading => '8. செயலி மற்றும் விதிமுறைகளின் புதுப்பிப்புகள்';

  @override
  String get termsS8Body =>
      'செயலி எப்போது வேண்டுமானாலும் புதுப்பிக்கப்படலாம், மாற்றப்படலாம் அல்லது நிறுத்தப்படலாம். இந்த விதிமுறைகளும் மாறக்கூடும்; மேலே உள்ள தேதி சமீபத்திய புதுப்பிப்பைக் காட்டுகிறது. நாங்கள் முக்கிய மாற்றம் செய்தால், தொடர்ந்து பயன்படுத்துவதற்கு முன் புதிய விதிமுறைகளைப் படித்து ஏற்குமாறு செயலி உங்களிடம் கேட்கும்.';

  @override
  String get termsS9Heading => '9. பயன்பாட்டை நிறுத்துதல்';

  @override
  String get termsS9Body =>
      'நீங்கள் எப்போது வேண்டுமானாலும் செயலியைப் பயன்படுத்துவதை நிறுத்தலாம். செயலியை நீக்குவது உங்கள் தொலைபேசியில் அது சேமித்துள்ள தரவை நீக்கும். செயலியின் தரவு சாதன காப்புப்பிரதிகளில் சேர்க்கப்படுவதில்லை, எனவே அவற்றிலிருந்து மீட்டெடுக்க முடியாது (தனியுரிமைக் கொள்கையைப் பார்க்கவும்). செயலியை அல்லது தரவை நீக்கும்போது நீங்கள் ஏற்றுமதி செய்த, சேமித்த அல்லது பகிர்ந்த கோப்புகள் நீக்கப்படாது; அவற்றை நீங்களே நிர்வகிக்க வேண்டும். செயலி எப்போதாவது நிறுத்தப்பட்டாலும், உங்கள் சாதனத்தில் ஏற்கனவே சேமிக்கப்பட்டுள்ள தரவு பாதிக்கப்படாது.';

  @override
  String get termsS10Heading => '10. ஆளும் சட்டம்';

  @override
  String get termsS10Body =>
      'உங்கள் சொந்த நாட்டின் கட்டாய நுகர்வோர் பாதுகாப்புச் சட்டங்கள் இதனை மீறி உங்களுக்குக் கூடுதல் உரிமைகளை வழங்கும் இடங்களைத் தவிர, இந்த விதிமுறைகள் மலேசியாவின் சட்டங்களால் நிர்வகிக்கப்படுகின்றன.\n\nஇந்த விதிமுறைகள் மற்றும் தனியுரிமைக் கொள்கையின் மொழிபெயர்ப்புகள் வசதிக்காக வழங்கப்படுகின்றன. மொழிபெயர்ப்பு ஆங்கிலப் பதிப்பிலிருந்து வேறுபட்டால், நீங்கள் வசிக்கும் இடத்தின் சட்டம் வேறுவிதமாகக் கூறினால் தவிர, ஆங்கிலப் பதிப்பே பொருந்தும்.';

  @override
  String get termsS11Heading => '11. தொடர்புக்கு';

  @override
  String termsS11Body(String contactEmail) {
    return 'இந்த விதிமுறைகள் குறித்து ஏதேனும் கேள்விகள் இருந்தால், $contactEmail என்ற முகவரியில் எங்களைத் தொடர்பு கொள்ளவும்.';
  }

  @override
  String get privacyS1Heading => '1. சுருக்கமாக';

  @override
  String privacyS1Body(String appName, String contactEmail, String publisher) {
    return '$appName ஆனது $publisher (\"நாங்கள்\", \"எங்கள்\", \"எங்களுக்கு\") என்பவரால் வெளியிடப்படுகிறது; நீங்கள் $contactEmail இல் எங்களைத் தொடர்பு கொள்ளலாம்.\n\nஇந்தப் பதிப்பின்படி, $appName எந்தப் பின்தளச் சேவையகத்தையும் பயன்படுத்தாது, கணக்கையும் கோராது, செயலியே இணையத்தையும் பயன்படுத்தாது. நீங்கள் உள்ளிடும் அனைத்தும் உங்கள் சாதனத்தில் உள்ளூரில் சேமிக்கப்படுகின்றன. உங்கள் தரவு இன்று எங்கே உள்ளது மற்றும் அதை எவ்வாறு கட்டுப்படுத்துவது என்பதை இந்தக் கொள்கை விளக்குகிறது. எதிர்காலப் பதிப்பு இதை மாற்றினால் (எடுத்துக்காட்டாக, ஆன்லைன் அம்சத்தைச் சேர்ப்பதன் மூலம்), நாங்கள் முதலில் இந்தக் கொள்கையைப் புதுப்பித்து, தொடரும் முன் அதைப் படிக்குமாறு உங்களிடம் கேட்போம்.';
  }

  @override
  String get privacyS2Heading => '2. நீங்கள் உள்ளிடும் தரவு';

  @override
  String get privacyS2Body =>
      'நீங்கள் சேர்க்கும் உணவுகள், உங்கள் பதிவுகள், குறிப்புகள் மற்றும் அமைப்புகளை (இந்த ஆவணங்களை நீங்கள் ஏற்றுக்கொண்ட பதிவையும் நேரத்தையும் சேர்த்து) செயலி சேமிக்கிறது. உங்கள் உணர்வுகள் குறித்த பதிவுகளும் குறிப்புகளும் உடல்நலம் தொடர்பானவையாக இருக்கலாம் என்பதால் அவற்றை முக்கியமானவையாகக் கருதுங்கள். செயலி உங்கள் இருப்பிடம், பெயர் அல்லது தொடர்பு விவரங்களைக் கேட்பதில்லை, பயன்படுத்துவதுமில்லை; பிற மூலங்களிலிருந்து சுகாதாரப் பதிவுகளைப் பெறுவதுமில்லை. செயலியில் பகுப்பாய்வு, விளம்பரம் அல்லது கண்காணிப்புக் கருவிகள் எதுவும் இல்லை, மேலும் எதுவும் உங்கள் பதிவுகளை இணையம் வழியாக அனுப்பாது. நீங்களே மின்னஞ்சல் செய்யவோ பகிரவோ தேர்வு செய்தாலொழிய நாங்கள் உங்கள் பதிவுகளை ஒருபோதும் பெறுவதில்லை.';

  @override
  String get privacyS3Heading => '3. அனைத்தும் உள்ளூரிலேயே இருக்கும்';

  @override
  String get privacyS3Body =>
      'இந்தப் பதிப்பில், நீங்கள் தட்டச்சு செய்யும் அனைத்தும் உங்கள் சாதனத்தில் உள்ள உள்ளூர் தரவுத்தளத்திலேயே இருக்கும். பின்தளச் சேவையகம் இல்லை, மேலும் செயலி உங்கள் தரவைக் கிளவுடுக்கோ வேறு யாருக்கோ தானாக ஒத்திசைக்காது.\n\nநினைவூட்டல்கள் உங்கள் தொலைபேசியின் இயக்க முறைமையால் உள்ளூரிலேயே கையாளப்படுகின்றன. புஷ்-அறிவிப்பு சேவையகங்கள் எதுவும் ஈடுபடுத்தப்படவில்லை; உங்கள் பதிவு எச்சரிக்கைகள் உங்கள் சாதனத்திலேயே உருவாக்கப்படுகின்றன.\n\nஉங்கள் தொலைபேசி, இயக்க முறைமை மற்றும் நீங்கள் செயலியைப் பதிவிறக்கிய ஆப் ஸ்டோர் ஆகியவை செயலியிலிருந்து தனித்தனியாக இயங்குகின்றன. எடுத்துக்காட்டாக, உங்கள் சாதனத்தில் செயலிழப்பு அல்லது பயன்பாட்டுக் கண்டறிதலை இயக்கியிருந்தால், தள வழங்குநர் (Google அல்லது Apple போன்றவை) தனது சொந்தத் தனியுரிமைக் கொள்கையின் கீழ் செயலிழப்புத் தகவலைப் பெறக்கூடும். செயலி இதைத் தானே அனுப்புவதில்லை, இதை நாங்கள் கட்டுப்படுத்துவதுமில்லை.';

  @override
  String get privacyS4Heading => '4. உங்கள் தரவை நகர்த்துதல்';

  @override
  String get privacyS4Body =>
      'தரவு உங்கள் தொலைபேசியை விட்டு வெளியேறச் செயலி அனுமதிக்கும் வழிகள்: காப்புப்பிரதி அல்லது விரிதாள் கோப்பை ஏற்றுமதி செய்தல் அல்லது பகிர்தல் (அமைப்புகளின் தரவு & காப்புப்பிரதி பிரிவிலிருந்து, நீங்கள் பொத்தானை அழுத்தும்போது மட்டுமே இது நடக்கும்), மற்றும் நீங்கள் எங்களுக்கு அனுப்பத் தேர்வு செய்யும் மின்னஞ்சல் (பிரிவு 5-ஐப் பார்க்கவும்). காப்புப்பிரதியை இறக்குமதி செய்வது நீங்கள் தேர்ந்தெடுக்கும் கோப்பை மட்டுமே படிக்கும்; எதுவும் பதிவேற்றப்படாது.\n\nஏற்றுமதி கோப்புகளில் எதிர்வினைகள் மற்றும் உங்கள் உணர்வுகள் போன்ற முக்கியமான விவரங்கள் இருக்கலாம்; எனவே அவற்றை எங்கே சேமிக்கிறீர்கள் அல்லது பகிர்கிறீர்கள் என்பதைக் கவனமாகச் சிந்திக்கவும். நீங்கள் ஒரு கோப்பை உருவாக்கியவுடன், அதை எங்கே சேமிக்கிறீர்கள் அல்லது பகிர்கிறீர்கள் என்பதற்கு நீங்களே முழுப் பொறுப்பு.\n\nஒரு கோப்பைப் பகிர, செயலி முதலில் தனது தனிப்பட்ட சேமிப்பகத்தில் தற்காலிக நகலை எழுதுகிறது. செயலி தொடங்கும் போது, புதிய நகலை உருவாக்கும் முன்பு, மற்றும் \"அனைத்துத் தரவையும் நீக்கு\" என்பதைப் பயன்படுத்தும்போது பழைய தற்காலிக நகல்களை நீக்குகிறது. உங்கள் சாதனத்தில் சேமித்த அல்லது பிற செயலிகளுக்கு அனுப்பிய கோப்புகள் செயலியின் கட்டுப்பாட்டிற்கு அப்பாற்பட்டவை, \"அனைத்துத் தரவையும் நீக்கு\" மூலம் நீக்கப்படாது.';

  @override
  String get privacyS5Heading => '5. ஆதரவைத் தொடர்பு கொள்ளுதல்';

  @override
  String privacyS5Body(String contactEmail) {
    return 'நீங்கள் $contactEmail என்ற முகவரிக்கு மின்னஞ்சல் அனுப்பினால் (எ.கா., \"கருத்து அனுப்பு\" பொத்தானைப் பயன்படுத்தி), உங்கள் மின்னஞ்சல் முகவரியையும் செய்தியில் நீங்கள் சேர்ப்பவற்றையும் நாங்கள் பெறுகிறோம். சிக்கல்களைத் தீர்க்க உதவ, செயலி உங்கள் இயக்க முறைமையின் பெயரையும் செயலிப் பதிப்பையும் வரைவில் முன்கூட்டியே நிரப்புகிறது; அனுப்புவதற்கு முன் இதை நீக்கலாம். தனிப்பட்டதாக வைத்திருக்க விரும்பும் சுகாதார விவரங்களைச் சேர்க்க வேண்டாம்.\n\nஎங்கள் மின்னஞ்சல் சேவை Google (Gmail) மூலம் வழங்கப்படுகிறது; அது தனது சொந்த விதிமுறைகளின் கீழ் செய்திகளைச் செயலாக்குகிறது. உங்களுக்குப் பதிலளிக்கவும் செயலியை மேம்படுத்தவும் மட்டுமே ஆதரவு மின்னஞ்சல்களைப் பயன்படுத்துகிறோம். சிக்கல் தீர்க்கப்படும் வரை, அதன் பிறகு அதிகபட்சம் 12 மாதங்கள் வரை அவற்றை வைத்திருந்து பின்னர் நீக்குகிறோம். நீங்கள் எங்களுக்கு அனுப்பிய மின்னஞ்சல்களின் நகலைக் கேட்கவோ, திருத்தவோ அல்லது நீக்கவோ அதே முகவரிக்கு எழுதி எப்போது வேண்டுமானாலும் கோரலாம்.';
  }

  @override
  String get privacyS6Heading => '6. கட்டுப்பாடு உங்களிடம் உள்ளது';

  @override
  String get privacyS6Body =>
      'உங்கள் தரவு உங்கள் சாதனத்தில் இருப்பதால், அதன் மீது உங்களுக்கு நேரடிக் கட்டுப்பாடு உள்ளது:\n\n• செயலியின் உள்ளேயே எதையும் பார்க்கலாம் அல்லது திருத்தலாம்.\n• அமைப்புகளிலிருந்து எப்போது வேண்டுமானாலும் முழு நகலை ஏற்றுமதி செய்யலாம்.\n• செயலியிலிருந்து உங்கள் நாட்குறிப்பையும் அமைப்புகளையும் அழிக்க அமைப்புகளில் உள்ள \"அனைத்துத் தரவையும் நீக்கு\" என்பதைப் பயன்படுத்தவும். நீக்கப்பட்ட பதிவுகள் தங்கிவிடாதவாறு செயலி தனது தரவுத்தளக் கோப்பை மீண்டும் உருவாக்கும். வேறு இடங்களில் நீங்கள் ஏற்றுமதி செய்த அல்லது பகிர்ந்த காப்புப்பிரதி கோப்புகள் பாதிக்கப்படாது.\n• உங்கள் தொலைபேசியிலிருந்து அதன் தரவை அகற்ற செயலியை நிறுவல் நீக்கவும். முக்கியம்: கிளவுட் ஒத்திசைவு இல்லாததால், முதலில் ஏற்றுமதி செய்யாவிட்டால் நிறுவல் நீக்கம் உங்கள் உணவுப் பதிவுகளை நிரந்தரமாக நீக்கிவிடும்.\n\nசாதன காப்புப்பிரதிகள்: Android மற்றும் iPhone இரண்டிலும் சாதன காப்புப்பிரதியிலிருந்து செயலி விலகியுள்ளது; எனவே இதன் தரவு Google, iCloud அல்லது கணினி காப்புப்பிரதிகளில் சேர்க்கப்படாது. உங்கள் தொலைபேசியை இழந்தாலோ, மீட்டமைத்தாலோ அல்லது மாற்றினாலோ, சாதன காப்புப்பிரதியிலிருந்து உங்கள் நாட்குறிப்பை மீட்டெடுக்க முடியாது. உங்கள் சொந்த நகலை வைத்திருக்க அமைப்புகளில் உள்ள \"அனைத்துத் தரவையும் காப்புப்பிரதி எடு\" என்பதைப் பயன்படுத்தி, அந்தக் கோப்பைப் பாதுகாப்பான இடத்தில் சேமிக்கவும்.';

  @override
  String get privacyS7Heading => '7. வயதுத் தேவைகள்';

  @override
  String privacyS7Body(String contactEmail) {
    return 'இந்தச் செயலி 16 வயதுக்குட்பட்ட குழந்தைகளுக்காக வடிவமைக்கப்படவில்லை. இதனைச் சரிபார்க்க, அமைப்பின் போது செயலி உங்கள் பிறந்த மாதம் மற்றும் ஆண்டைக் கேட்கிறது. அந்தத் தகவல் அந்த ஒருமுறைச் சரிபார்ப்பிற்கு மட்டுமே பயன்படுத்தப்படும், ஒருபோதும் சேமிக்கப்படாது; சரிபார்ப்பில் தேர்ச்சி பெற்றதா என்ற ஆம்/இல்லை பதிவை மட்டுமே செயலி வைத்திருக்கும். இது சுய அறிவிப்புச் சரிபார்ப்பாகும், இதை எங்களால் சரிபார்க்க முடியாது. செயலியில் பயனர் கணக்குகளோ பயனர் அடையாளங்காட்டிகளோ இல்லை; 16 வயதுக்குட்பட்ட எவரிடமிருந்தும் நாங்கள் தெரிந்தே தனிப்பட்ட தரவைச் சேகரிப்பதில்லை. ஒரு குழந்தை எங்களுக்கு மின்னஞ்சல் அனுப்பியுள்ளதாக நீங்கள் நம்பினால், $contactEmail ஐத் தொடர்பு கொள்ளவும்; நாங்கள் அதை நீக்குவோம்.';
  }

  @override
  String get privacyS8Heading => '8. தரவைப் பாதுகாப்பாக வைத்தல்';

  @override
  String get privacyS8Body =>
      'உங்கள் நாட்குறிப்பு உங்கள் சாதனத்தில் உள்ள செயலியின் தனிப்பட்ட சேமிப்பகத்தில் உள்ள தரவுத்தளக் கோப்பில் சேமிக்கப்படுகிறது. இது உங்கள் இயக்க முறைமையின் செயலிப் பாதுகாப்பு, திரைப் பூட்டு மற்றும் சாதன குறியாக்கம் ஆகியவற்றால் பாதுகாக்கப்படுகிறது; ஆனால் அந்தக் கோப்பைச் செயலி தனிப்பட்ட முறையில் குறியாக்கம் செய்யவில்லை. எனவே உங்கள் தரவின் பாதுகாப்பு உங்கள் தொலைபேசியின் சொந்தப் பாதுகாப்பையே பெரிதும் சார்ந்துள்ளது. செயலி கவனமாக உருவாக்கப்பட்டுள்ளது; இருப்பினும் தொலைந்த, பகிரப்பட்ட அல்லது சமரசம் செய்யப்பட்ட சாதனத்தில் உள்ள தரவுக்கோ அல்லது நீங்கள் ஏற்றுமதி செய்யும் அல்லது பகிரும் கோப்புகளுக்கோ எங்களால் பாதுகாப்பு உத்தரவாதம் அளிக்க முடியாது.';

  @override
  String get privacyS9Heading => '9. உங்கள் உரிமைகள்';

  @override
  String privacyS9Body(String contactEmail) {
    return 'செயலியில் உள்ள தரவை, மேலே விவரிக்கப்பட்டபடி நீங்களே பார்க்கலாம், மாற்றலாம், ஏற்றுமதி செய்யலாம் மற்றும் நீக்கலாம். நீங்கள் எங்களுக்கு அனுப்பும் மின்னஞ்சல்களுக்கு, $contactEmail என்ற முகவரிக்கு எழுதி அணுகல், திருத்தம் அல்லது நீக்கம் கோரலாம். நீங்கள் வசிக்கும் இடத்தின் தனியுரிமைச் சட்டம் உங்களுக்குப் பிற உரிமைகளை வழங்கினால் (எ.கா., உங்கள் உள்ளூர் தரவுப் பாதுகாப்பு ஆணையத்திடம் புகார் அளிக்கும் உரிமை), இந்தக் கொள்கையில் உள்ள எதுவும் அவற்றை வரம்பிடாது.';
  }

  @override
  String get privacyS10Heading => '10. கொள்கை புதுப்பிப்புகள்';

  @override
  String get privacyS10Body =>
      'இந்தக் கொள்கை அவ்வப்போது மாறக்கூடும். மேலே உள்ள தேதி இது கடைசியாக எப்போது புதுப்பிக்கப்பட்டது என்பதைக் காட்டுகிறது. மாற்றம் முக்கியமானதாக இருந்தால், தொடரும் முன் அதைப் படிக்குமாறு செயலி உங்களிடம் கேட்கும். \"பற்றி\" திரையிலிருந்து இதை எப்போதும் பார்க்கலாம்.';

  @override
  String get privacyS11Heading => '11. கேள்விகள் உள்ளனவா?';

  @override
  String privacyS11Body(String contactEmail) {
    return 'உங்கள் தனியுரிமை குறித்து ஏதேனும் கேள்விகள் இருந்தால், $contactEmail என்ற முகவரிக்கு மின்னஞ்சல் அனுப்பலாம்.';
  }

  @override
  String get commonUndo => 'செயல்தவிர்';

  @override
  String get homeStageReferenceNote =>
      'உங்கள் சுகாதார நிபுணரின் திட்டத்திற்கு ஏற்ப மாற்றிக்கொள்ளவும்.';

  @override
  String homeStageAdvancedSnack(int stageNumber, String stageLabel) {
    return 'நிலை $stageNumber: $stageLabelக்கு நகர்த்தப்பட்டது.';
  }

  @override
  String get homeStageAdvancedCompleteSnack => 'அனைத்து நிலைகளும் முடிந்தன.';

  @override
  String get homeUndoAdvanceError => 'முந்தைய நிலையை மீட்டெடுக்க முடியவில்லை.';

  @override
  String homeEarlierReactionSingleStage(int stageNumber) {
    return 'நிலை $stageNumber இல் முந்தைய எதிர்வினை பதிவு செய்யப்பட்டுள்ளது.';
  }

  @override
  String homeEarlierReactionMultipleStages(String stages) {
    return 'நிலைகள் $stages இல் முந்தைய எதிர்வினைகள் பதிவு செய்யப்பட்டுள்ளன.';
  }

  @override
  String get onboardingBirthYearHint => 'எ.கா. 1990';
}
