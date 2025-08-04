import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/auth/domain/entities/access_credentials_entity.dart';
import 'package:kmk/features/auth/domain/repository/auth_repository.dart';

class GetAccessCredentialsFromLocalUseCase {
  final AuthRepository authRepository;

  GetAccessCredentialsFromLocalUseCase({required this.authRepository});

  Either<Failure, AccessCredentialsEntity> call() {
    return authRepository.getAccessCredentialsFromLocal();
  }
}
