import 'package:dartz/dartz.dart';

import '../../../../../core/error/failure.dart';
import '../entities/cost_budget_threshold_entity.dart';
import '../entities/cost_budget_type_entity.dart';

abstract class CostBudgetRepository {
  Future<Either<Failure, List<CostBudgetTypeEntity>>>
  getCostBudgetByOrganization(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  );
  Future<Either<Failure, List<CostBudgetTypeEntity>>> getCostBudgetByCategory(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  );
  Future<Either<Failure, CostBudgetThresholdEntity>> getCostBudgetThreshold(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  );
}
