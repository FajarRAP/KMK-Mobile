import 'package:dartz/dartz.dart';
import '../repository/auth_repository.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';

class GetRememberMeUseCase implements UseCase<bool?, NoParams> {
  const GetRememberMeUseCase({required this.authRepository});

  final AuthRepository authRepository;

  @override
  Future<Either<Failure, bool?>> call(NoParams params) async {
    return await authRepository.getRememberMe();
  }
}
