import 'dart:developer';

import 'package:dartz/dartz.dart';

import '../../../../../core/enums/enums.dart';
import '../../../../../core/error/failure.dart';
import '../entities/setting_ratio_by_organization_entity.dart';
import '../entities/setting_ratio_threshold_entity.dart';
import '../repositories/setting_ratio_repository.dart';

class GetSettingRatioByOrganizationUseCase {
  final SettingRatioRepository settingRatioRepository;

  GetSettingRatioByOrganizationUseCase({required this.settingRatioRepository});

  ThresholdColor _determineThresholdColor(
    String rate,
    SettingRatioThresholdEntity threshold,
  ) {
    final rateDouble = double.tryParse(rate.replaceAll('%', '')) ?? 0;
    log(
      'rateDouble: $rateDouble, max: ${threshold.max}, mid: ${threshold.mid}, min: ${threshold.min}',
    );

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

  Future<Either<Failure, SettingRatioByOrganizationEntity>> call(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  ) async {
    final settingRatioByOrganization = await settingRatioRepository
        .getSettingRatioByOrganization(accessToken, orgId, startDate, endDate);

    final settingRatioThreshold = await settingRatioRepository
        .getSettingRatioThreshold(
          accessToken,
          orgId,
          startDate,
          endDate,
          'setting ratio',
        );

    return settingRatioByOrganization.fold((failure) => Left(failure), (
      buildings,
    ) {
      return settingRatioThreshold.fold(
        (failure) {
          return Left(failure);
        },
        (threshold) {
          ThresholdColor color;

          final buildingsWithColor = buildings.map((building) {
            final color = _determineThresholdColor(building.rate, threshold);
            return building.copyWith(color: color);
          }).toList();

          if (buildingsWithColor.any(
            (line) => line.color == ThresholdColor.red,
          )) {
            color = ThresholdColor.red;
          } else if (buildingsWithColor.any(
            (line) => line.color == ThresholdColor.yellow,
          )) {
            color = ThresholdColor.yellow;
          } else if (buildingsWithColor.any(
            (line) => line.color == ThresholdColor.green,
          )) {
            color = ThresholdColor.green;
          } else {
            color = ThresholdColor.grey;
          }

          return Right(
            SettingRatioByOrganizationEntity(
              color: color,
              buildings: buildingsWithColor,
            ),
          );
        },
      );
    });
  }
}
