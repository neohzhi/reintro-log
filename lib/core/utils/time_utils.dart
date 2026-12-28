import 'package:reintro_log/l10n/app_localizations.dart';

/// Never trust a stored countdown: recompute from the persisted start timestamp
/// and duration so results stay correct after backgrounding, kill or restart.
class TimeUtils {
  static Duration remaining({
    required DateTime startedAt,
    required Duration duration,
    DateTime? now,
  }) {
    final effectiveNow = now ?? DateTime.now();
    final endsAt = startedAt.add(duration);
    final diff = endsAt.difference(effectiveNow);
    return diff.isNegative ? Duration.zero : diff;
  }

  static bool isElapsed({
    required DateTime startedAt,
    required Duration duration,
    DateTime? now,
  }) =>
      remaining(startedAt: startedAt, duration: duration, now: now) ==
      Duration.zero;

  static String formatCountdown(Duration d) {
    if (d.inDays >= 1) {
      return '${d.inDays}d ${d.inHours % 24}h';
    }
    if (d.inHours >= 1) {
      final m = d.inMinutes % 60;
      return '${d.inHours}h ${m}m';
    }
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  /// Localized compact countdown formatter using ARB unit templates.
  static String formatLocalizedCountdown(Duration d, AppLocalizations l10n) {
    if (d.inDays >= 1) {
      return l10n.countdownDaysHours(d.inDays, d.inHours % 24);
    }
    if (d.inHours >= 1) {
      return l10n.countdownHoursMinutes(d.inHours, d.inMinutes % 60);
    }
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
