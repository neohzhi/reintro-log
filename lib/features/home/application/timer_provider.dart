import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/core/utils/error_reporting.dart';
import 'package:reintro_log/core/utils/time_utils.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';

typedef _TimingSnapshot = ({
  TrialStage stage,
  DateTime stageStartedAt,
  Duration stageDuration,
  bool timerStarted,
  bool stageComplete,
});

/// Ticks once a second only while a stage timer is actively running,
/// recomputing remaining time from persisted stageStartedAt + stageDuration
/// against DateTime.now() so it self-corrects after backgrounding or restart.
class TrialCountdownNotifier extends Notifier<Duration> {
  @override
  Duration build() {
    final timing = ref.watch(
      activeTrialProvider.select<_TimingSnapshot?>((asyncTrial) {
        final t = asyncTrial.value;
        if (t == null) return null;
        return (
          stage: t.stage,
          stageStartedAt: t.stageStartedAt,
          stageDuration: t.stageDuration,
          timerStarted: t.timerStarted,
          stageComplete: t.stageComplete,
        );
      }),
    );

    final isRunning =
        timing != null && timing.timerStarted && !timing.stageComplete;
    final initial = _remainingFor(timing);

    if (isRunning) {
      var disposed = false;
      var completing = false;

      Future<void> tick() async {
        if (disposed || !ref.mounted) return;
        final next = _remainingFor(timing);
        if (next != state) state = next;
        if (next == Duration.zero && !completing) {
          completing = true;
          try {
            await ref
                .read(activeTrialProvider.notifier)
                .markStageComplete(timing.stage);
          } catch (e, st) {
            reportError(e, st, source: 'timer.markStageComplete');
          } finally {
            completing = false;
          }
        }
      }

      final ticker = Timer.periodic(const Duration(seconds: 1), (_) => tick());
      ref.onDispose(() {
        disposed = true;
        ticker.cancel();
      });

      // A stage that expired while the app was closed completes right after
      // build finishes; a provider mustn't write to another provider during
      // initialization.
      if (initial == Duration.zero) Future.microtask(tick);
    }

    // Returned, not assigned to `state`: assigning inside build() and then
    // returning a placeholder would show 00:00 for the first second.
    return initial;
  }

  Duration _remainingFor(_TimingSnapshot? timing) {
    if (timing == null) return Duration.zero;
    // Timer not started: show the full duration (stageStartedAt is only a
    // placeholder).
    if (!timing.timerStarted) return timing.stageDuration;
    return TimeUtils.remaining(
      startedAt: timing.stageStartedAt,
      duration: timing.stageDuration,
    );
  }
}

final trialCountdownProvider =
    NotifierProvider.autoDispose<TrialCountdownNotifier, Duration>(
      TrialCountdownNotifier.new,
    );
