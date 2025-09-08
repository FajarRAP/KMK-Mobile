import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_by_building_entity.dart';
import 'package:kmk/features/manufacturing/production/domain/repositories/production_repository.dart';

import '../../../../../core/enums/enums.dart';
import '../entities/production_threshold_entity.dart';

class GetProductionByBuildingUseCase {
  final ProductionRepository productionRepository;

  GetProductionByBuildingUseCase({required this.productionRepository});

  ThresholdColor _determineThresholdColor(
    String rate,
    ProductionThresholdEntity threshold,
  ) {
    final rateDouble = double.tryParse(rate.replaceAll('%', '')) ?? 0;

    switch (threshold.thresholdType) {
      case 'Under':
        if (rateDouble == 0) {
          return ThresholdColor.grey;
        } else if (rateDouble >= threshold.max) {
          return ThresholdColor.red;
        } else if (rateDouble >= threshold.mid && rateDouble < threshold.max) {
          return ThresholdColor.yellow;
        } else if (rateDouble >= threshold.min && rateDouble < threshold.mid) {
          return ThresholdColor.green;
        } else {
          return ThresholdColor.green;
        }

      case 'Over':
        if (rateDouble == 0) {
          return ThresholdColor.grey;
        } else if (rateDouble >= threshold.max) {
          return ThresholdColor.green;
        } else if (rateDouble >= threshold.mid && rateDouble < threshold.max) {
          return ThresholdColor.yellow;
        } else if (rateDouble >= threshold.min && rateDouble < threshold.mid) {
          return ThresholdColor.red;
        } else {
          return ThresholdColor.red;
        }

      case 'Exact':
        return rateDouble != threshold.max
            ? ThresholdColor.red
            : ThresholdColor.green;

      default:
        return ThresholdColor.grey;
    }
  }

  Future<Either<Failure, ProductionByBuildingEntity>> call(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  ) async {
    final lines = await productionRepository.getProductionByBuilding(
      accessToken,
      orgId,
      startDate,
      endDate,
      building,
    );

    final productionThreshold = await productionRepository
        .getProductionThreshold(
          accessToken,
          orgId,
          startDate,
          endDate,
          'production',
        );

    return lines.fold(
      (failure) {
        return Left(failure);
      },
      (lines) {
        return productionThreshold.fold(
          (failure) {
            return Left(failure);
          },
          (threshold) {
            ThresholdColor color;

            final linesWithColor = lines.map((line) {
              final color = _determineThresholdColor(line.rate, threshold);
              log('color production: $color');
              return line.copyWith(color: color);
            }).toList();

            if (linesWithColor.any(
              (line) => line.color == ThresholdColor.red,
            )) {
              color = ThresholdColor.red;
            } else if (linesWithColor.any(
              (line) => line.color == ThresholdColor.yellow,
            )) {
              color = ThresholdColor.yellow;
            } else if (linesWithColor.any(
              (line) => line.color == ThresholdColor.green,
            )) {
              color = ThresholdColor.green;
            } else {
              color = ThresholdColor.grey;
            }

            return Right(
              ProductionByBuildingEntity(color: color, lines: linesWithColor),
            );
          },
        );
      },
    );
  }
}
