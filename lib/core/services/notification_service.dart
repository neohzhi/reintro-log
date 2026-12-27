import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/utils/error_reporting.dart';
import 'package:reintro_log/domain/entities/notification_permission_status.dart';

/// Schedules the app's local notifications.
///
/// - Stage-complete: one-shot, scheduled when a timed stage starts so it still
///   fires if the app is closed or killed. It is scheduled *inexactly*: Android
///   may deliver it a few minutes late (more under Doze), which is fine for a
///   food-trial reminder and means the app needs no exact-alarm permission
///   (Google Play restricts `SCHEDULE_EXACT_ALARM` to alarm and calendar apps).
/// - Daily reminder: a recurring nudge during the 5-day check-in window, the
///   stretch most likely to be forgotten.
class NotificationService {
  final _plugin = FlutterLocalNotificationsPlugin();

  static const _stageCompleteId = 1001;
  static const _dailyReminderId = 1002;

  static const _stageCompleteChannel = AndroidNotificationDetails(
    'stage_complete',
    'Stage Timer Complete',
    channelDescription: 'Notifies when a food trial stage timer finishes',
    importance: Importance.high,
    priority: Priority.high,
  );

  static const _dailyReminderChannel = AndroidNotificationDetails(
    'daily_checkin_reminder',
    'Daily Check-In Reminder',
    channelDescription:
        "A friendly daily nudge to log how you're feeling during your "
        '5-day check-in window',
    importance: Importance.defaultImportance,
    priority: Priority.defaultPriority,
  );

  static const _darwinNotificationDetails = DarwinNotificationDetails(
    presentAlert: true,
    presentBanner: true,
    presentList: true,
    presentSound: true,
  );

  Future<void> init() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
      ),
    );
  }

  /// Live read of whether the OS allows notifications. Never prompts, so it's
  /// safe in build methods and on app resume.
  Future<bool> areNotificationsEnabled() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      try {
        return await android.areNotificationsEnabled() ?? false;
      } catch (e, st) {
        reportError(e, st, source: 'notifications.areNotificationsEnabled');
        return false;
      }
    }

    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (ios != null) {
      try {
        final settings = await ios.checkPermissions();
        return settings?.isEnabled ?? false;
      } catch (e, st) {
        reportError(e, st, source: 'notifications.areNotificationsEnabled.ios');
        return false;
      }
    }

    return true;
  }

  Future<NotificationPermissionStatus> checkPermissionStatus() async {
    return NotificationPermissionStatus(
      notificationsEnabled: await areNotificationsEnabled(),
    );
  }

  Future<NotificationPermissionStatus> requestPermission() async {
    var notificationsEnabled = false;

    try {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (android != null) {
        notificationsEnabled =
            await android.requestNotificationsPermission() ?? false;
      } else {
        final ios = _plugin
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >();
        notificationsEnabled =
            await ios?.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            false;
      }
    } catch (e, st) {
      reportError(e, st, source: 'notifications.requestPermission');
    }

    return NotificationPermissionStatus(
      notificationsEnabled: notificationsEnabled,
    );
  }

  Future<void> openNotificationSettings() async {
    try {
      await _plugin.openAppNotificationSettings();
    } catch (e, st) {
      reportError(e, st, source: 'notifications.openNotificationSettings');
    }
  }

  Future<void> scheduleStageComplete({
    required DateTime completesAt,
    required String stagePrompt,
  }) async {
    try {
      await _plugin.cancel(id: _stageCompleteId);
      if (!completesAt.isAfter(DateTime.now())) return;

      await _plugin.zonedSchedule(
        id: _stageCompleteId,
        title: UiCopy.stageCompleteTitle,
        body: stagePrompt.isEmpty
            ? UiCopy.stageCompleteBodyFallback
            : UiCopy.stageCompleteBody(stagePrompt),
        scheduledDate: tz.TZDateTime.from(completesAt, tz.UTC),
        notificationDetails: const NotificationDetails(
          android: _stageCompleteChannel,
          iOS: _darwinNotificationDetails,
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    } catch (e, st) {
      reportError(e, st, source: 'notifications.scheduleStageComplete');
    }
  }

  Future<void> cancelStageComplete() async {
    try {
      await _plugin.cancel(id: _stageCompleteId);
    } catch (e, st) {
      reportError(e, st, source: 'notifications.cancelStageComplete');
    }
  }

  /// Starts the daily check-in nudge: first tomorrow, at this time of day, then
  /// at the same clock time every day.
  ///
  /// The time is counted in UTC, because the app never sets the phone's time
  /// zone (`tz.local` stays UTC). Where the clock does not change for daylight
  /// saving the nudge lands at the same local time every day; where it does, it
  /// moves by an hour twice a year. Keeping it fixed on the wall clock needs the
  /// phone's time zone name (for example from `flutter_timezone`) passed to
  /// `tz.setLocalLocation`, and a `tz.TZDateTime` built in `tz.local`.
  Future<void> startDailyReminder() async {
    try {
      await _plugin.cancel(id: _dailyReminderId);

      // First nudge tomorrow at this time of day, then every day after that.
      final scheduledDate = tz.TZDateTime.now(tz.UTC)
          .add(const Duration(days: 1));

      await _plugin.zonedSchedule(
        id: _dailyReminderId,
        title: UiCopy.dailyReminderTitle,
        body: UiCopy.dailyReminderBody,
        scheduledDate: scheduledDate,
        notificationDetails: const NotificationDetails(
          android: _dailyReminderChannel,
          iOS: _darwinNotificationDetails,
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } catch (e, st) {
      reportError(e, st, source: 'notifications.startDailyReminder');
    }
  }

  Future<void> cancelDailyReminder() async {
    try {
      await _plugin.cancel(id: _dailyReminderId);
    } catch (e, st) {
      reportError(e, st, source: 'notifications.cancelDailyReminder');
    }
  }

  Future<void> cancelAll() async {
    try {
      await _plugin.cancelAll();
    } catch (e, st) {
      reportError(e, st, source: 'notifications.cancelAll');
    }
  }
}
