import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/features/auth/domain/entities/access_credentials_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> login(LoginParams params);
  Future<Either<Failure, String>> logout();
  Future<Either<Failure, String>> getAccessCredentials(String? accessToken);
  Either<Failure, AccessCredentialsEntity> getAccessCredentialsFromLocal();
  bool? getRememberMe();
  String? getAccessToken();
  String? getOrganizationIdFromLocal();
}
