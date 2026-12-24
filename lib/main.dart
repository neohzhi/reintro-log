import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'app/bootstrap.dart';
import 'core/services/export_service.dart';
import 'core/utils/error_reporting.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  installGlobalErrorHandlers();
  unawaited(ExportService.deleteTempExports());
  await bootstrap();
}
