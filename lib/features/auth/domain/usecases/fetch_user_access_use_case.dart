import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user_access_entity.dart';
import '../repository/auth_repository.dart';

class FetchUserAccessUseCase implements UseCase<UserAccessEntity, NoParams> {
  FetchUserAccessUseCase({required this.authRepository});

  final AuthRepository authRepository;

  @override
  Future<Either<Failure, UserAccessEntity>> call(NoParams params) async {
    return await authRepository.fetchUserAccess();
  }
}
