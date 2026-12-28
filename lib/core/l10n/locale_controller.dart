import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the active app locale preference (`null` = System Default) and the
/// latest OS locale list so frame 1 renders with zero flicker and live OS
/// language changes propagate immediately when System Default is active.
class LocaleController extends ChangeNotifier {
  LocaleController({
    Locale? initialOverride,
    List<Locale>? initialSystemLocales,
  }) : _overrideLocale = initialOverride == null
           ? null
           : tryMatchSupportedLocale(initialOverride),
       _systemLocales =
           initialSystemLocales ?? PlatformDispatcher.instance.locales;

  Locale? _overrideLocale;
  List<Locale> _systemLocales;

  /// Explicit user language override, or `null` when following System Default.
  Locale? get overrideLocale => _overrideLocale;

  /// The canonical supported locale resolved from the current OS locale list.
  Locale get resolvedSystemLocale =>
      resolveAppLocaleList(_systemLocales, kSupportedLocales);

  /// The active canonical supported locale currently displayed by the app.
  Locale get resolvedLocale => _overrideLocale ?? resolvedSystemLocale;

  /// Preloads the persisted locale preference before `runApp()`. Corrupt,
  /// wrong-type, empty, or unknown values fall back silently to System Default.
  Future<void> load({List<Locale>? systemLocales}) async {
    _systemLocales = systemLocales ?? PlatformDispatcher.instance.locales;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.get(kAppLocalePrefsKey);
      _overrideLocale = tryParseStoredLocale(raw);
    } catch (_) {
      _overrideLocale = null;
    }
    notifyListeners();
  }

  /// Updates the active language override immediately and persists it to local
  /// preferences. Passing `null` clears the override to follow System Default.
  Future<void> setLocale(Locale? locale) async {
    final normalized = locale == null ? null : tryMatchSupportedLocale(locale);
    _overrideLocale = normalized;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      if (normalized == null) {
        await prefs.remove(kAppLocalePrefsKey);
      } else {
        await prefs.setString(kAppLocalePrefsKey, normalized.toLanguageTag());
      }
    } catch (_) {
      // Storage failure must not break the live UI switch.
    }
  }

  /// Clears any saved override back to System Default (`null`).
  Future<void> reset() => setLocale(null);

  /// Called by [SystemLocaleObserver] whenever the OS preferred locales change.
  void onSystemLocalesChanged(List<Locale> locales) {
    _systemLocales = locales;
    notifyListeners();
  }
}

/// Overridden in `buildApp()` with the preloaded cold-boot [LocaleController].
final localeControllerProvider = Provider<LocaleController>(
  (ref) => LocaleController(),
);
