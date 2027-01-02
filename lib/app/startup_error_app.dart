import 'dart:ui' show PlatformDispatcher;

import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/l10n/app_localizations.dart';

/// Shown instead of a blank screen when the app can't start (for example the
/// local database fails to open). Deliberately self-contained: no providers,
/// no router, nothing that could itself fail to start.
class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({
    super.key,
    required this.error,
    required this.onRetry,
    this.locale,
  });

  /// Kept for the "Copy details" button only; never shown raw.
  final Object error;

  /// Optional resolved locale from preloaded [LocaleController].
  final Locale? locale;

  /// Tries to start the app again. May complete after this widget is gone
  /// (a successful retry replaces it).
  final Future<void> Function() onRetry;

  static const title = "Reintro Log couldn't start";
  static const body =
      "Your saved data hasn't been changed. Please try again. If it keeps "
      'happening, restart your phone. Please don’t uninstall the app, as '
      'that would delete your saved data.';

  AppLocalizations? _tryLookup() {
    try {
      final effectiveLocale =
          locale ??
          resolveAppLocaleList(
            PlatformDispatcher.instance.locales,
            kSupportedLocales,
          );
      return lookupSafeAppLocalizations(effectiveLocale);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = _tryLookup();
    final lightBase = AppTheme.light();
    final darkBase = AppTheme.dark();
    return MaterialApp(
      onGenerateTitle: (context) =>
          Localizations.of<AppLocalizations>(
            context,
            AppLocalizations,
          )?.appTitle ??
          l10n?.appTitle ??
          UiCopy.homeTitle,
      debugShowCheckedModeBanner: false,
      locale: locale,
      supportedLocales: kSupportedLocales,
      localeListResolutionCallback: resolveAppLocaleList,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: lightBase.copyWith(
        scaffoldBackgroundColor: lightBase.colorScheme.surface,
        canvasColor: lightBase.colorScheme.surface,
      ),
      darkTheme: darkBase.copyWith(
        scaffoldBackgroundColor: darkBase.colorScheme.surface,
        canvasColor: darkBase.colorScheme.surface,
      ),
      home: _StartupErrorScreen(error: error, onRetry: onRetry, l10n: l10n),
    );
  }
}

class _StartupErrorScreen extends StatefulWidget {
  const _StartupErrorScreen({
    required this.error,
    required this.onRetry,
    this.l10n,
  });

  final Object error;
  final Future<void> Function() onRetry;
  final AppLocalizations? l10n;

  @override
  State<_StartupErrorScreen> createState() => _StartupErrorScreenState();
}

class _StartupErrorScreenState extends State<_StartupErrorScreen> {
  bool _retrying = false;

  Future<void> _retry() async {
    setState(() => _retrying = true);
    try {
      await widget.onRetry();
    } finally {
      // After a successful retry this screen is already gone.
      if (mounted) setState(() => _retrying = false);
    }
  }

  Future<void> _copyDetails() async {
    await Clipboard.setData(ClipboardData(text: widget.error.toString()));
    if (!mounted) return;
    final l10n =
        Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        widget.l10n;
    AppSnackBar.success(
      context,
      l10n?.startupErrorDetailsCopied ?? 'Details copied',
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final l10n =
        Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        widget.l10n;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    size: 48,
                    color: colorScheme.error,
                    semanticLabel: l10n?.commonError ?? 'Error',
                  ),
                  const SizedBox(height: 16),
                  Semantics(
                    header: true,
                    child: Text(
                      l10n?.startupErrorTitle ?? StartupErrorApp.title,
                      textAlign: TextAlign.center,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n?.startupErrorBody ?? StartupErrorApp.body,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(64, 52),
                    ),
                    onPressed: _retrying ? null : _retry,
                    child: _retrying
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator.adaptive(
                              strokeWidth: 2,
                            ),
                          )
                        : Text(l10n?.startupErrorTryAgain ?? 'Try again'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(64, 48),
                    ),
                    onPressed: _copyDetails,
                    child: Text(
                      l10n?.startupErrorCopyDetails ?? 'Copy details',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
