import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user_entity.dart';
import '../repository/auth_repository.dart';

class GetUserFromLocalUseCase implements UseCase<UserEntity?, NoParams> {
  const GetUserFromLocalUseCase({required this.authRepository});

  final AuthRepository authRepository;
  @override
  Future<Either<Failure, UserEntity?>> call(NoParams params) async {
    return await authRepository.fetchUserFromLocal();
  }
}
