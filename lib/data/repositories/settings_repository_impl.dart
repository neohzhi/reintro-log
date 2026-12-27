import 'package:reintro_log/domain/entities/app_settings.dart';
import 'package:reintro_log/domain/repositories/settings_repository.dart';
import 'package:reintro_log/data/drift/daos/settings_dao.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsDao _dao;

  SettingsRepositoryImpl(this._dao);

  @override
  Future<AppSettings> getSettings() => _dao.getSettings();

  @override
  Future<void> saveSettings(AppSettings settings) =>
      _dao.saveSettings(settings);
}
