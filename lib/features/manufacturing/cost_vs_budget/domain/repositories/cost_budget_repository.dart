import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_by_organization_entity.dart';

abstract class CostBudgetRepository {
  Future<Either<Failure, ProductionByOrganizationEntity>>
  getCostBudgetByOrganizationId(String orgId);
  Future<Either<Failure, ProductionByOrganizationEntity>>
  getCostBudgetByBuilding(String orgId, String building);
}
