import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/trial_history.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';

class HistoryEntryWithFood {
  final TrialHistoryEntry entry;
  final Food? food;

  const HistoryEntryWithFood({required this.entry, required this.food});
}

/// Raw closed-trial history, cached independently so Food Vault edits do not
/// re-query check-ins and observation tags.
final allHistoryProvider = FutureProvider<List<TrialHistoryEntry>>((ref) {
  return ref.watch(trialRepositoryProvider).getAllHistory();
});

final allHistoryWithFoodProvider = FutureProvider<List<HistoryEntryWithFood>>((
  ref,
) async {
  final entries = await ref.watch(allHistoryProvider.future);
  final foods = await ref.watch(allFoodsProvider.future);
  final foodsById = {for (final f in foods) f.id: f};

  final joined =
      entries
          .map((e) => HistoryEntryWithFood(entry: e, food: foodsById[e.foodId]))
          .toList()
        ..sort((a, b) => b.entry.endedAt.compareTo(a.entry.endedAt));
  return joined;
});
