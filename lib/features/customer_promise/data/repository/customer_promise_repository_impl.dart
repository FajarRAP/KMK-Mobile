import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/entities/sustainability_detail_entity.dart';
import '../../domain/entities/sustainability_entity.dart';
import '../../domain/repositories/customer_promise_repository.dart';
import '../../domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
import '../../domain/usecases/fetch_sustainability_detail_use_case.dart';
import '../../domain/usecases/fetch_sustainability_use_case.dart';
import '../datasources/customer_promise_remote_data_source.dart';

class CustomerPromiseRepositoryImpl implements CustomerPromiseRepository {
  const CustomerPromiseRepositoryImpl(
      {required this.customerPromiseRemoteDataSource});

  final CustomerPromiseRemoteDataSource customerPromiseRemoteDataSource;

  @override
  Future<Either<Failure, FirstTimeThroughEntity>> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params) async {
    try {
      final result =
          await customerPromiseRemoteDataSource.fetchFirstTimeThrough(params);

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(NotFoundFailure(
        message: ne.message,
        code: ne.statusCode,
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
    }
  }

  @override
  Future<Either<Failure, List<FirstTimeThroughCategoryEntity>>>
      fetchFirstTimeThroughCategories(
          FetchFirstTimeThroughCategoriesUseCaseParams params) async {
    try {
      final result = await customerPromiseRemoteDataSource
          .fetchFirstTimeThroughCategories(params);

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(NotFoundFailure(
        message: ne.message,
        code: ne.statusCode,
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
    }
  }

  @override
  Future<Either<Failure, SustainabilityEntity>> fetchSustainability(
      FetchSustainabilityUseCaseParams params) async {
    try {
      final result =
          await customerPromiseRemoteDataSource.fetchSustainability(params);

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(NotFoundFailure(
        message: ne.message,
        code: ne.statusCode,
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
    }
  }

  @override
  Future<Either<Failure, List<SustainabilityDetailEntity>>>
      fetchSustainabilityDetails(
          FetchSustainabilityDetailUseCaseParams params) async {
    try {
      final result = await customerPromiseRemoteDataSource
          .fetchSustainabilityDetails(params);

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(NotFoundFailure(
        message: ne.message,
        code: ne.statusCode,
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
    }
  }
}
