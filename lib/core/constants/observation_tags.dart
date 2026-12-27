import 'package:reintro_log/domain/entities/wellness_checkin.dart';

/// Observation tags for check-ins. Deliberately non-medical wording (see
/// UiCopy's forbidden words).
class ObservationTags {
  static const all = [
    'Low Energy',
    'Brain Fog',
    'Digestive Discomfort',
    'Joint Discomfort',
    'Skin Reaction',
    'Sleep Disruption',
    'Mood Change',
    'Headache',
  ];

  static List<String> primaryFor(CheckInMood mood) {
    switch (mood) {
      case CheckInMood.bad:
        return const [
          'Digestive Discomfort',
          'Skin Reaction',
          'Joint Discomfort',
          'Headache',
        ];
      case CheckInMood.notSure:
        return const [
          'Low Energy',
          'Brain Fog',
          'Mood Change',
          'Sleep Disruption',
        ];
      case CheckInMood.good:
        // Callers skip the tag grid for "Felt Good"; returning everything is
        // only a safe fallback.
        return all;
    }
  }

  static List<String> secondaryFor(CheckInMood mood) {
    final primary = primaryFor(mood);
    return all.where((tag) => !primary.contains(tag)).toList();
  }
}
