import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/export_service.dart';
import '../services/notification_service.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  throw UnimplementedError('Override notificationServiceProvider at app root');
});

final exportServiceProvider = Provider<ExportService>((ref) {
  throw UnimplementedError('Override exportServiceProvider at app root');
});
