import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/app_settings.dart';

class SettingsRepository {
  SettingsRepository(this._database);

  final AppDatabase _database;

  Stream<List<AppSettingRow>> watchSettings() {
    return _database.select(_database.appSettings).watch();
  }

  Future<List<AppSettingRow>> findSettings() {
    return _database.select(_database.appSettings).get();
  }

  Future<AppSettingRow?> findSetting(String key) {
    return (_database.select(
      _database.appSettings,
    )..where((AppSettings s) => s.key.equals(key))).getSingleOrNull();
  }

  Future<void> writeSetting(String key, String value) {
    return _database
        .into(_database.appSettings)
        .insert(
          AppSettingsCompanion.insert(
            key: key,
            value: value,
            updatedAt: DateTime.now().toIso8601String(),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  Future<void> deleteSetting(String key) {
    return (_database.delete(
      _database.appSettings,
    )..where((AppSettings s) => s.key.equals(key))).go();
  }
}
