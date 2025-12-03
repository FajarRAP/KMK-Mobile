import 'package:dartz/dartz.dart';

import '../../error/failure.dart';
import '../../params/params.dart';
import '../../usecase/usecase.dart';
import '../repositories/theme_repository.dart';

class GetThemeModeUseCase implements UseCase<bool, NoParams> {
  const GetThemeModeUseCase({required this.themeRepository});

  final ThemeRepository themeRepository;

  @override
  Future<Either<Failure, bool>> call(NoParams params) async {
    return await themeRepository.getThemeMode();
  }
}
