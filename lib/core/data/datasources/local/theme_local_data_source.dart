import 'package:hive_ce/hive.dart';

import '../../../configs/constants/hive_box.dart';
import '../../../exceptions/exceptions.dart';

abstract interface class ThemeLocalDataSource {
  Future<void> cacheThemeMode(bool isDarkMode);
  Future<bool> getThemeMode();
}

class ThemeLocalDataSourceImpl implements ThemeLocalDataSource {
  const ThemeLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheThemeMode(bool isDarkMode) async {
    try {
      final box = hive.box(HiveBox.themeBox);

      await box.put('is_dark_mode', isDarkMode);
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<bool> getThemeMode() async {
    try {
      final box = hive.box(HiveBox.themeBox);

      return box.get('is_dark_mode', defaultValue: false);
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
