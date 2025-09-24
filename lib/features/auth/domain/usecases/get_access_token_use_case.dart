import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../repository/auth_repository.dart';

class GetAccessTokenUseCase implements UseCase<String?, NoParams> {
  const GetAccessTokenUseCase({required this.authRepository});
  final AuthRepository authRepository;

  @override
  Future<Either<Failure, String?>> call(NoParams params) async {
    return await authRepository.getAccessToken();
  }
}
