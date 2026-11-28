import 'package:flutter/widgets.dart';

import '../core/utils/error_reporting.dart';
import 'app.dart';
import 'startup_error_app.dart';

/// Builds the app and runs it. If startup fails (database won't open, ...) it
/// runs a [StartupErrorApp] with a Retry button instead of leaving a blank
/// screen. [build] and [run] are injectable for tests.
Future<void> bootstrap({
  Future<Widget> Function() build = buildApp,
  void Function(Widget app) run = runApp,
}) async {
  try {
    run(await build());
  } catch (error, stack) {
    reportError(error, stack, source: 'startup');
    run(
      StartupErrorApp(
        error: error,
        onRetry: () => bootstrap(build: build, run: run),
      ),
    );
  }
}
