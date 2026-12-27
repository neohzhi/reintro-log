import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/app/bootstrap.dart';
import 'package:reintro_log/core/services/export_service.dart';
import 'package:reintro_log/core/utils/error_reporting.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  installGlobalErrorHandlers();
  unawaited(ExportService.deleteTempExports());
  await bootstrap();
}
