import 'package:hive_ce/hive.dart';

import '../../../../core/configs/constants/hive_box.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/cost_defect_details_entity.dart';
import '../../domain/entities/cost_defect_organization_entity.dart';
import '../../domain/entities/cost_defect_qc_accuracy_entity.dart';
import '../../domain/entities/cost_defect_qc_detection_entity.dart';
import '../../domain/entities/costing_mi_score_entity.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/entities/on_time_production_entity.dart';
import '../../domain/entities/sustainability_detail_entity.dart';
import '../../domain/entities/sustainability_entity.dart';
import '../../domain/usecases/fetch_cost_defect_by_organization_use_case.dart';
import '../../domain/usecases/fetch_cost_defect_details_use_case.dart';
import '../../domain/usecases/fetch_cost_defect_qc_accuracy_use_case.dart';
import '../../domain/usecases/fetch_cost_defect_qc_detection_use_case.dart';
import '../../domain/usecases/fetch_costing_mi_score_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
import '../../domain/usecases/fetch_on_time_production_use_case.dart';
import '../../domain/usecases/fetch_sustainability_detail_use_case.dart';
import '../../domain/usecases/fetch_sustainability_use_case.dart';
import '../models/cost_defect_details_model.dart';
import '../models/cost_defect_organization_model.dart';
import '../models/cost_defect_qc_accuracy_model.dart';
import '../models/cost_defect_qc_detection_model.dart';
import '../models/costing_mi_score_model.dart';
import '../models/first_time_through_category_model.dart';
import '../models/first_time_through_model.dart';
import '../models/on_time_production_model.dart';
import '../models/sustainability_detail_model.dart';
import '../models/sustainability_model.dart';

abstract interface class CustomerPromiseLocalDataSource {
  Future<void> cacheFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params, FirstTimeThroughEntity entity);
  Future<FirstTimeThroughEntity> getFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params);
  Future<void> cacheFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoriesUseCaseParams params,
      List<FirstTimeThroughCategoryEntity> entities);
  Future<List<FirstTimeThroughCategoryEntity>> getFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoriesUseCaseParams params);
  Future<void> cacheOnTimeProduction(FetchOnTimeProductionUseCaseParams params,
      List<OnTimeProductionEntity> entities);
  Future<List<OnTimeProductionEntity>> getOnTimeProduction(
      FetchOnTimeProductionUseCaseParams params);
  Future<void> cacheSustainability(
      FetchSustainabilityUseCaseParams params, SustainabilityEntity entity);
  Future<SustainabilityEntity> getSustainability(
      FetchSustainabilityUseCaseParams params);
  Future<void> cacheSustainabilityDetail(
      FetchSustainabilityDetailUseCaseParams params,
      List<SustainabilityDetailEntity> entities);
  Future<List<SustainabilityDetailEntity>> getSustainabilityDetail(
      FetchSustainabilityDetailUseCaseParams params);
  Future<void> cacheCostingMiScore(FetchCostingMiScoreUseCaseParams params,
      List<CostingMiScoreEntity> entities);
  Future<List<CostingMiScoreEntity>> getCostingMiScore(
      FetchCostingMiScoreUseCaseParams params);
  Future<void> cacheCostDefectByOrganization(
      FetchCostDefectByOrganizationUseCaseParams params,
      List<CostDefectOrganizationEntity> entities);
  Future<List<CostDefectOrganizationEntity>> getCostDefectByOrganization(
      FetchCostDefectByOrganizationUseCaseParams params);
  Future<void> cacheCostDefectDetails(
      FetchCostDefectDetailsUseCaseParams params,
      CostDefectDetailsEntity entity);
  Future<CostDefectDetailsEntity> getCostDefectDetails(
      FetchCostDefectDetailsUseCaseParams params);
  Future<void> cacheCostDefectQcDetection(
      FetchCostDefectQcDetectionUseCaseParams params,
      CostDefectQcDetectionEntity entity);
  Future<CostDefectQcDetectionEntity> getCostDefectQcDetection(
      FetchCostDefectQcDetectionUseCaseParams params);
  Future<void> cacheCostDefectQcAccuracy(
      FetchCostDefectQcAccuracyUseCaseParams params,
      CostDefectQcAccuracyEntity entity);
  Future<CostDefectQcAccuracyEntity> getCostDefectQcAccuracy(
      FetchCostDefectQcAccuracyUseCaseParams params);
}

