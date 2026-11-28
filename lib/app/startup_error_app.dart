import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../core/constants/ui_copy.dart';
import 'theme/app_theme.dart';

/// Shown instead of a blank screen when the app can't start (for example the
/// local database fails to open). Deliberately self-contained: no providers,
/// no router, no localization, nothing that could itself fail to start.
class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({
    super.key,
    required this.error,
    required this.onRetry,
  });

  /// Kept for the "Copy details" button only; never shown raw.
  final Object error;

  /// Tries to start the app again. May complete after this widget is gone
  /// (a successful retry replaces it).
  final Future<void> Function() onRetry;

  static const title = "Reintro Log couldn't start";
  static const body =
      "Your saved data hasn't been changed. Please try again. If it keeps "
      'happening, restart your phone. Please don’t uninstall the app, as '
      'that would delete your saved data.';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: UiCopy.homeTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: _StartupErrorScreen(error: error, onRetry: onRetry),
    );
  }
}

class _StartupErrorScreen extends StatefulWidget {
  const _StartupErrorScreen({required this.error, required this.onRetry});

  final Object error;
  final Future<void> Function() onRetry;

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
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Details copied'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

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
                    semanticLabel: 'Error',
                  ),
                  const SizedBox(height: 16),
                  Semantics(
                    header: true,
                    child: Text(
                      StartupErrorApp.title,
                      textAlign: TextAlign.center,
                      style: textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    StartupErrorApp.body,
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
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Try again'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(64, 48),
                    ),
                    onPressed: _copyDetails,
                    child: const Text('Copy details'),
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
