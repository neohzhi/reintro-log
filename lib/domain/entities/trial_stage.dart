/// Ordered stages of a food trial. "Try a normal serving" and the 5-day
/// observation window are one phase, merged into [fiveDayObservation].
enum TrialStage {
  halfTeaspoon,
  oneTeaspoon,
  oneAndHalfTeaspoon,
  fiveDayObservation,
  complete,
}

extension TrialStageCopy on TrialStage {
  String get prompt {
    switch (this) {
      case TrialStage.halfTeaspoon:
        return 'Try ½ teaspoon';
      case TrialStage.oneTeaspoon:
        return 'Try 1 teaspoon';
      case TrialStage.oneAndHalfTeaspoon:
        return 'Try 1½ teaspoons';
      case TrialStage.fiveDayObservation:
        return 'Try a normal serving';
      case TrialStage.complete:
        return 'Food Trial Complete';
    }
  }

  /// Compact label for grouped check-in headers (e.g. "Stage 1: ½ Teaspoon");
  /// [prompt] is phrased as an instruction.
  String get shortLabel {
    switch (this) {
      case TrialStage.halfTeaspoon:
        return '½ Teaspoon';
      case TrialStage.oneTeaspoon:
        return '1 Teaspoon';
      case TrialStage.oneAndHalfTeaspoon:
        return '1½ Teaspoons';
      case TrialStage.fiveDayObservation:
        return 'Normal Serving';
      case TrialStage.complete:
        return 'Trial Complete';
    }
  }

  int get ordinal => TrialStage.values.indexOf(this) + 1;

  String get buttonLabel {
    switch (this) {
      case TrialStage.halfTeaspoon:
      case TrialStage.oneTeaspoon:
        return 'Start 15 Minute Timer';
      case TrialStage.oneAndHalfTeaspoon:
        return 'Start 2 Hour Timer';
      case TrialStage.fiveDayObservation:
        return 'Start 5 Day Timer';
      case TrialStage.complete:
        return '';
    }
  }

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
