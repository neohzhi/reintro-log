import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/utils/error_reporting.dart';
import 'package:reintro_log/domain/entities/notification_permission_status.dart';
import 'package:timezone/timezone.dart' as tz;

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
  NotificationService({Locale Function()? resolveLocale})
    : _resolveLocale = resolveLocale ?? _defaultLocale;

  final _plugin = FlutterLocalNotificationsPlugin();
  final Locale Function() _resolveLocale;

  static Locale _defaultLocale() => const Locale('en');

  static const _stageCompleteId = 1001;
  static const _dailyReminderId = 1002;

  static const _darwinNotificationDetails = DarwinNotificationDetails(
    presentAlert: true,
    presentBanner: true,
    presentList: true,
    presentSound: true,
  );

  AndroidNotificationDetails _stageCompleteChannel() {
    final l10n = lookupSafeAppLocalizations(_resolveLocale());
    return AndroidNotificationDetails(
      'stage_complete',
      l10n.notifChannelStageName,
      channelDescription: l10n.notifChannelStageDesc,
      importance: Importance.high,
      priority: Priority.high,
    );
  }

  AndroidNotificationDetails _dailyReminderChannel() {
    final l10n = lookupSafeAppLocalizations(_resolveLocale());
    return AndroidNotificationDetails(
      'daily_checkin_reminder',
      l10n.notifChannelDailyName,
      channelDescription: l10n.notifChannelDailyDesc,
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );
  }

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

      final l10n = lookupSafeAppLocalizations(_resolveLocale());
      await _plugin.zonedSchedule(
        id: _stageCompleteId,
        title: l10n.notifStageCompleteTitle,
        body: stagePrompt.isEmpty
            ? l10n.notifStageCompleteBodyFallback
            : l10n.notifStageCompleteBody(stagePrompt),
        scheduledDate: tz.TZDateTime.from(completesAt, tz.UTC),
        notificationDetails: NotificationDetails(
          android: _stageCompleteChannel(),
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

  /// Computes the next future UTC fire time for the daily reminder while
  /// preserving [anchorTime]'s UTC clock time (hour, minute, second).
  @visibleForTesting
  static tz.TZDateTime computeDailyReminderDate({
    DateTime? anchorTime,
    DateTime? now,
  }) {
    final nowUtc = now == null
        ? tz.TZDateTime.now(tz.UTC)
        : tz.TZDateTime.from(now.toUtc(), tz.UTC);
    if (anchorTime == null) {
      return nowUtc.add(const Duration(days: 1));
    }
    final anchorUtc = anchorTime.toUtc();
    final floor = nowUtc.isAfter(anchorUtc) ? nowUtc : anchorUtc;
    var candidate = tz.TZDateTime.utc(
      floor.year,
      floor.month,
      floor.day,
      anchorUtc.hour,
      anchorUtc.minute,
      anchorUtc.second,
    );
    if (!candidate.isAfter(floor)) {
      candidate = candidate.add(const Duration(days: 1));
    }
    return candidate;
  }

  /// Starts the daily check-in nudge at the next future occurrence matching
  /// [anchorTime]'s clock time (or 24 hours from now when omitted), then
  /// repeats at the same clock time every day.
  Future<void> startDailyReminder({DateTime? anchorTime}) async {
    try {
      await _plugin.cancel(id: _dailyReminderId);

      final l10n = lookupSafeAppLocalizations(_resolveLocale());
      final scheduledDate = computeDailyReminderDate(anchorTime: anchorTime);

      await _plugin.zonedSchedule(
        id: _dailyReminderId,
        title: l10n.notifDailyReminderTitle,
        body: l10n.notifDailyReminderBody,
        scheduledDate: scheduledDate,
        notificationDetails: NotificationDetails(
          android: _dailyReminderChannel(),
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
