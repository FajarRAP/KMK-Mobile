import 'dart:developer';

import 'package:dartz/dartz.dart';

import '../../../../../core/enums/enums.dart';
import '../../../../../core/error/failure.dart';
import '../entities/setting_ratio_by_building_entity.dart';
import '../entities/setting_ratio_threshold_entity.dart';
import '../repositories/setting_ratio_repository.dart';

class GetSettingRatioByBuildingUseCase {
  final SettingRatioRepository settingRatioRepository;

  GetSettingRatioByBuildingUseCase({required this.settingRatioRepository});

  ThresholdColor _determineThresholdColor(
    String rate,
    SettingRatioThresholdEntity threshold,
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

  Future<Either<Failure, SettingRatioByBuildingEntity>> call(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  ) async {
    final settingRatioByBuilding = await settingRatioRepository
        .getSettingRatioByBuilding(
          accessToken,
          orgId,
          startDate,
          endDate,
          building,
        );

    final settingRatioThreshold = await settingRatioRepository
        .getSettingRatioThreshold(
          accessToken,
          orgId,
          startDate,
          endDate,
          'setting ratio',
        );

    return settingRatioByBuilding.fold((failure) => Left(failure), (lines) {
      return settingRatioThreshold.fold(
        (failure) {
          return Left(failure);
        },
        (threshold) {
          ThresholdColor color;

          final linesWithColor = lines.map((line) {
            final color = _determineThresholdColor(line.rate, threshold);
            log('color setting ratio: $color');

            return line.copyWith(color: color);
          }).toList();

          if (linesWithColor.any((line) => line.color == ThresholdColor.red)) {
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
            SettingRatioByBuildingEntity(color: color, lines: linesWithColor),
          );
        },
      );
    });
  }
}
