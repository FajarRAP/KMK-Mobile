import 'package:dartz/dartz.dart';

import '../../domain/repositories/theme_repository.dart';
import '../../error/failure.dart';
import '../../mixins/repository_handler_mixin.dart';
import '../datasources/local/theme_local_data_source.dart';

class ThemeRepositoryImpl
    with RepositoryHandlerMixin
    implements ThemeRepository {
  const ThemeRepositoryImpl({required this.themeLocalDataSource});

  final ThemeLocalDataSource themeLocalDataSource;

  @override
  Future<Either<Failure, void>> cacheThemeMode(bool isDarkMode) async {
    return await handleRepositoryCall(() async {
      return await themeLocalDataSource.cacheThemeMode(isDarkMode);
    });
  }

  @override
  Future<Either<Failure, void>> clearThemeMode() async {
    return await handleRepositoryCall(() async {
      return await themeLocalDataSource.clearThemeMode();
    });
  }

  @override
  Future<Either<Failure, bool>> getThemeMode() async {
    return await handleRepositoryCall(() async {
      return await themeLocalDataSource.getThemeMode();
    });
  }
}
