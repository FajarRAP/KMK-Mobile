import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../repository/auth_repository.dart';

class LogoutUseCase {
  LogoutUseCase({required this.authRepository});

  final AuthRepository authRepository;

  Future<Either<Failure, String>> call() async {
    return await authRepository.logout();
  }
}
