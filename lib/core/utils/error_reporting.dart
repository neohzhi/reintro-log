import 'package:flutter/foundation.dart';

/// Receives every error the app reports. [source] says where it came from
/// (`flutter`, `platform`, `startup`, ...).
typedef ErrorSink = void Function(
  Object error,
  StackTrace? stackTrace,
  String source,
);

/// Where errors go. ReintroLog is fully offline and sends nothing anywhere, so
/// the default only writes to the debug console. Replace it (e.g. in tests) to
/// observe errors; native crashes and ANRs still show up in Play Console
/// vitals without any code here.
ErrorSink errorSink = _logToConsole;

void _logToConsole(Object error, StackTrace? stackTrace, String source) {
  // `FlutterError.presentError` already prints framework errors.
  if (source == 'flutter') return;
  // Debug builds only: `debugPrint` also writes to the system log in release
  // builds, and error text can contain text the person typed.
  if (!kDebugMode) return;
  debugPrint('[$source] $error');
  if (stackTrace != null) debugPrint('$stackTrace');
}

/// Reports [error] to [errorSink]. Never throws, so it is safe in catch blocks.
void reportError(
  Object error,
  StackTrace? stackTrace, {
  required String source,
}) {
  try {
    errorSink(error, stackTrace, source);
  } catch (_) {}
}

/// Routes framework and uncaught async errors through [reportError], so none of
/// them vanish silently or take the app down.
void installGlobalErrorHandlers() {
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    reportError(details.exception, details.stack, source: 'flutter');
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    reportError(error, stack, source: 'platform');
    return true; // handled: don't crash on a stray async error
  };
}
