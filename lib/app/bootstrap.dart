import 'package:flutter/widgets.dart';
import 'package:reintro_log/app/app.dart';
import 'package:reintro_log/app/startup_error_app.dart';
import 'package:reintro_log/core/l10n/locale_controller.dart';
import 'package:reintro_log/core/utils/error_reporting.dart';

/// Builds the app and runs it. If startup fails (database won't open, ...) it
/// runs a [StartupErrorApp] with a Retry button instead of leaving a blank
/// screen. [build] and [run] are injectable for tests.
Future<void> bootstrap({
  LocaleController? localeController,
  Future<Widget> Function()? build,
  void Function(Widget app) run = runApp,
}) async {
  final effectiveBuild =
      build ?? () => buildApp(localeController: localeController);
  try {
    run(await effectiveBuild());
  } catch (error, stack) {
    reportError(error, stack, source: 'startup');
    run(
      StartupErrorApp(
        error: error,
        locale: localeController?.resolvedLocale,
        onRetry: () => bootstrap(
          localeController: localeController,
          build: build,
          run: run,
        ),
      ),
    );
  }
}
