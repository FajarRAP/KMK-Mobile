import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/repositories/customer_promise_repository.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
import '../datasources/customer_promise_remote_data_source.dart';

class CustomerPromiseRepositoryImpl extends CustomerPromiseRepository {
  CustomerPromiseRepositoryImpl(
      {required this.customerPromiseRemoteDataSource});

  final CustomerPromiseRemoteDataSource customerPromiseRemoteDataSource;

  @override
  Future<Either<Failure, List<FirstTimeThroughEntity>>> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params) async {
    try {
      final result =
          await customerPromiseRemoteDataSource.fetchFirstTimeThrough(params);

      return Right(result);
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
}
