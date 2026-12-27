import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/core/widgets/dialog_action_button_style.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';

class PastTrialSummaryDialog extends StatelessWidget {
  final Food food;
  final TrialHistoryEntry mostRecentEntry;

  const PastTrialSummaryDialog({
    super.key,
    required this.food,
    required this.mostRecentEntry,
  });

  static Future<bool> show(
    BuildContext context, {
    required Food food,
    required TrialHistoryEntry mostRecentEntry,
  }) async {
    final proceed = await showDialog<bool>(
      context: context,
      builder: (context) =>
          PastTrialSummaryDialog(food: food, mostRecentEntry: mostRecentEntry),
    );
    return proceed ?? false;
  }

  static Future<bool> maybeShow(
    BuildContext context, {
    required WidgetRef ref,
    required Food food,
  }) async {
    final pastEntries = await ref.read(foodHistoryProvider(food.id).future);
    if (pastEntries.isEmpty) return true;

    final sortedEntries = [...pastEntries]
      ..sort((a, b) => b.endedAt.compareTo(a.endedAt));
    if (!context.mounted) return false;
    return show(context, food: food, mostRecentEntry: sortedEntries.first);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Past Trial on This Food'),
      content: Text(summarize(food.name, mostRecentEntry)),
      actionsPadding: compactDialogActionsPadding,
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: compactDialogFilledButtonStyle(context),
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Start New Trial'),
        ),
      ],
    );
  }

  static String summarize(String foodName, TrialHistoryEntry entry) {
    if (entry.outcome == FoodStatus.successful) {
      return 'You previously completed a trial on $foodName with no '
          'concerns noted.';
    }

    final tag = _mostCommonTag(entry.checkIns);
    if (tag != null) {
      // Wording works for both nouns and adjectives.
      return 'You previously ended a trial on $foodName. Your most '
          'common observation was "$tag".';
    }

    return 'You previously ended a trial on $foodName that needed '
        'a closer look.';
  }

  static String? _mostCommonTag(List<WellnessCheckIn> checkIns) {
    final counts = <String, int>{};
    for (final checkIn in checkIns) {
      for (final tag in checkIn.observationTags) {
        counts[tag] = (counts[tag] ?? 0) + 1;
      }
    }
    if (counts.isEmpty) return null;

    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.first.key;
  }
}
