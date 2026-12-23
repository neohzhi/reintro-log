import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/repositories/food_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/repositories/trial_repository.dart';
import '../services/export_service.dart' show TransactionRunner;
import '../services/storage_service.dart';

// Repository providers. Each throws until app/app.dart overrides it with a
// Drift-backed implementation, which keeps feature providers testable with
// fakes.

final storageServiceProvider = Provider<StorageService>((ref) {
  throw UnimplementedError('Override storageServiceProvider at app root');
});

/// Runs a multi-step repository mutation atomically. Overridden in app.dart
/// with `StorageService.runInTransaction`; defaults to running inline so unit
/// tests with fake repositories work without a Drift database.
final transactionRunnerProvider = Provider<TransactionRunner>(
  (ref) =>
      <T>(Future<T> Function() action) => action(),
);

final trialRepositoryProvider = Provider<TrialRepository>((ref) {
  throw UnimplementedError('Override trialRepositoryProvider at app root');
});

final foodRepositoryProvider = Provider<FoodRepository>((ref) {
  throw UnimplementedError('Override foodRepositoryProvider at app root');
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  throw UnimplementedError('Override settingsRepositoryProvider at app root');
});
