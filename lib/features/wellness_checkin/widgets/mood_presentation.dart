import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/domain/entities/wellness_checkin.dart';

/// Icons for [CheckInMood], kept out of the domain entity so `domain/` doesn't
/// depend on Flutter's icon set. Text labels live in `DisplayFormat.moodLabel`.
extension CheckInMoodIcon on CheckInMood {
  IconData get icon => switch (this) {
    CheckInMood.good => Icons.sentiment_satisfied_alt,
    CheckInMood.notSure => Icons.sentiment_neutral,
    CheckInMood.bad => Icons.sentiment_dissatisfied,
  };
}
