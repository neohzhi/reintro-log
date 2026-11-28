/// Live snapshot of the OS permission notifications depend on
/// (POST_NOTIFICATIONS on Android 13+, the alert permission on iOS).
///
/// The app deliberately does not use exact alarms: stage reminders are
/// scheduled inexactly, so there is no second permission to track.
class NotificationPermissionStatus {
  final bool notificationsEnabled;

  const NotificationPermissionStatus({required this.notificationsEnabled});

  /// Conservative default before the first real check: nothing granted, so UI
  /// never flashes an unconfirmed "enabled" state.
  static const unknown = NotificationPermissionStatus(
    notificationsEnabled: false,
  );
}
