import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/core/constants/ui_copy.dart';

/// Shared date and enum-label formatting so every screen shows trial dates,
/// timestamps, outcomes and moods the same way.
class DisplayFormat {
  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// e.g. "Jun 15, 2026". Always includes the year, since the same food can be
  /// tried in different years.
  static String date(DateTime d) =>
      '${_months[d.month - 1]} ${d.day}, ${d.year}';

  /// e.g. "Jun 15, 2026 · 3:45 PM".
  static String dateTime(DateTime d) {
    final hour12 = d.hour % 12 == 0 ? 12 : d.hour % 12;
    final period = d.hour >= 12 ? 'PM' : 'AM';
    final minute = d.minute.toString().padLeft(2, '0');
    return '${date(d)} · $hour12:$minute $period';
  }

  /// A closed trial's outcome label (Food Vault, History, CSV); the one place
  /// its wording lives.
  static String outcomeLabel(FoodStatus status) => switch (status) {
    FoodStatus.successful => 'Successful',
    FoodStatus.needsReview => 'Needs Review',
    FoodStatus.untested => 'Untested',
  };

  /// A check-in's mood label. [endedTrial] wins over [mood]: the check-in that
  /// ended the trial reads "End Trial".
  static String moodLabel(CheckInMood mood, {bool endedTrial = false}) {
    if (endedTrial) return 'End Trial';
    return switch (mood) {
      CheckInMood.good => UiCopy.checkInGoodLabel,
      CheckInMood.notSure => UiCopy.checkInNotSureLabel,
      CheckInMood.bad => UiCopy.checkInBadLabel,
    };
  }
}
