import 'package:dartz/dartz.dart';

import '../../../../../core/enums/enums.dart';
import '../../../../../core/error/failure.dart';
import '../entities/cost_budget_by_organization_entity.dart';
import '../entities/cost_budget_threshold_entity.dart';
import '../repositories/cost_budget_repository.dart';

class GetCostBudgetByOrganizationUseCase {
  final CostBudgetRepository costBudgetRepository;

  GetCostBudgetByOrganizationUseCase({required this.costBudgetRepository});

  ThresholdColor _determineThresholdColor(
    String rate,
    CostBudgetThresholdEntity threshold,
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

  Future<Either<Failure, CostBudgetByOrganizationEntity>> call(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  ) async {
    final costBudgetByOrganization = await costBudgetRepository
        .getCostBudgetByOrganization(accessToken, orgId, startDate, endDate);

    final costBudgetThreshold = await costBudgetRepository
        .getCostBudgetThreshold(
          accessToken,
          orgId,
          startDate,
          endDate,
          'cost and budget',
        );

    return costBudgetByOrganization.fold((failure) => Left(failure), (types) {
      return costBudgetThreshold.fold(
        (failure) {
          return Left(failure);
        },
        (threshold) {
          ThresholdColor color;

          final typesWithColor = types.map((type) {
            final color = _determineThresholdColor(type.rate, threshold);
            return type.copyWith(color: color);
          }).toList();

          if (typesWithColor.any((type) => type.color == ThresholdColor.red)) {
            color = ThresholdColor.red;
          } else if (typesWithColor.any(
            (type) => type.color == ThresholdColor.yellow,
          )) {
            color = ThresholdColor.yellow;
          } else if (typesWithColor.any(
            (type) => type.color == ThresholdColor.green,
          )) {
            color = ThresholdColor.green;
          } else {
            color = ThresholdColor.grey;
          }

          return Right(
            CostBudgetByOrganizationEntity(color: color, types: typesWithColor),
          );
        },
      );
    });
  }
}
