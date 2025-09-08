import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_data_entity.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_threshold_entity.dart';

abstract class AccidentsRepository {
  Future<Either<Failure, AccidentsDataEntity>> getAccidentsByOrganization(
    GetDataByOrganizationParams params,
  );
  Future<Either<Failure, AccidentsThresholdEntity>> getAccidentsThreshold(
    ThresholdParams params,
  );
}
