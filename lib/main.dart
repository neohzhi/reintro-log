import 'dart:async';

import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/bootstrap.dart';
import 'package:reintro_log/core/l10n/locale_controller.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/services/export_service.dart';
import 'package:reintro_log/core/utils/error_reporting.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  installGlobalErrorHandlers();
  await initializeDateFormatting();

  final localeController = LocaleController();
  await localeController.load();
  WidgetsBinding.instance.addObserver(
    SystemLocaleObserver(localeController.onSystemLocalesChanged),
  );

  unawaited(ExportService.deleteTempExports());
  await bootstrap(localeController: localeController);
}
