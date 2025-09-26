import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/user_access_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repository/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl extends AuthRepository {
  AuthRepositoryImpl({
    required this.authRemoteDatasource,
    required this.authLocalDataSource,
  });

  final AuthRemoteDataSource authRemoteDatasource;
  final AuthLocalDataSource authLocalDataSource;

  @override
  Future<Either<Failure, UserEntity>> login(LoginUseCaseParams params) async {
    try {
      // final connectivityResult = await (Connectivity().checkConnectivity());

      final result = await authRemoteDatasource.login(params);

      await authLocalDataSource.saveUser(result.user);
      await authLocalDataSource.saveAccessToken(result.accessToken);
      if (params.rememberMe) {
        await authLocalDataSource.saveRememberMe(params.rememberMe);
      }

      return Right(result.user);
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
    } on NotFoundException catch (nfe) {
      return Left(NotFoundFailure(
        message: nfe.message,
        code: nfe.statusCode,
      ));
    } on ServerException catch (se) {
      return Left(ServerFailure(
        message: se.message,
        code: se.statusCode,
      ));
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }

  @override
  Future<Either<Failure, String>> logout() async {
    try {
      await authLocalDataSource.clearAllBoxes();

      return const Right('Logout berhasil');
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
    } on NotFoundException catch (nfe) {
      return Left(NotFoundFailure(
        message: nfe.message,
        code: nfe.statusCode,
      ));
    } on ServerException catch (se) {
      return Left(ServerFailure(
        message: se.message,
        code: se.statusCode,
      ));
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }

  @override
  Future<Either<Failure, UserEntity?>> fetchUserFromLocal() async {
    try {
      final result = await authLocalDataSource.getUser();

      return Right(result);
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
    } on NotFoundException catch (nfe) {
      return Left(NotFoundFailure(
        message: nfe.message,
        code: nfe.statusCode,
      ));
    } on ServerException catch (se) {
      return Left(ServerFailure(
        message: se.message,
        code: se.statusCode,
      ));
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }

  @override
  Future<Either<Failure, UserAccessEntity>> fetchUserAccess() async {
    try {
      final result = await authRemoteDatasource.fetchUserAccess();

      return Right(result);
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
    } on NotFoundException catch (nfe) {
      return Left(NotFoundFailure(
        message: nfe.message,
        code: nfe.statusCode,
      ));
    } on ServerException catch (se) {
      return Left(ServerFailure(
        message: se.message,
        code: se.statusCode,
      ));
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }

  @override
  Future<Either<Failure, String?>> getAccessToken() async {
    try {
      final result = await authLocalDataSource.getAccessToken();

      return Right(result);
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
    } on NotFoundException catch (nfe) {
      return Left(NotFoundFailure(
        message: nfe.message,
        code: nfe.statusCode,
      ));
    } on ServerException catch (se) {
      return Left(ServerFailure(
        message: se.message,
        code: se.statusCode,
      ));
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }

  @override
  Future<Either<Failure, bool?>> getRememberMe() async {
    try {
      final result = await authLocalDataSource.getRememberMe();

      return Right(result);
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
    } on NotFoundException catch (nfe) {
      return Left(NotFoundFailure(
        message: nfe.message,
        code: nfe.statusCode,
      ));
    } on ServerException catch (se) {
      return Left(ServerFailure(
        message: se.message,
        code: se.statusCode,
      ));
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }

  // @override
  // Future<Either<Failure, String>> getAccessCredentials(
  //   String? accessToken,
  // ) async {
  //   // Check internet
  //   final List<ConnectivityResult> connectivityResult =
  //       await Connectivity().checkConnectivity();
  //   log('connectivityResult: $connectivityResult');
  //   if (connectivityResult.contains(ConnectivityResult.none)) {
  //     // No available network
  //     return const Left(Failure(message: 'No internet connection'));
  //   } else {
  //     // Available network
  //     final result = await authRemoteDatasource.getAccessCredentials(
  //       accessToken,
  //     );
  //     return result.fold(
  //       (failure) async {
  //         // Clear all boxes
  //         authLocalDataSource.clearAllBoxes();
  //         log('all boxes cleared');
  //         return Left(Failure(message: failure.message, code: failure.code));
  //       },
  //       (authResponse) async {
  //         // Check whether the login response return error or not
  //         if (authResponse.error) {
  //           return Left(
  //             Failure(message: authResponse.message!, code: authResponse.code),
  //           );
  //         } else {
  //           final accessList = authResponse.data!.first;
  //           // Save access list to local storage
  //           await authLocalDataSource.saveAcccessList(accessList);
  //           return const Right('Auth Berhasil');
  //         }
  //       },
  //     );
  //   }
  // }
  // @override
  // String? getAccessToken() {
  //   return authLocalDataSource.getAccessToken();
  // }
  // @override
  // Either<Failure, UserAccessEntity> getAccessCredentialsFromLocal() {
  //   final accessCredentialsModel = authLocalDataSource.getAccessCridentials();
  //   if (accessCredentialsModel == null) {
  //     return const Left(Failure(message: ' acess credentials null'));
  //   } else {
  //     return Right(accessCredentialsModel.toEntity());
  //   }
  // }
  // @override
  // bool? getRememberMe() {
  //   return authLocalDataSource.getRememberMe();
  // }
  // @override
  // String? getOrganizationIdFromLocal() {
  //   return authLocalDataSource.getOrganizationId();
  // }
}
