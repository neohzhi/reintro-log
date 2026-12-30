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
      expect(
        localizedImportError(
          ImportErrorCode.invalidFormat,
          l10n,
          detail: 'check-in.mood',
        ),
        isNot(contains('check-in.mood')),
        reason: '$tag ImportErrorCode.invalidFormat must omit raw detail',
      );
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
      'termsS2Body',
      'termsS3Body',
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

  test('non-English ARBs avoid clinical vocabulary and country flag emojis', () {
    const allowlist = {
      'onboardingTrustNotMedical',
      'aboutNotCertifiedTitle',
      'aboutUncertifiedNotice',
      'termsS2Body',
      'termsS3Body',
    };
    final flagPattern = RegExp(r'[\u{1F1E6}-\u{1F1FF}]', unicode: true);
    final clinicalByFile = <String, RegExp>{
      'app_ms.arb': RegExp(
        r'\b(simptom|gejala|penyakit|autoimun|rawatan|diagnosis|'
        r'keadaan perubatan|pesakit|terapi|preskripsi|sembuh|klinikal)\b',
        caseSensitive: false,
      ),
      'app_ta.arb': RegExp(
        r'(அறிகுறி|நோய்|சிகிச்சை|நோயாளி|மருந்துச்சீட்டு|குணப்படு|மருத்துவ நிலை)',
      ),
      'app_zh.arb': RegExp(r'(症状|疾病|自身免疫|发作|治疗|诊断|病情|病症|患者|病人|疗法|处方|治愈|痊愈|临床)'),
      'app_zh_Hant.arb': RegExp(
        r'(症狀|疾病|自體免疫|發作|治療|診斷|病情|病症|患者|病人|療法|處方|治癒|痊癒|臨床)',
      ),
    };

    for (final fileEntry in clinicalByFile.entries) {
      final map = jsonDecode(
        File('lib/l10n/${fileEntry.key}').readAsStringSync(),
      ) as Map<String, dynamic>;
      for (final entry in map.entries) {
        if (entry.key.startsWith('@')) continue;
        final value = entry.value.toString();
        expect(
          flagPattern.hasMatch(value),
          isFalse,
          reason:
              '${fileEntry.key} "${entry.key}" contains flag emoji: "$value"',
        );
        if (allowlist.contains(entry.key)) continue;
        expect(
          fileEntry.value.hasMatch(value),
          isFalse,
          reason:
              '${fileEntry.key} "${entry.key}" contains clinical term: "$value"',
        );
      }
    }
  });

  test('l10n_untranslated.json is empty and all ARBs share identical keys and placeholders', () {
    final untranslated = jsonDecode(
      File('l10n_untranslated.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    expect(untranslated, isEmpty);

    Set<String> extractPlaceholders(String template) {
      final names = <String>{};

      void parseSegment(String s) {
        var i = 0;
        while (i < s.length) {
          if (s[i] != '{') {
            i++;
            continue;
          }
          // Find matching closing brace for this '{'.
          var depth = 0;
          var end = i;
          while (end < s.length) {
            if (s[end] == '{') depth++;
            if (s[end] == '}') {
              depth--;
              if (depth == 0) break;
            }
            end++;
          }
          expect(depth, 0, reason: 'Unbalanced ICU braces in "$template"');
          final inner = s.substring(i + 1, end);
          final commaIdx = inner.indexOf(',');
          if (commaIdx == -1) {
            final name = inner.trim();
            expect(
              RegExp(r'^[A-Za-z_][A-Za-z0-9_]*$').hasMatch(name),
              isTrue,
              reason: 'Invalid placeholder "{$inner}" in "$template"',
            );
            names.add(name);
          } else {
            final name = inner.substring(0, commaIdx).trim();
            names.add(name);
            final rest = inner.substring(commaIdx + 1).trimLeft();
            final secondComma = rest.indexOf(',');
            expect(
              secondComma,
              greaterThan(0),
              reason: 'Malformed ICU plural/select expression in "$template"',
            );
            final kind = rest.substring(0, secondComma).trim();
            expect(
              kind,
              isIn(const ['plural', 'select']),
              reason: 'Unsupported ICU kind "$kind" in "$template"',
            );
            final branches = rest.substring(secondComma + 1);
            // Parse each `selector{branchBody}` inside plural/select.
            var b = 0;
            var hasOther = false;
            while (b < branches.length) {
              while (b < branches.length && branches[b].trim().isEmpty) {
                b++;
              }
              if (b >= branches.length) break;
              final openIdx = branches.indexOf('{', b);
              expect(
                openIdx,
                greaterThan(b),
                reason: 'Missing branch body brace in "$template"',
              );
              final selector = branches.substring(b, openIdx).trim();
              if (selector == 'other') hasOther = true;
              var bDepth = 0;
              var closeIdx = openIdx;
              while (closeIdx < branches.length) {
                if (branches[closeIdx] == '{') bDepth++;
                if (branches[closeIdx] == '}') {
                  bDepth--;
                  if (bDepth == 0) break;
                }
                closeIdx++;
              }
              expect(
                bDepth,
                0,
                reason: 'Unbalanced branch braces in "$template"',
              );
              parseSegment(branches.substring(openIdx + 1, closeIdx));
              b = closeIdx + 1;
            }
            expect(
              hasOther,
              isTrue,
              reason:
                  'ICU $kind missing required "other" branch in "$template"',
            );
          }
          i = end + 1;
        }
      }

      parseSegment(template);
      return names;
    }

    const files = [
      'app_en.arb',
      'app_ms.arb',
      'app_ta.arb',
      'app_zh.arb',
      'app_zh_Hant.arb',
    ];
    final enMap = jsonDecode(
      File('lib/l10n/app_en.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    final enKeys = enMap.keys.where((k) => !k.startsWith('@')).toSet();

    for (final key in enKeys) {
      final meta = enMap['@$key'] as Map<String, dynamic>?;
      expect(meta, isNotNull, reason: 'Missing @$key metadata in app_en.arb');
      expect(
        (meta!['description'] as String?)?.trim(),
        isNotEmpty,
        reason: 'Empty description for @$key',
      );
    }

    for (final file in files) {
      final map = jsonDecode(
        File('lib/l10n/$file').readAsStringSync(),
      ) as Map<String, dynamic>;
      final keys = map.keys.where((k) => !k.startsWith('@')).toSet();
      expect(keys, enKeys, reason: 'Key set mismatch in $file');

      for (final key in enKeys) {
        final enPlaceholders = extractPlaceholders(enMap[key].toString());
        final filePlaceholders = extractPlaceholders(map[key].toString());
        expect(
          filePlaceholders,
          enPlaceholders,
          reason: 'Placeholder mismatch for "$key" in $file',
        );
      }
    }
  });
}
