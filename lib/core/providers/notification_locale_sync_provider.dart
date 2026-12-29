import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reintro_log/core/l10n/locale_controller.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Reschedules active-trial notifications whenever the resolved app locale
/// changes (in-app selection, live OS locale change on System Default, or cold
/// boot after an OS language change), coalescing rapid changes so cancel and
/// schedule calls never interleave.
final notificationLocaleSyncProvider = Provider<void>((ref) {
  final controller = ref.watch(localeControllerProvider);
  var lastResolved = controller.resolvedLocale;
  var syncing = false;
  var needsResync = false;

  Future<void> runSync() async {
    if (syncing) {
      needsResync = true;
      return;
    }
    syncing = true;
    try {
      do {
        needsResync = false;
        if (!ref.mounted) return;
        final targetLocale = controller.resolvedLocale;
        try {
          await ref
              .read(trialWorkflowProvider.notifier)
              .rescheduleActiveTrialNotifications();
          if (!ref.mounted) return;
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(
            kNotifLocalePrefsKey,
            targetLocale.toLanguageTag(),
          );
        } catch (_) {
          // Best-effort: notification/prefs errors must not disrupt the UI.
        }
      } while (needsResync && ref.mounted);
    } finally {
      syncing = false;
    }
  }

  void onLocaleChanged() {
    final nextResolved = controller.resolvedLocale;
    if (nextResolved == lastResolved) return;
    lastResolved = nextResolved;
    unawaited(runSync());
  }

  controller.addListener(onLocaleChanged);
  ref.onDispose(() => controller.removeListener(onLocaleChanged));

  // Catch OS language changes that happened while the app was terminated.
  unawaited(() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!ref.mounted) return;
      final stored = tryParseStoredLocale(prefs.get(kNotifLocalePrefsKey));
      if (stored != controller.resolvedLocale) {
        await runSync();
      }
    } catch (_) {
      // Ignore storage read failures at startup.
    }
  }());
});
