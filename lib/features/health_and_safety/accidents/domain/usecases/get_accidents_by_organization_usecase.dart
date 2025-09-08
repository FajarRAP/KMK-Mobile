import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_data_entity.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/repositories/accidents_repository.dart';

class GetAccidentsByOrganizationUsecase {
  final AccidentsRepository accidentsRepository;

  const GetAccidentsByOrganizationUsecase({required this.accidentsRepository});

  Future<Either<Failure, AccidentsDataEntity>> call(
    GetDataByOrganizationParams getDataByOrganizationParams,
    ThresholdParams thresholdParams,
  ) async {
    log('accidents params: ${getDataByOrganizationParams.toMap()}');

    final accidentsByOrganizationEither = await accidentsRepository
        .getAccidentsByOrganization(getDataByOrganizationParams);

    final thresholdEither = await accidentsRepository.getAccidentsThreshold(
      thresholdParams,
    );

    return accidentsByOrganizationEither.fold(
      (failure) {
        return Left(failure);
      },
      (accidentsData) {
        return thresholdEither.fold(
          (failure) {
            return Left(failure);
          },
          (accidentsThreshold) {
            final medium = accidentsData.summary.medium;
            final serious = accidentsData.summary.serious;
            final fatality = accidentsData.summary.fatality;

            final accidents = [medium, serious, fatality];

            ThresholdColor color;
            if (accidents.any((element) => element != accidentsThreshold.max)) {
              color = ThresholdColor.red;
            } else {
              color = ThresholdColor.green;
            }

            return Right(
              AccidentsDataEntity(summary: accidentsData.summary, color: color),
            );
          },
        );
      },
    );
  }
}
