import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/repository_providers.dart';
import '../../../domain/entities/active_trial.dart';
import '../../../domain/repositories/trial_repository.dart';

/// Single source of truth for whether a trial is running and its state; Home
/// chooses between the dashboard and the empty view from it.
class ActiveTrialNotifier extends AsyncNotifier<ActiveTrial?> {
  // Not cached in a `late final`: build() can run again on the same instance
  // (e.g. after Delete All Data invalidates it), and reassigning a late final
  // throws.
  TrialRepository get _trialRepository => ref.read(trialRepositoryProvider);

  @override
  Future<ActiveTrial?> build() async {
    return _trialRepository.getActiveTrial();
  }

  Future<void> refresh() async {
    state = AsyncData(await _trialRepository.getActiveTrial());
  }

  Future<void> save(ActiveTrial trial) async {
    await _trialRepository.saveActiveTrial(trial);
    state = AsyncData(trial);
  }

  Future<void> clear() async {
    await _trialRepository.clearActiveTrial();
    state = const AsyncData(null);
  }
}

final activeTrialProvider =
    AsyncNotifierProvider<ActiveTrialNotifier, ActiveTrial?>(
      ActiveTrialNotifier.new,
    );
