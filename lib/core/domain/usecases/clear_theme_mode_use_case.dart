import 'package:dartz/dartz.dart';

import '../../error/failure.dart';
import '../../params/params.dart';
import '../../usecase/usecase.dart';
import '../repositories/theme_repository.dart';

class ClearThemeModeUseCase implements UseCase<void, NoParams> {
  const ClearThemeModeUseCase({required this.themeRepository});

  final ThemeRepository themeRepository;

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await themeRepository.clearThemeMode();
  }
}
