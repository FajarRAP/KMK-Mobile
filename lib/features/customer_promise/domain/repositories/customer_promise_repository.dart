import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/cost_defect_details_entity.dart';
import '../entities/cost_defect_organization_entity.dart';
import '../entities/cost_defect_qc_accuracy_entity.dart';
import '../entities/cost_defect_qc_detection_entity.dart';
import '../entities/costing_mi_score_entity.dart';
import '../entities/first_time_through_category_entity.dart';
import '../entities/first_time_through_entity.dart';
import '../entities/on_time_production_entity.dart';
import '../entities/sustainability_detail_entity.dart';
import '../entities/sustainability_entity.dart';
import '../usecases/fetch_cost_defect_by_organization_use_case.dart';
import '../usecases/fetch_cost_defect_details_use_case.dart';
import '../usecases/fetch_cost_defect_qc_accuracy_use_case.dart';
import '../usecases/fetch_cost_defect_qc_detection_use_case.dart';
import '../usecases/fetch_costing_mi_score_use_case.dart';
import '../usecases/fetch_first_time_through_categories_use_case.dart';
import '../usecases/fetch_first_time_through_use_case.dart';
import '../usecases/fetch_on_time_production_use_case.dart';
import '../usecases/fetch_sustainability_detail_use_case.dart';
import '../usecases/fetch_sustainability_use_case.dart';

abstract class CustomerPromiseRepository {
  // fetch first time through
  Future<Either<Failure, FirstTimeThroughEntity>> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params);
  Future<Either<Failure, List<FirstTimeThroughCategoryEntity>>>
      fetchFirstTimeThroughCategories(
          FetchFirstTimeThroughCategoriesUseCaseParams params);

  // fetch on time production
  Future<Either<Failure, List<OnTimeProductionEntity>>> fetchOnTimeProduction(
      FetchOnTimeProductionUseCaseParams params);

  // fetch cost of defect
  Future<Either<Failure, List<CostDefectOrganizationEntity>>>
      fetchCostDefectByOrganization(
          FetchCostDefectByOrganizationUseCaseParams params);
  Future<Either<Failure, CostDefectDetailsEntity>> fetchCostDefectDetails(
      FetchCostDefectDetailsUseCaseParams params);
  Future<Either<Failure, CostDefectQcDetectionEntity>>
      fetchCostDefectQcDetection(
          FetchCostDefectQcDetectionUseCaseParams params);
  Future<Either<Failure, CostDefectQcAccuracyEntity>> fetchCostDefectQcAccuracy(
      FetchCostDefectQcAccuracyUseCaseParams params);

  // fetch sustainablity
  Future<Either<Failure, SustainabilityEntity>> fetchSustainability(
      FetchSustainabilityUseCaseParams params);
  Future<Either<Failure, List<SustainabilityDetailEntity>>>
      fetchSustainabilityDetails(FetchSustainabilityDetailUseCaseParams params);

  // fetch costing mi score
  Future<Either<Failure, List<CostingMiScoreEntity>>> fetchCostingMiScore(
      FetchCostingMiScoreUseCaseParams params);
}
