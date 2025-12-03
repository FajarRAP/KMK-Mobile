import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/user_entity.dart';
import '../repository/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase({required this.authRepository});

  final AuthRepository authRepository;

  Future<Either<Failure, UserEntity>> call(LoginUseCaseParams params) async {
    return await authRepository.login(params);
  }
}

class LoginUseCaseParams {
  const LoginUseCaseParams({
    required this.userId,
    required this.password,
    required this.rememberMe,
  });

  final String userId;
  final String password;
  final bool rememberMe;
}
