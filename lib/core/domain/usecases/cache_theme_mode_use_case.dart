import 'package:dartz/dartz.dart';

import '../../error/failure.dart';
import '../../usecase/usecase.dart';
import '../repositories/theme_repository.dart';

class CacheThemeModeUseCase implements UseCase<void, bool> {
  const CacheThemeModeUseCase({required this.themeRepository});

  final ThemeRepository themeRepository;

  @override
  Future<Either<Failure, void>> call(bool params) async {
    return await themeRepository.cacheThemeMode(params);
  }
}
