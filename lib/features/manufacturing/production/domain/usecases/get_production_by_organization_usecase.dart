import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_by_organization_entity.dart';
import 'package:kmk/features/manufacturing/production/domain/repositories/production_repository.dart';

import '../../../../../core/enums/enums.dart';
import '../entities/production_threshold_entity.dart';

class GetProductionByOrganizationUseCase {
  final ProductionRepository productionRepository;

  GetProductionByOrganizationUseCase({required this.productionRepository});

  ThresholdColor _determineThresholdColor(
    String rate,
    ProductionThresholdEntity threshold,
  ) {
    final rateDouble = double.tryParse(rate.replaceAll('%', '')) ?? 0;

    switch (threshold.thresholdType) {
      case 'Under':
        if (rateDouble >= threshold.max) {
          return ThresholdColor.red;
        } else if (rateDouble >= threshold.mid && rateDouble < threshold.max) {
          return ThresholdColor.yellow;
        } else if (rateDouble >= threshold.min && rateDouble < threshold.mid) {
          return ThresholdColor.green;
        } else {
          return ThresholdColor.green;
        }

      case 'Over':
        if (rateDouble >= threshold.max) {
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

  Future<Either<Failure, ProductionByOrganizationEntity>> call(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  ) async {
    final buildings = await productionRepository.getProductionByOrganizationId(
      accessToken,
      orgId,
      startDate,
      endDate,
    );

    final productionThreshold = await productionRepository
        .getProductionThreshold(
          accessToken,
          orgId,
          startDate,
          endDate,
          'production',
        );

    return buildings.fold((failure) => Left(failure), (buildings) {
      return productionThreshold.fold((failure) => Left(failure), (threshold) {
        ThresholdColor colorBucket;

        final buildingsWithColor = buildings.map((building) {
          final color = _determineThresholdColor(building.rate, threshold);
          log('color production: $color');

          return building.copyWith(color: color);
        }).toList();

        if (buildingsWithColor.any(
          (building) => building.color == ThresholdColor.red,
        )) {
          colorBucket = ThresholdColor.red;
        } else if (buildingsWithColor.any(
          (building) => building.color == ThresholdColor.yellow,
        )) {
          colorBucket = ThresholdColor.yellow;
        } else if (buildingsWithColor.any(
          (building) => building.color == ThresholdColor.green,
        )) {
          colorBucket = ThresholdColor.green;
        } else {
          colorBucket = ThresholdColor.grey;
        }

        return Right(
          ProductionByOrganizationEntity(
            color: colorBucket,
            buildings: buildingsWithColor,
          ),
        );
      });
    });
  }
}
