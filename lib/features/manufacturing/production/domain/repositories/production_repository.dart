import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_building_entity.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_line_entity.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_threshold_entity.dart';

abstract class ProductionRepository {
  Future<Either<Failure, List<ProductionBuildingEntity>>>
  getProductionByOrganizationId(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  );
  Future<Either<Failure, List<ProductionLineEntity>>> getProductionByBuilding(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  );
  Future<Either<Failure, ProductionThresholdEntity>> getProductionThreshold(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  );
}
