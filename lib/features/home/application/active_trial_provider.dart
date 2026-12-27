import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/repositories/trial_repository.dart';

/// Single source of truth for whether a trial is running and its state; Home
/// chooses between the dashboard and the empty view from it.
class ActiveTrialNotifier extends AsyncNotifier<ActiveTrial?> {
  // Not cached in a `late final`: build() can run again on the same instance
  // (e.g. after Delete All Data invalidates it), and reassigning a late final
  // throws.
  TrialRepository get _trialRepository => ref.read(trialRepositoryProvider);

  /// Serializes all active-trial mutations so concurrent writes (e.g. a timer
  /// completing right as a check-in saves) cannot overwrite each other.
  Future<void> _writeQueue = Future<void>.value();

  Future<T> _enqueue<T>(Future<T> Function() action) {
    final next = _writeQueue.then((_) => action());
    _writeQueue = next.then<void>((_) {}, onError: (_) {});
    return next;
  }

  @override
  Future<ActiveTrial?> build() async {
    return _trialRepository.getActiveTrial();
  }

  Future<void> save(ActiveTrial trial) => _enqueue(() async {
    await _trialRepository.saveActiveTrial(trial);
    if (ref.mounted) state = AsyncData(trial);
  });

  /// Marks [expectedStage] complete without rewriting `check_ins`. Returns
  /// `true` if the active trial row was updated.
  Future<bool> markStageComplete(TrialStage expectedStage) =>
      _enqueue(() async {
        final updated = await _trialRepository.markStageComplete(expectedStage);
        if (updated && ref.mounted) {
          final current = state.value;
          if (current != null &&
              current.stage == expectedStage &&
              !current.stageComplete) {
            state = AsyncData(current.copyWith(stageComplete: true));
          }
        }
        return updated;
      });

  Future<void> clear() => _enqueue(() async {
    await _trialRepository.clearActiveTrial();
    if (ref.mounted) state = const AsyncData(null);
  });

  /// Updates in-memory state after an atomic transaction already cleared the
  /// database slot (e.g. `endTrial`).
  void markCleared() {
    if (ref.mounted) state = const AsyncData(null);
  }
}

final activeTrialProvider =
    AsyncNotifierProvider<ActiveTrialNotifier, ActiveTrial?>(
      ActiveTrialNotifier.new,
    );
