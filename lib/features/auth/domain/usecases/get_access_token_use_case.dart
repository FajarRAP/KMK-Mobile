import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../repository/auth_repository.dart';

class GetAccessTokenUseCase implements SyncUseCase<String?, NoParams> {
  const GetAccessTokenUseCase({required this.authRepository});
  final AuthRepository authRepository;

  @override
  Either<Failure, String?> call(NoParams params) {
    return authRepository.getAccessToken();
  }
}
