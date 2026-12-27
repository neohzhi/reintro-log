import 'package:reintro_log/domain/entities/trial_stage.dart';

enum CheckInMood { good, notSure, bad }

extension CheckInMoodRules on CheckInMood {
  /// Whether this mood has anything to observe, rate or time. "Felt Good" has
  /// nothing to report, so tags, intensity and timing are shown and saved only
  /// when this is true.
  bool get hasReactionDetails => this != CheckInMood.good;
}

/// How long after eating a check-in's observations were noticed, as a bucket
/// since people estimate rather than time it.
enum TimeAfterEating {
  under30Min,
  thirtyTo60Min,
  oneToTwoHours,
  twoToFourHours,
  fourToEightHours,
  overEightHours,
}

extension TimeAfterEatingCopy on TimeAfterEating {
  String get chipLabel => switch (this) {
    TimeAfterEating.under30Min => '< 30 min',
    TimeAfterEating.thirtyTo60Min => '30–60 min',
    TimeAfterEating.oneToTwoHours => '1–2 hrs',
    TimeAfterEating.twoToFourHours => '2–4 hrs',
    TimeAfterEating.fourToEightHours => '4–8 hrs',
    TimeAfterEating.overEightHours => '8+ hrs',
  };

  String get displayLabel => '$chipLabel after eating';
}

class WellnessCheckIn {
  /// Longest personal note, in characters. Keeps notes from bloating the
  /// database, backups, CSV cells (spreadsheets cap a cell at 32,767
  /// characters) and timeline cards.
  static const int maxNoteLength = 1000;

  /// Canonical form of a note about to be stored: trimmed, empty → null,
  /// clipped to [maxNoteLength]. Backstop for text that bypassed the field's
  /// limit.
  static String? normalizeNote(String? raw) {
    final trimmed = raw?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    if (trimmed.runes.length <= maxNoteLength) return trimmed;
    return String.fromCharCodes(trimmed.runes.take(maxNoteLength)).trimRight();
  }

  final String id;
  final DateTime timestamp;
  final CheckInMood mood;
  final List<String> observationTags;
  final String? note;

  /// Personal rating from 1 (mild) to 5 (intense); null if not rated.
  /// Non-clinical by design (see ui_copy.dart's forbidden words).
  final int? intensity;

  final TimeAfterEating? timeAfterEating;

  /// Trial stage this check-in was logged in, used to group the timeline.
  /// Nullable only as a storage fail-safe for unrecognized stage values (see
  /// `CheckIns.stage`).
  final TrialStage? stage;

  /// True when this check-in ended the trial ("End Trial Now" from the Felt Bad
  /// prompt); the timeline shows "End Trial" instead of a mood.
  final bool endedTrial;

  const WellnessCheckIn({
    required this.id,
    required this.timestamp,
    required this.mood,
    this.observationTags = const [],
    this.note,
    this.intensity,
    this.timeAfterEating,
    this.stage,
    this.endedTrial = false,
  });
}
