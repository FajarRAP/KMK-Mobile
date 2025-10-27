import 'package:dartz/dartz.dart';

import '../../domain/repositories/theme_repository.dart';
import '../../error/failure.dart';
import '../../exceptions/exceptions.dart';
import '../datasources/local/theme_local_data_source.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  const ThemeRepositoryImpl({required this.themeLocalDataSource});

  final ThemeLocalDataSource themeLocalDataSource;

  @override
  Future<Either<Failure, void>> cacheThemeMode(bool isDarkMode) async {
    try {
      final result = await themeLocalDataSource.cacheThemeMode(isDarkMode);

      return Right(result);
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
    }
  }

  @override
  Future<Either<Failure, bool>> getThemeMode() async {
    try {
      final result = await themeLocalDataSource.getThemeMode();

      return Right(result);
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
    }
  }
}
