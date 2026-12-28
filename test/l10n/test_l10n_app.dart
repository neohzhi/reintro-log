import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/l10n/app_localizations.dart';

/// Shared localization delegates for tests using `material_ui` and
/// `cupertino_ui` without triggering `ambiguous_import`.
const List<LocalizationsDelegate<dynamic>> kTestLocalizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

AppLocalizations get enL10n => lookupAppLocalizations(const Locale('en'));
