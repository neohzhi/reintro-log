/// Ordered stages of a food trial. "Try a normal serving" and the 5-day
/// observation window are one phase, merged into [fiveDayObservation].
enum TrialStage {
  halfTeaspoon,
  oneTeaspoon,
  oneAndHalfTeaspoon,
  fiveDayObservation,
  complete,
}

extension TrialStageRules on TrialStage {
  int get ordinal => TrialStage.values.indexOf(this) + 1;

  /// Real-world duration; Developer Mode overrides it when stages are created.
  Duration get defaultDuration {
    switch (this) {
      case TrialStage.halfTeaspoon:
      case TrialStage.oneTeaspoon:
        return const Duration(minutes: 15);
      case TrialStage.oneAndHalfTeaspoon:
        return const Duration(hours: 2);
      case TrialStage.fiveDayObservation:
        return const Duration(days: 5);
      case TrialStage.complete:
        return Duration.zero;
    }
  }

  /// Whether the timer needs an explicit "Start Timer" tap, so it never appears
  /// to run before the person has eaten. False only for [complete].
  bool get requiresManualStart {
    switch (this) {
      case TrialStage.halfTeaspoon:
      case TrialStage.oneTeaspoon:
      case TrialStage.oneAndHalfTeaspoon:
      case TrialStage.fiveDayObservation:
        return true;
      case TrialStage.complete:
        return false;
    }
  }

  TrialStage? get next {
    const order = TrialStage.values;
    final i = order.indexOf(this);
    return i + 1 < order.length ? order[i + 1] : null;
  }
}
