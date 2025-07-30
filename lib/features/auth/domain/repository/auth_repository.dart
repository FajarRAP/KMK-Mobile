import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/core/params/params.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> login(LoginParams params);
  Future<Either<Failure, String>> logout();
  Future<Either<Failure, String>> getAccessCredentials();
}
