import 'package:dartz/dartz.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/exceptions/exceptions.dart';
import '../../../../../core/params/params.dart';
import '../../domain/entities/fotp_by_org_entity.dart';
import '../../domain/repositories/fotp_repository.dart';
import '../data_source/fotp_remote_data_source.dart';

class FotpRepositoryImpl implements FotpRepository {
  @override
  Future<Either<Failure, List<FotpByOrgEntity>>> getFotpByOrg(
      GetDataByOrganizationParams params) async {
    try {
      final result =
          await injection<FotpRemoteDataSource>().getFotpByOrg(params);
      return Right(
          result.map((fotpByOrgModel) => fotpByOrgModel.toEntity()).toList());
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
      final result =
          await injection<FotpRemoteDataSource>().getConcpThresholds(params);
      return Right(result.map((threshold) => threshold.toEntity()).toList());
    } on ServerException catch (se) {
      return Left(ServerFailure(message: se.message, code: se.statusCode));
    } on InternalException catch (ie) {
      return Left(Failure(message: ie.message, code: ie.code));
    }
  }
}