class CustomerPromiseLocalDataSourceImpl
    implements CustomerPromiseLocalDataSource {
  const CustomerPromiseLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheFirstTimeThrough(FetchFirstTimeThroughUseCaseParams params,
      FirstTimeThroughEntity entity) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.FTT.${params.organizationId}',
        FirstTimeThroughModel.fromEntity(entity),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<FirstTimeThroughEntity> getFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.FTT.${params.organizationId}',
        defaultValue: FirstTimeThroughModel.fromEntity(
            FirstTimeThroughEntity.empty(params.organizationId)),
      );

      return (result as FirstTimeThroughModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoriesUseCaseParams params,
      List<FirstTimeThroughCategoryEntity> entities) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L2.FTT.${params.organizationId}.${params.dataType}.${params.category}',
        entities.map(FirstTimeThroughCategoryModel.fromEntity).toList(),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<FirstTimeThroughCategoryEntity>> getFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoriesUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.FTT.${params.organizationId}.${params.dataType}.${params.category}',
        defaultValue: <FirstTimeThroughEntity>[],
      );

      return List<FirstTimeThroughCategoryModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheOnTimeProduction(FetchOnTimeProductionUseCaseParams params,
      List<OnTimeProductionEntity> entities) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put('L1.ONTIMEPRODUCTION.${params.organizationId}',
          entities.map((e) => OnTimeProductionModel.fromEntity(e)).toList());
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<OnTimeProductionEntity>> getOnTimeProduction(
      FetchOnTimeProductionUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.ONTIMEPRODUCTION.${params.organizationId}',
        defaultValue: <OnTimeProductionEntity>[],
      );

      return List<OnTimeProductionModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheSustainability(FetchSustainabilityUseCaseParams params,
      SustainabilityEntity entity) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.SUSTAINABILITY.${params.organizationId}',
        SustainabilityModel.fromEntity(entity),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<SustainabilityEntity> getSustainability(
      FetchSustainabilityUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.SUSTAINABILITY.${params.organizationId}',
        defaultValue: SustainabilityModel.fromEntity(
            SustainabilityEntity.empty(params.organizationId)),
      );

      return (result as SustainabilityModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheSustainabilityDetail(
      FetchSustainabilityDetailUseCaseParams params,
      List<SustainabilityDetailEntity> entities) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L2.SUSTAINABILITY.${params.organizationId}.${params.bucketName}.${params.groupName}',
        entities.map(SustainabilityDetailModel.fromEntity).toList(),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<SustainabilityDetailEntity>> getSustainabilityDetail(
      FetchSustainabilityDetailUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.SUSTAINABILITY.${params.organizationId}.${params.bucketName}.${params.groupName}',
        defaultValue: <SustainabilityDetailEntity>[],
      );

      return List<SustainabilityDetailModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheCostingMiScore(FetchCostingMiScoreUseCaseParams params,
      List<CostingMiScoreEntity> entities) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.COSTING_MI_SCORE.${params.organizationId}',
        entities.map(CostingMiScoreModel.fromEntity).toList(),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<CostingMiScoreEntity>> getCostingMiScore(
      FetchCostingMiScoreUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.COSTING_MI_SCORE.${params.organizationId}',
        defaultValue: <CostingMiScoreEntity>[],
      );

      return List<CostingMiScoreModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheCostDefectByOrganization(
      FetchCostDefectByOrganizationUseCaseParams params,
      List<CostDefectOrganizationEntity> entities) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      return box.put(
        'L1.COST_DEFECT.${params.organizationId}',
        entities.map(CostDefectOrganizationModel.fromEntity).toList(),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<CostDefectOrganizationEntity>> getCostDefectByOrganization(
      FetchCostDefectByOrganizationUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.COST_DEFECT.${params.organizationId}',
        defaultValue: <CostDefectOrganizationEntity>[],
      );

      return List<CostDefectOrganizationModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheCostDefectDetails(
      FetchCostDefectDetailsUseCaseParams params,
      CostDefectDetailsEntity entity) async {
    try {
      final box = Hive.box(HiveBox.dataBox);
      await box.put('L2.COST_DEFECT.${params.organizationId}.CONCP',
          CostDefectDetailsModel.fromEntity(entity));
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheCostDefectQcAccuracy(
      FetchCostDefectQcAccuracyUseCaseParams params,
      CostDefectQcAccuracyEntity entity) async {
    try {
      final box = Hive.box(HiveBox.dataBox);
      await box.put('L2.COST_DEFECT.${params.organizationId}.HFPA',
          CostDefectQcAccuracyModel.fromEntity(entity));
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheCostDefectQcDetection(
      FetchCostDefectQcDetectionUseCaseParams params,
      CostDefectQcDetectionEntity entity) async {
    try {
      final box = Hive.box(HiveBox.dataBox);
      await box.put('L2.COST_DEFECT.${params.organizationId}.QC',
          CostDefectQcDetectionModel.fromEntity(entity));
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<CostDefectDetailsEntity> getCostDefectDetails(
      FetchCostDefectDetailsUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.COST_DEFECT.${params.organizationId}.CONCP',
        defaultValue:
            CostDefectDetailsModel.fromEntity(CostDefectDetailsEntity.empty()),
      );

      return (result as CostDefectDetailsModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<CostDefectQcAccuracyEntity> getCostDefectQcAccuracy(
      FetchCostDefectQcAccuracyUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.COST_DEFECT.${params.organizationId}.HFPA',
        defaultValue: CostDefectQcAccuracyModel.fromEntity(
            CostDefectQcAccuracyEntity.empty()),
      );

      return (result as CostDefectQcAccuracyModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<CostDefectQcDetectionEntity> getCostDefectQcDetection(
      FetchCostDefectQcDetectionUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.COST_DEFECT.${params.organizationId}.QC',
        defaultValue: CostDefectQcDetectionModel.fromEntity(
            CostDefectQcDetectionEntity.empty()),
      );

      return (result as CostDefectQcDetectionModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
