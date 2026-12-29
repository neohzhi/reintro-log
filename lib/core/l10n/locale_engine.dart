import 'dart:async';
import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:flutter/widgets.dart' show WidgetsBindingObserver;
import 'package:intl/intl.dart' show DateFormat;
import 'package:reintro_log/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// SharedPreferences key storing the user's explicit locale tag override.
/// Removed when System Default (`null`) is selected.
const String kAppLocalePrefsKey = 'app_locale';

/// SharedPreferences key storing the resolved locale tag last used when
/// scheduling active-trial notifications.
const String kNotifLocalePrefsKey = 'last_notification_locale';

/// Canonical supported locales with explicit Chinese script subtags.
const List<Locale> kSupportedLocales = <Locale>[
  Locale('en'),
  Locale('ms'),
  Locale('ta'),
  Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
];

/// Native endonyms for each canonical supported locale. Never translated and
/// never paired with country flags.
String localeEndonym(Locale locale) {
  final matched = tryMatchSupportedLocale(locale) ?? const Locale('en');
  if (matched.languageCode == 'zh') {
    return matched.scriptCode == 'Hant' ? '繁體中文' : '简体中文';
  }
  return switch (matched.languageCode) {
    'ms' => 'Bahasa Melayu',
    'ta' => 'தமிழ்',
    _ => 'English',
  };
}

/// Maps a [Locale] to a BCP-47 locale identifier supported by `package:intl`
/// (`DateFormat` / `NumberFormat`).
String intlLocaleTag(Locale locale) {
  final matched = tryMatchSupportedLocale(locale) ?? const Locale('en');
  final candidates = matched.languageCode == 'zh'
      ? (matched.scriptCode == 'Hant'
            ? const ['zh_Hant', 'zh_TW', 'zh_HK', 'zh']
            : const ['zh_Hans', 'zh_CN', 'zh_SG', 'zh'])
      : <String>[matched.toLanguageTag(), matched.languageCode];

  for (final tag in candidates) {
    final normalized = tag.replaceAll('-', '_');
    if (DateFormat.localeExists(tag)) return tag;
    if (DateFormat.localeExists(normalized)) return normalized;
  }
  return 'en';
}

/// Matches a single device [Locale] to one of [kSupportedLocales], or `null`
/// if unsupported.
Locale? tryMatchSupportedLocale(Locale locale) {
  final lang = locale.languageCode.toLowerCase();
  final script = locale.scriptCode?.toLowerCase();
  final country = locale.countryCode?.toUpperCase();

  if (lang == 'zh') {
    const traditionalRegions = {'TW', 'HK', 'MO'};
    final isTraditional =
        script == 'hant' ||
        (script == null && traditionalRegions.contains(country));
    return isTraditional
        ? const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
        : const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans');
  }

  for (final supported in kSupportedLocales) {
    if (supported.languageCode == lang) return supported;
  }
  return null;
}

/// Script-aware `MaterialApp.localeListResolutionCallback`.
///
/// Examples:
/// - `zh_MY`, `zh_SG`, `zh_CN`, `zh_Hans_TW` -> `zh_Hans`
/// - `zh_TW`, `zh_HK`, `zh_MO`, `zh_Hant_CN` -> `zh_Hant`
/// - `ms_SG`, `ms_MY` -> `ms`
/// - `en_MY`, `en_GB`, `en_US` -> `en`
/// - `ta_SG`, `ta_MY`, `ta_IN` -> `ta`
/// - `fr_FR`, `[]`, `null` -> `en`
Locale resolveAppLocaleList(
  List<Locale>? locales,
  Iterable<Locale> supportedLocales,
) {
  if (locales != null) {
    for (final locale in locales) {
      final matched = tryMatchSupportedLocale(locale);
      if (matched != null) return matched;
    }
  }
  return const Locale('en');
}

/// Parses persisted storage into a canonical supported [Locale], or `null`
/// (System Default) for missing, wrong-type, legacy, or corrupt values.
Locale? tryParseStoredLocale(Object? raw) {
  if (raw is! String) return null;
  final trimmed = raw.trim();
  if (trimmed.isEmpty) return null;

  final normalized = trimmed.replaceAll('_', '-').toLowerCase();
  for (final supported in kSupportedLocales) {
    if (supported.toLanguageTag().toLowerCase() == normalized) {
      return supported;
    }
  }
  if (normalized == 'zh') {
    return const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans');
  }
  if (normalized == 'zhhant') {
    return const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
  }
  return null;
}

/// Context-free [AppLocalizations] lookup for exports, notifications, startup
/// error screens, and isolates. Never throws on regional or unsupported locales.
AppLocalizations lookupSafeAppLocalizations(Locale? locale) {
  final resolved = resolveAppLocaleList(
    locale == null ? null : <Locale>[locale],
    kSupportedLocales,
  );
  return lookupAppLocalizations(resolved);
}

/// Resolves the stored user locale or live OS locale outside the widget tree.
Future<AppLocalizations> loadBackgroundLocalizations([
  String prefsKey = kAppLocalePrefsKey,
]) async {
  Locale? override;
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    override = tryParseStoredLocale(prefs.get(prefsKey));
  } catch (_) {
    override = null;
  }
  final resolved =
      override ??
      resolveAppLocaleList(
        PlatformDispatcher.instance.locales,
        kSupportedLocales,
      );
  return lookupAppLocalizations(resolved);
}

/// Tracks live OS locale changes and notifies [LocaleController].
class SystemLocaleObserver with WidgetsBindingObserver {
  SystemLocaleObserver(this._onChanged);

  final FutureOr<void> Function(List<Locale> locales) _onChanged;

  @override
  void didChangeLocales(List<Locale>? locales) {
    if (locales == null || locales.isEmpty) return;
    unawaited(Future<void>.sync(() => _onChanged(locales)));
  }
}
