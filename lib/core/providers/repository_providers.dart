import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/food_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/repositories/trial_repository.dart';
import '../services/storage_service.dart';

// Repository providers. Each throws until app/app.dart overrides it with a
// Drift-backed implementation, which keeps feature providers testable with
// fakes.

final storageServiceProvider = Provider<StorageService>((ref) {
  throw UnimplementedError('Override storageServiceProvider at app root');
});

final trialRepositoryProvider = Provider<TrialRepository>((ref) {
  throw UnimplementedError('Override trialRepositoryProvider at app root');
});

final foodRepositoryProvider = Provider<FoodRepository>((ref) {
  throw UnimplementedError('Override foodRepositoryProvider at app root');
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  throw UnimplementedError('Override settingsRepositoryProvider at app root');
});

/// True if the local database was reset this launch (e.g. a failed migration
/// fell back to a fresh one). app.dart supplies the real value; Home shows a
/// notice once, then calls consume().
class DataRecoveryNotifier extends Notifier<bool> {
  final bool _initial;

  DataRecoveryNotifier([this._initial = false]);

  @override
  bool build() => _initial;

  void consume() => state = false;
}

final dataRecoveryOccurredProvider =
    NotifierProvider<DataRecoveryNotifier, bool>(DataRecoveryNotifier.new);
