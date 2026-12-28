import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/core/constants/observation_tags.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/services/export_service.dart';
import 'package:reintro_log/domain/entities/app_settings.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/statistics/application/statistics_provider.dart';

void main() {
  test('every domain enum & tag maps to non-empty strings in all locales', () {
    for (final locale in kSupportedLocales) {
      final l10n = lookupSafeAppLocalizations(locale);
      final tag = locale.toLanguageTag();

      for (final status in FoodStatus.values) {
        expect(
          localizedFoodStatus(status, l10n),
          isNotEmpty,
          reason: '$tag FoodStatus.$status',
        );
      }
      for (final stage in TrialStage.values) {
        expect(
          localizedStagePrompt(stage, l10n),
          isNotEmpty,
          reason: '$tag TrialStage.$stage prompt',
        );
        expect(
          localizedStageShortLabel(stage, l10n),
          isNotEmpty,
          reason: '$tag TrialStage.$stage shortLabel',
        );
        if (stage != TrialStage.complete) {
          expect(
            localizedStageButtonLabel(stage, l10n),
            isNotEmpty,
            reason: '$tag TrialStage.$stage buttonLabel',
          );
        }
      }
      for (final mood in CheckInMood.values) {
        expect(
          localizedCheckInMood(mood, l10n, endedTrial: false),
          isNotEmpty,
          reason: '$tag CheckInMood.$mood',
        );
        expect(
          localizedCheckInMood(mood, l10n, endedTrial: true),
          isNotEmpty,
          reason: '$tag CheckInMood.$mood endedTrial',
        );
      }
      for (final bucket in TimeAfterEating.values) {
        expect(
          localizedTimeAfterEatingChip(bucket, l10n),
          isNotEmpty,
          reason: '$tag TimeAfterEating.$bucket chip',
        );
        expect(
          localizedTimeAfterEatingDisplay(bucket, l10n),
          isNotEmpty,
          reason: '$tag TimeAfterEating.$bucket display',
        );
      }
      for (final mode in AppThemeMode.values) {
        expect(
          localizedThemeMode(mode, l10n),
          isNotEmpty,
          reason: '$tag AppThemeMode.$mode',
        );
      }
      for (final range in StatisticsDateRange.values) {
        expect(
          localizedDateRange(range, l10n),
          isNotEmpty,
          reason: '$tag StatisticsDateRange.$range',
        );
      }
      for (var level = 1; level <= 5; level++) {
        expect(
          localizedIntensityLabel(level, l10n),
          isNotEmpty,
          reason: '$tag intensity $level',
        );
      }
      for (final obsTag in ObservationTags.all) {
        expect(
          localizedObservationTag(obsTag, l10n),
          isNotEmpty,
          reason: '$tag ObservationTag $obsTag',
        );
      }
      for (final code in ImportErrorCode.values) {
        expect(
          localizedImportError(code, l10n, detail: 'field'),
          isNotEmpty,
          reason: '$tag ImportErrorCode.$code',
        );
      }
      // Custom unknown observation tags must pass through untouched.
      expect(
        localizedObservationTag('Custom User Tag', l10n),
        'Custom User Tag',
      );
    }
  });

  test('app_en.arb avoids forbidden clinical vocabulary', () {
    final map = jsonDecode(
      File('lib/l10n/app_en.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    final forbidden = RegExp(
      r'\b(symptom|symptoms|disease|autoimmune|flare-up|flare|treatment|'
      r'diagnosis|medical condition|patient|therapy|prescription|cure|heal|'
      r'clinical)\b',
      caseSensitive: false,
    );
    // Keys explicitly disclaiming medical/regulatory status are excluded.
    const allowlist = {
      'onboardingTrustNotMedical',
      'aboutNotCertifiedTitle',
      'aboutUncertifiedNotice',
    };

    for (final entry in map.entries) {
      if (entry.key.startsWith('@') || allowlist.contains(entry.key)) continue;
      final value = entry.value.toString();
      expect(
        forbidden.hasMatch(value),
        isFalse,
        reason: 'Key "${entry.key}" contains forbidden term: "$value"',
      );
    }
  });
}
