import 'dart:io';

import 'package:dartz/dartz.dart';

import '../error/failure.dart';
import '../exceptions/exceptions.dart';

mixin RepositoryHandlerMixin {
  Future<Either<Failure, T>> handleRepositoryCall<T>(
      Future<T> Function() call) async {
    try {
      final result = await call();

      return Right(result);
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
    } on NotFoundException catch (nfe) {
      return Left(NotFoundFailure(
        code: nfe.statusCode,
      ));
    } on ServerException catch (se) {
      return Left(ServerFailure(
        message: se.message,
        code: se.statusCode,
      ));
    } on SocketException catch (se) {
      return Left(NetworkFailure(
        message: se.message,
        code: 500,
      ));
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    } catch (e) {
      return Left(Failure(
        message: e.toString(),
        code: 500,
      ));
    }
  }
}
