import 'food.dart';
import 'wellness_checkin.dart';

class TrialHistoryEntry {
  final String id;
  final String foodId;
  final DateTime startedAt;
  final DateTime endedAt;
  final FoodStatus outcome;
  final List<WellnessCheckIn> checkIns;

  const TrialHistoryEntry({
    required this.id,
    required this.foodId,
    required this.startedAt,
    required this.endedAt,
    required this.outcome,
    required this.checkIns,
  });
}
