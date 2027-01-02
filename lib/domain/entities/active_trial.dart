import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';

/// The single trial that may be in progress at a time.
///
/// Only [stageStartedAt] and [stageDuration] are persisted for timing, so
/// remaining time is always recomputed from wall-clock time and can't drift
/// after a restart.
class ActiveTrial {
  final String foodId;
  final DateTime trialStartedAt;
  final TrialStage stage;
  final DateTime stageStartedAt;
  final Duration stageDuration;
  final bool stageComplete;

  /// Whether the current stage's timer has been started. Stages with
  /// [TrialStage.requiresManualStart] begin false; [stageStartedAt] is only a
  /// placeholder until it flips.
  final bool timerStarted;

  final DateTime? fiveDayWindowStartedAt;
  final List<WellnessCheckIn> checkIns;

  const ActiveTrial({
    required this.foodId,
    required this.trialStartedAt,
    required this.stage,
    required this.stageStartedAt,
    required this.stageDuration,
    required this.stageComplete,
    required this.timerStarted,
    this.fiveDayWindowStartedAt,
    this.checkIns = const [],
  });

  DateTime get stageEndsAt => stageStartedAt.add(stageDuration);

  Duration remaining(DateTime now) {
    final r = stageEndsAt.difference(now);
    return r.isNegative ? Duration.zero : r;
  }

  bool isElapsed(DateTime now) => remaining(now) == Duration.zero;

  /// Check-ins from the current stage only, newest first. [checkIns]
  /// accumulates across stages, and ordering is by timestamp, not append order.
  List<WellnessCheckIn> get currentStageCheckIns {
    final matches = checkIns.where((c) => c.stage == stage).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return matches;
  }

  /// Distinct earlier stages (in ascending stage order) that have a
  /// "Felt Bad" check-in during this active trial.
  List<TrialStage> get earlierBadReactionStages {
    final earlier = <TrialStage>{};
    for (final c in checkIns) {
      if (c.mood == CheckInMood.bad &&
          c.stage != null &&
          c.stage!.ordinal < stage.ordinal) {
        earlier.add(c.stage!);
      }
    }
    return [
      for (final s in TrialStage.values)
        if (earlier.contains(s)) s,
    ];
  }

  ActiveTrial copyWith({
    TrialStage? stage,
    DateTime? stageStartedAt,
    Duration? stageDuration,
    bool? stageComplete,
    bool? timerStarted,
    DateTime? fiveDayWindowStartedAt,
    List<WellnessCheckIn>? checkIns,
  }) => ActiveTrial(
    foodId: foodId,
    trialStartedAt: trialStartedAt,
    stage: stage ?? this.stage,
    stageStartedAt: stageStartedAt ?? this.stageStartedAt,
    stageDuration: stageDuration ?? this.stageDuration,
    stageComplete: stageComplete ?? this.stageComplete,
    timerStarted: timerStarted ?? this.timerStarted,
    fiveDayWindowStartedAt:
        fiveDayWindowStartedAt ?? this.fiveDayWindowStartedAt,
    checkIns: checkIns ?? this.checkIns,
  );
}
