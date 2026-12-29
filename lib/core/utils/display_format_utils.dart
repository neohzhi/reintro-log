import 'dart:ui' show Locale;

import 'package:intl/intl.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/l10n/app_localizations.dart';

/// Shared locale-aware date, time, number, and enum-label formatting so every
/// screen formats trial dates, timestamps, metrics, outcomes, and moods
/// consistently using explicit BCP-47 tags.
class DisplayFormat {
  static String _tag(Locale locale) => intlLocaleTag(locale);

  /// Localized medium date including the year (e.g. "Jun 15, 2026").
  static String date(DateTime d, Locale locale) =>
      DateFormat.yMMMd(_tag(locale)).format(d);

  /// Localized long date including full month name and year (e.g. "December 8, 2026").
  static String longDate(DateTime d, Locale locale) =>
      DateFormat.yMMMMd(_tag(locale)).format(d);

  /// Localized clock time (e.g. "3:45 PM").
  static String time(DateTime d, Locale locale) =>
      DateFormat.jm(_tag(locale)).format(d);

  /// Localized date and time separated by a middle dot.
  static String dateTime(DateTime d, Locale locale) =>
      '${date(d, locale)} · ${time(d, locale)}';

  /// Localized full month name for 1-based [month] (1..12).
  static String monthName(int month, Locale locale) =>
      DateFormat.MMMM(_tag(locale)).format(DateTime(2026, month.clamp(1, 12)));

  /// Locale-formatted integer.
  static String integer(int value, Locale locale) =>
      NumberFormat.decimalPattern(_tag(locale)).format(value);

  /// Locale-formatted fixed-decimal number.
  static String decimal(double value, Locale locale, {int decimalDigits = 1}) =>
      NumberFormat.decimalPatternDigits(
        locale: _tag(locale),
        decimalDigits: decimalDigits,
      ).format(value);

  /// Locale-formatted percentage where [percentWhole] is in 0..100.
  static String percent(num percentWhole, Locale locale) =>
      NumberFormat.percentPattern(_tag(locale)).format(percentWhole / 100);

  /// A closed trial's localized outcome label.
  static String outcomeLabel(FoodStatus status, AppLocalizations l10n) =>
      localizedFoodStatus(status, l10n);

  /// A check-in's localized mood label. [endedTrial] wins over [mood].
  static String moodLabel(
    CheckInMood mood,
    AppLocalizations l10n, {
    bool endedTrial = false,
  }) => localizedCheckInMood(mood, l10n, endedTrial: endedTrial);
}
