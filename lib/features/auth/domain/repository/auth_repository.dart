import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/user_access_entity.dart';
import '../entities/user_entity.dart';
import '../usecases/login_usecase.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login(LoginUseCaseParams params);
  Future<Either<Failure, String>> logout();
  Future<Either<Failure, UserAccessEntity>> fetchUserAccess();
  Future<Either<Failure, UserEntity?>> fetchUserFromLocal();
  Future<Either<Failure, bool?>> getRememberMe();
  Future<Either<Failure, String?>> getAccessToken();
}
