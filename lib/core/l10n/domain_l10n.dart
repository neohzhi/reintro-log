import 'package:flutter/widgets.dart' show BuildContext;
import 'package:reintro_log/core/services/export_service.dart'
    show ImportErrorCode;
import 'package:reintro_log/domain/entities/app_settings.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';
import 'package:reintro_log/l10n/app_localizations.dart';

extension AppL10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

String localizedFoodStatus(FoodStatus status, AppLocalizations l10n) =>
    switch (status) {
      FoodStatus.successful => l10n.statusSuccessful,
      FoodStatus.needsReview => l10n.statusNeedsReview,
      FoodStatus.untested => l10n.statusUntested,
    };

String localizedStagePrompt(TrialStage stage, AppLocalizations l10n) =>
    switch (stage) {
      TrialStage.halfTeaspoon => l10n.stagePromptHalfTeaspoon,
      TrialStage.oneTeaspoon => l10n.stagePromptOneTeaspoon,
      TrialStage.oneAndHalfTeaspoon => l10n.stagePromptOneAndHalfTeaspoon,
      TrialStage.fiveDayObservation => l10n.stagePromptFiveDayObservation,
      TrialStage.complete => l10n.stagePromptComplete,
    };

String localizedStageShortLabel(TrialStage stage, AppLocalizations l10n) =>
    switch (stage) {
      TrialStage.halfTeaspoon => l10n.stageShortHalfTeaspoon,
      TrialStage.oneTeaspoon => l10n.stageShortOneTeaspoon,
      TrialStage.oneAndHalfTeaspoon => l10n.stageShortOneAndHalfTeaspoon,
      TrialStage.fiveDayObservation => l10n.stageShortFiveDayObservation,
      TrialStage.complete => l10n.stageShortComplete,
    };

String localizedStageButtonLabel(TrialStage stage, AppLocalizations l10n) =>
    switch (stage) {
      TrialStage.halfTeaspoon ||
      TrialStage.oneTeaspoon => l10n.stageButtonStart15Min,
      TrialStage.oneAndHalfTeaspoon => l10n.stageButtonStart2Hour,
      TrialStage.fiveDayObservation => l10n.stageButtonStart5Day,
      TrialStage.complete => '',
    };

String localizedCheckInMood(
  CheckInMood mood,
  AppLocalizations l10n, {
  bool endedTrial = false,
}) {
  if (endedTrial) return l10n.moodEndTrial;
  return switch (mood) {
    CheckInMood.good => l10n.moodFeltGood,
    CheckInMood.notSure => l10n.moodNotSure,
    CheckInMood.bad => l10n.moodFeltBad,
  };
}

String localizedTimeAfterEatingChip(
  TimeAfterEating bucket,
  AppLocalizations l10n,
) => switch (bucket) {
  TimeAfterEating.under30Min => l10n.timeAfterUnder30Min,
  TimeAfterEating.thirtyTo60Min => l10n.timeAfter30To60Min,
  TimeAfterEating.oneToTwoHours => l10n.timeAfter1To2Hrs,
  TimeAfterEating.twoToFourHours => l10n.timeAfter2To4Hrs,
  TimeAfterEating.fourToEightHours => l10n.timeAfter4To8Hrs,
  TimeAfterEating.overEightHours => l10n.timeAfterOver8Hrs,
};

String localizedTimeAfterEatingDisplay(
  TimeAfterEating bucket,
  AppLocalizations l10n,
) => l10n.timeAfterEatingDisplay(localizedTimeAfterEatingChip(bucket, l10n));

String localizedThemeMode(AppThemeMode mode, AppLocalizations l10n) =>
    switch (mode) {
      AppThemeMode.system => l10n.themeModeSystem,
      AppThemeMode.light => l10n.themeModeLight,
      AppThemeMode.dark => l10n.themeModeDark,
    };

String localizedDateRange(StatisticsDateRange range, AppLocalizations l10n) =>
    switch (range) {
      StatisticsDateRange.last30Days => l10n.dateRangeLast30Days,
      StatisticsDateRange.last6Months => l10n.dateRange6Months,
      StatisticsDateRange.allTime => l10n.dateRangeAllTime,
    };

String localizedIntensityLabel(int level, AppLocalizations l10n) =>
    switch (level.clamp(1, 5)) {
      1 => l10n.intensityLevel1,
      2 => l10n.intensityLevel2,
      3 => l10n.intensityLevel3,
      4 => l10n.intensityLevel4,
      _ => l10n.intensityLevel5,
    };

/// Maps the 8 canonical persisted observation tag IDs to localized display
/// labels. Custom or unrecognized tags pass through unchanged.
String localizedObservationTag(String canonicalTag, AppLocalizations l10n) =>
    switch (canonicalTag) {
      'Low Energy' => l10n.obsTagLowEnergy,
      'Brain Fog' => l10n.obsTagBrainFog,
      'Digestive Discomfort' => l10n.obsTagDigestiveDiscomfort,
      'Joint Discomfort' => l10n.obsTagJointDiscomfort,
      'Skin Reaction' => l10n.obsTagSkinReaction,
      'Sleep Disruption' => l10n.obsTagSleepDisruption,
      'Mood Change' => l10n.obsTagMoodChange,
      'Headache' => l10n.obsTagHeadache,
      _ => canonicalTag,
    };

String localizedImportError(
  ImportErrorCode code,
  AppLocalizations l10n, {
  String? detail,
}) => switch (code) {
  ImportErrorCode.tooLarge => l10n.importErrTooLarge,
  ImportErrorCode.unreadable => l10n.importErrUnreadable,
  ImportErrorCode.readFile => l10n.importErrReadFile,
  ImportErrorCode.notExport => l10n.importErrNotExport,
  ImportErrorCode.newerVersion => l10n.importErrNewerVersion,
  ImportErrorCode.badData => l10n.importErrBadData,
  ImportErrorCode.missingCategory => l10n.importErrMissingCategory(
    detail ?? '',
  ),
  ImportErrorCode.invalidFormat => l10n.importErrInvalidFormat(detail ?? ''),
};
