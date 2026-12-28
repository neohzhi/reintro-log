import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/utils/error_reporting.dart';
import 'package:reintro_log/l10n/app_localizations.dart';

/// What a bottom notice is telling the person. The kind picks the icon, its
/// accent and how long the notice stays, so meaning never rests on colour
/// alone.
enum AppSnackBarKind {
  /// Neutral information, or an action that was declined for a reason
  /// ("end that trial first").
  info,

  /// Something finished: saved, copied, imported, added.
  success,

  /// Something failed. Stays longer and can be dismissed.
  error,
}

/// The one way to show a transient message. A rounded floating bar on the
/// theme's inverse surface with a leading status icon, so it stands apart
/// from the light cards underneath, clears sheets and the keyboard, and keeps
/// technical detail out of sight.
///
/// Prefer [success] and [error] over [show] with a kind: they read better at
/// the call site.
class AppSnackBar {
  const AppSnackBar._();

  static void show(
    BuildContext context,
    String message, {
    SnackBarAction? action,
    AppSnackBarKind kind = AppSnackBarKind.info,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final highContrast = MediaQuery.highContrastOf(context);
    // The bar sits on the inverse surface, so accents are chosen for the
    // opposite brightness of the app theme (each is >= 4.5:1 on the bar in
    // light, dark and high-contrast).
    final barBrightness = theme.brightness == Brightness.light
        ? Brightness.dark
        : Brightness.light;

    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final (
      IconData icon,
      Color accent,
      String? spoken,
      Duration duration,
    ) = switch (kind) {
      AppSnackBarKind.success => (
        Icons.check_circle_outline,
        colorScheme.inversePrimary,
        l10n?.commonDone ?? 'Done',
        const Duration(seconds: 3),
      ),
      AppSnackBarKind.error => (
        Icons.error_outline,
        AppTheme.destructiveText(barBrightness, highContrast: highContrast),
        l10n?.commonError ?? 'Error',
        const Duration(seconds: 6),
      ),
      AppSnackBarKind.info => (
        Icons.info_outline,
        colorScheme.onInverseSurface,
        null,
        const Duration(seconds: 4),
      ),
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          // A bar with an action needs more time to read and reach.
          duration: action != null ? const Duration(seconds: 7) : duration,
          action: action,
          // Errors can be dismissed; an action takes that slot otherwise.
          showCloseIcon: kind == AppSnackBarKind.error && action == null,
          content: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: accent, semanticLabel: spoken),
              const SizedBox(width: 12),
              Expanded(child: Text(message)),
            ],
          ),
        ),
        snackBarAnimationStyle: MediaQuery.disableAnimationsOf(context)
            ? AnimationStyle.noAnimation
            : null,
      );
  }

  static void success(
    BuildContext context,
    String message, {
    SnackBarAction? action,
  }) => show(context, message, action: action, kind: AppSnackBarKind.success);

  /// Shows a friendly [message] and logs the underlying [error]. Raw exception
  /// text means nothing to users and can expose internals.
  static void error(
    BuildContext context,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (error != null) reportError(error, stackTrace, source: 'ui');
    show(context, message, kind: AppSnackBarKind.error);
  }
}
