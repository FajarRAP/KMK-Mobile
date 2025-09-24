import 'package:dartz/dartz.dart';
import '../repository/auth_repository.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';

class GetRememberMeUseCase implements SyncUseCase<bool?, NoParams> {
  const GetRememberMeUseCase({required this.authRepository});

  final AuthRepository authRepository;

  @override
  Either<Failure, bool?> call(NoParams params) {
    return authRepository.getRememberMe();
  }
}
