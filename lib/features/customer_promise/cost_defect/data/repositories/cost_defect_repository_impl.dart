import 'package:dartz/dartz.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/exceptions/exceptions.dart';
import '../../../../../core/params/params.dart';
import '../../domain/entities/concp_by_org/concp_by_org_entity.dart';
import '../../domain/entities/concp_detail/concp_detail_entity.dart';
import '../../domain/entities/concp_hfpa_pass_rate/concp_hfpa_pass_rate_entity.dart';
import '../../domain/entities/concp_qc_data_accuracy/concp_qc_data_accuracy_entity.dart';
import '../../domain/repositories/cost_defect_repository.dart';
import '../data_sources/cost_defect_remote_data_source.dart';

class CostDefectRepositoryImpl implements CostDefectRepository {
  @override
  Future<Either<Failure, List<ConcpByOrgEntity>>> getConcpByOrganization(
      GetDataByOrganizationParams params) async {
    try {
      final result = await injection<CostDefectRemoteDataSource>()
          .getConcpByOrganization(params);
      return Right(
          result.map((concpOrgModel) => concpOrgModel.toEntity()).toList());
    } on ServerException catch (se) {
      return Left(ServerFailure(message: se.message, code: se.statusCode));
    } on InternalException catch (ie) {
      return Left(Failure(message: ie.message, code: ie.code));
    }
  }

  @override
  Future<Either<Failure, ConcpDetailEntity>> getConcpDetails(
      GetDataByOrganizationParams params) async {
    try {
      final result =
          await injection<CostDefectRemoteDataSource>().getConcpDetail(params);
      return Right(result.toEntity());
    } on ServerException catch (se) {
      return Left(ServerFailure(message: se.message, code: se.statusCode));
    } on InternalException catch (ie) {
      return Left(Failure(message: ie.message, code: ie.code));
    }
  }

  @override
  Future<Either<Failure, ConcpHfpaPassRateEntity>> getConcpHfpaPassRate(
      GetDataByOrganizationParams params) async {
    try {
      final result = await injection<CostDefectRemoteDataSource>()
          .getConcpHfpaPassRate(params);
      return Right(result.toEntity());
    } on ServerException catch (se) {
      return Left(ServerFailure(message: se.message, code: se.statusCode));
    } on InternalException catch (ie) {
      return Left(Failure(message: ie.message, code: ie.code));
    }
  }

  @override
  Future<Either<Failure, ConcpQcDataAccuracyEntity>> getConcpQcAccuracy(
      GetDataByOrganizationParams params) async {
    try {
      final result = await injection<CostDefectRemoteDataSource>()
          .getConcpQcAccuracy(params);
      return Right(result.toEntity());
    } on ServerException catch (se) {
      return Left(ServerFailure(message: se.message, code: se.statusCode));
    } on InternalException catch (ie) {
      return Left(Failure(message: ie.message, code: ie.code));
    }
  }

  @override
  Future<Either<Failure, List<ThresholdEntity>>> getConcpThresholds(
      ThresholdParams params) async {
    try {
      final result = await injection<CostDefectRemoteDataSource>()
          .getConcpThresholds(params);
      return Right(result.map((e) => e.toEntity()).toList());
    } on ServerException catch (se) {
      return Left(ServerFailure(message: se.message, code: se.statusCode));
    } on InternalException catch (ie) {
      return Left(Failure(message: ie.message, code: ie.code));
    }
  }

  @override
  Future<Either<Failure, ThresholdEntity>> getConcpThresholdByThresholdName(
      ThresholdParams params) async {
    try {
      final result = await injection<CostDefectRemoteDataSource>()
          .getConcpThresholdByThresholdName(params);
      return Right(result.toEntity());
    } on ServerException catch (se) {
      return Left(ServerFailure(message: se.message, code: se.statusCode));
    } on InternalException catch (ie) {
      return Left(Failure(message: ie.message, code: ie.code));
    }
  }
}
