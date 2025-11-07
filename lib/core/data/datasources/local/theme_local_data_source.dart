import 'package:hive_ce/hive.dart';

import '../../../configs/constants/hive_box.dart';
import '../../../mixins/local_data_source_mixin.dart';

abstract interface class ThemeLocalDataSource {
  Future<void> cacheThemeMode(bool isDarkMode);
  Future<void> clearThemeMode();
  Future<bool> getThemeMode();
}

class ThemeLocalDataSourceImpl
    with LocalDataSourceMixin
    implements ThemeLocalDataSource {
  const ThemeLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheThemeMode(bool isDarkMode) async {
    return await handleLocalDataSourceCall(() async {
      final box = hive.box(HiveBox.themeBox);

      await box.put('is_dark_mode', isDarkMode);
    });
  }

  @override
  Future<void> clearThemeMode() async {
    return await handleLocalDataSourceCall(() async {
      final box = hive.box(HiveBox.themeBox);

      await box.delete('is_dark_mode');
    });
  }

  @override
  Future<bool> getThemeMode() async {
    return await handleLocalDataSourceCall(() async {
      final box = hive.box(HiveBox.themeBox);

      return box.get('is_dark_mode', defaultValue: false);
    });
  }
}
