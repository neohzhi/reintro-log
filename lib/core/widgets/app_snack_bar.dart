import 'dart:developer' as developer;

import 'package:material_ui/material_ui.dart';

/// The one way to show a transient message: floating (clears sheets and the
/// keyboard) and free of technical detail.
class AppSnackBar {
  const AppSnackBar._();

  static void show(
    BuildContext context,
    String message, {
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          action: action,
        ),
      );
  }

  /// Shows a friendly [message] and logs the underlying [error]. Raw exception
  /// text means nothing to users and can expose internals.
  static void error(
    BuildContext context,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (error != null) {
      developer.log(
        message,
        name: 'AppSnackBar',
        error: error,
        stackTrace: stackTrace,
      );
    }
    show(context, message);
  }
}
