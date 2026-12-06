import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/time_utils.dart';
import '../../../domain/entities/active_trial.dart';
import 'active_trial_provider.dart';

/// Ticks once a second, recomputing remaining time from the persisted
/// stageStartedAt + stageDuration against DateTime.now(), so it self-corrects
/// after backgrounding, kill or restart.
class TrialCountdownNotifier extends Notifier<Duration> {
  bool _disposed = false;

  @override
  Duration build() {
    final ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    ref.onDispose(() {
      _disposed = true;
      ticker.cancel();
    });

    final trial = ref.read(activeTrialProvider).value;
    // A stage that expired while the app was closed completes right after build
    // finishes; a provider mustn't write to another provider during
    // initialization.
    if (_isDue(trial)) Future.microtask(_tick);

    // Returned, not assigned to `state`: assigning inside build() and then
    // returning a placeholder would show 00:00 for the first second.
    return _remainingFor(trial);
  }

  Duration _remainingFor(ActiveTrial? trial) {
    if (trial == null) return Duration.zero;
    // Timer not started: show the full duration (stageStartedAt is only a
    // placeholder).
    if (!trial.timerStarted) return trial.stageDuration;
    return TimeUtils.remaining(
      startedAt: trial.stageStartedAt,
      duration: trial.stageDuration,
    );
  }

  bool _isDue(ActiveTrial? trial) =>
      trial != null &&
      trial.timerStarted &&
      !trial.stageComplete &&
      _remainingFor(trial) == Duration.zero;

  void _tick() {
    if (_disposed) return;
    final trial = ref.read(activeTrialProvider).value;

    final next = _remainingFor(trial);
    if (next != state) state = next;

    if (_isDue(trial)) {
      // The workflow provider unlocks the next stage and fires the
      // notification; this provider only tracks time.
      ref
          .read(activeTrialProvider.notifier)
          .save(trial!.copyWith(stageComplete: true));
    }
  }
}

final trialCountdownProvider =
    NotifierProvider<TrialCountdownNotifier, Duration>(
      TrialCountdownNotifier.new,
    );
