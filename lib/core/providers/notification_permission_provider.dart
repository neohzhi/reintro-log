import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/domain/entities/notification_permission_status.dart';
import 'package:reintro_log/core/providers/service_providers.dart';

final notificationPermissionStatusProvider =
    FutureProvider<NotificationPermissionStatus>((ref) {
      return ref.read(notificationServiceProvider).checkPermissionStatus();
    });

final notificationPermissionRefresherProvider = Provider.autoDispose<void>((
  ref,
) {
  final observer = _PermissionRefreshObserver(
    onResumed: () => ref.invalidate(notificationPermissionStatusProvider),
  );
  WidgetsBinding.instance.addObserver(observer);
  ref.onDispose(() => WidgetsBinding.instance.removeObserver(observer));
});

class _PermissionRefreshObserver extends WidgetsBindingObserver {
  final VoidCallback onResumed;

  _PermissionRefreshObserver({required this.onResumed});

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) onResumed();
  }
}
