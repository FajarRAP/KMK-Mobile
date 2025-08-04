import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../repository/auth_repository.dart';

class GetAccessCredentialsUseCase {
  final AuthRepository authRepository;

  GetAccessCredentialsUseCase({required this.authRepository});

  Future<Either<Failure, String>> call(String? accessToken) async {
    return await authRepository.getAccessCredentials(accessToken);
  }
}
