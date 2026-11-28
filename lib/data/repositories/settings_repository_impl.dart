import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../drift/daos/settings_dao.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsDao _dao;

  SettingsRepositoryImpl(this._dao);

  @override
  Future<AppSettings> getSettings() => _dao.getSettings();

  @override
  Future<void> saveSettings(AppSettings settings) =>
      _dao.saveSettings(settings);
}
