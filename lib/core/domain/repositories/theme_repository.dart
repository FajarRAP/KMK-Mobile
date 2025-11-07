import 'package:dartz/dartz.dart';

import '../../error/failure.dart';

abstract interface class ThemeRepository {
  Future<Either<Failure, void>> cacheThemeMode(bool isDarkMode);
  Future<Either<Failure, void>> clearThemeMode();
  Future<Either<Failure, bool>> getThemeMode();
}
