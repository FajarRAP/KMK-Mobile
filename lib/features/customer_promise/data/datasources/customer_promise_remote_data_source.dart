import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/bucket_entity.dart';
import '../../domain/entities/costing_mi_score_entity.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/entities/group_entity.dart';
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
import '../models/bucket_model.dart';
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

abstract class CustomerPromiseRemoteDataSource {
  // fetch first time through
  Future<FirstTimeThroughEntity> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params);
  Future<List<FirstTimeThroughCategoryEntity>> fetchFirstTimeThroughCategories(
      FetchFirstTimeThroughCategoriesUseCaseParams params);

  // fetch on time production
  Future<List<OnTimeProductionEntity>> fetchOnTimeProduction(
      FetchOnTimeProductionUseCaseParams params);

  // fetch cost of defect
  Future<List<CostDefectOrganizationModel>> fetchCostDefectByOrganization(
      FetchCostDefectByOrganizationUseCaseParams params);
  Future<CostDefectDetailsModel> fetchCostDefectDetails(
      FetchCostDefectDetailsUseCaseParams params);
  Future<CostDefectQcDetectionModel> fetchCostDefectQcDetection(
      FetchCostDefectQcDetectionUseCaseParams params);
  Future<CostDefectQcAccuracyModel> fetchCostDefectQcAccuracy(
      FetchCostDefectQcAccuracyUseCaseParams params);

  // fetch sustainability
  Future<SustainabilityEntity> fetchSustainability(
      FetchSustainabilityUseCaseParams params);
  Future<List<SustainabilityDetailEntity>> fetchSustainabilityDetails(
      FetchSustainabilityDetailUseCaseParams params);

  // fetch costing mi score
  Future<List<CostingMiScoreEntity>> fetchCostingMiScore(
      FetchCostingMiScoreUseCaseParams params);
}

class CustomerPromiseRemoteDataSourceImpl
    implements CustomerPromiseRemoteDataSource {
  const CustomerPromiseRemoteDataSourceImpl({required this.client});

  final Dio client;

  @override
  Future<FirstTimeThroughEntity> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params) async {
    try {
      final response = await client.post(
        'ftt/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final content = Map<String, dynamic>.from(response.data['data']);

      return FirstTimeThroughModel.fromJson(
        params.organizationId,
        content,
      ).toEntity();
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<FirstTimeThroughCategoryEntity>> fetchFirstTimeThroughCategories(
      FetchFirstTimeThroughCategoriesUseCaseParams params) async {
    try {
      final response = await client.post(
        'ftt/getDataByCategory',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
          'category': params.category,
          'dataType': params.dataType,
        },
      );

      final contents = List<Map<String, dynamic>>.from(response.data['data']);

      return contents
          .map((e) => FirstTimeThroughCategoryModel.fromJson(e).toEntity())
          .toList();
    } on DioException catch (de) {
      final message =
          'data ${params.organizationId} ${params.dataType} ${params.category} not found';
      final exception = handleDioException(de);

      switch (exception) {
        case NotFoundException():
          throw NotFoundException(message: message.toUpperCase());
        case ServerException():
          rethrow;
        case SocketException():
          rethrow;
        default:
          throw InternalException(message: '$exception');
      }
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<OnTimeProductionModel>> fetchOnTimeProduction(
      FetchOnTimeProductionUseCaseParams params) async {
    try {
      final response = await client.post(
        'fotp/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = response.data['data'] as List<dynamic>;

      return OnTimeProductionModel.fromList(data);
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<SustainabilityEntity> fetchSustainability(
      FetchSustainabilityUseCaseParams params) async {
    try {
      final response = await client.post(
        'sustainability/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final content = Map<String, dynamic>.from(response.data['data']);
      final buckets = List<Map<String, dynamic>>.from(content['buckets']);
      final bucketEntities =
          buckets.map((e) => BucketModel.fromJson(e).toEntity()).toList();

      // Reorder groups in Health & Safety Improvement bucket groups
      final hsiBucketIndex = bucketEntities
          .indexWhere((e) => e.name == 'Health & Safety Improvement');
      _reorderHSIGroups(bucketEntities[hsiBucketIndex].groups);

      // Reorder groups in HRM PERFORMANCE bucket groups
      final hrmBucketIndex =
          bucketEntities.indexWhere((e) => e.name == 'HRM PERFORMANCE');
      _reorderHRMGroups(bucketEntities[hrmBucketIndex].groups);

      return SustainabilityModel(
        organizationId: params.organizationId,
        index: content['sustainabilityIndex'],
        buckets: _reorderBuckets(bucketEntities),
      ).toEntity();
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<SustainabilityDetailEntity>> fetchSustainabilityDetails(
      FetchSustainabilityDetailUseCaseParams params) async {
    try {
      final response = await client.post(
        'sustainability/getDataByCategory',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
          'bucketName': params.bucketName,
          'groupName': params.groupName,
        },
      );

      final contents = List<Map<String, dynamic>>.from(response.data['data']);
      final cosma = contents.first;

      return cosma.values
          .map((e) => SustainabilityDetailModel.fromJson(e).toEntity())
          .toList();
    } on DioException catch (de) {
      final exception = handleDioException(de);
      switch (exception) {
        case NotFoundException():
          final message =
              'data ${params.organizationId} ${params.groupName} not found';
          throw NotFoundException(message: message.toUpperCase());
        case ServerException():
          rethrow;
        case SocketException():
          rethrow;
        default:
          throw InternalException(message: '$exception');
      }
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<CostDefectOrganizationModel>> fetchCostDefectByOrganization(
      FetchCostDefectByOrganizationUseCaseParams params) async {
    try {
      final response = await client.post(
        'concp/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = response.data['data'] as List<dynamic>;

      return CostDefectOrganizationModel.fromList(data);
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<CostDefectDetailsModel> fetchCostDefectDetails(
      FetchCostDefectDetailsUseCaseParams params) async {
    try {
      final response = await client.post(
        'concp/getDataDetails',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = response.data['data'] as List<dynamic>;

      return CostDefectDetailsModel.fromMap(data.first);
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<CostDefectQcDetectionModel> fetchCostDefectQcDetection(
      FetchCostDefectQcDetectionUseCaseParams params) async {
    try {
      final response = await client.post(
        'concp/getDataQCDetection',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = response.data['data'] as List<dynamic>;

      return CostDefectQcDetectionModel.fromMap(data.first);
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<CostDefectQcAccuracyModel> fetchCostDefectQcAccuracy(
      FetchCostDefectQcAccuracyUseCaseParams params) async {
    try {
      final response = await client.post(
        'concp/getDataQCAccuracy',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = response.data['data'] as List<dynamic>;

      return CostDefectQcAccuracyModel.fromMap(data.first);
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<CostingMiScoreModel>> fetchCostingMiScore(
      FetchCostingMiScoreUseCaseParams params) async {
    try {
      final response = await client.post(
        'costing/getDataMIScore',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = response.data['data'] as List<dynamic>;

      return CostingMiScoreModel.fromList(data);
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}

List<BucketEntity> _reorderBuckets(List<BucketEntity> buckets) {
  final bucketOrder = [
    'Health & Safety Improvement',
    'HRM PERFORMANCE',
    'Energy Usage / Pr',
    'Carbon Emission / Pr',
    'Compliance',
    'Waste / Pr',
    'Energy Recovery',
  ];

  buckets.sort((a, b) {
    final aIndex = bucketOrder.indexOf(a.name);
    final bIndex = bucketOrder.indexOf(b.name);

    // handle that bucket name are not in the order list
    if (aIndex == -1) return 1;
    if (bIndex == -1) return -1;

    return aIndex.compareTo(bIndex);
  });

  return buckets;
}

// Health & Safety Improvement group order
List<GroupEntity> _reorderHSIGroups(List<GroupEntity> groups) {
  final groupOrder = [
    'Injury Illness Rate',
    'LTIR',
    'Safe Machine Rate',
    'Safety Facilitator Rate',
    'COSMA',
  ];

  groups.sort((a, b) {
    final aIndex = groupOrder.indexOf(a.name);
    final bIndex = groupOrder.indexOf(b.name);

    // handle that group name are not in the order list
    if (aIndex == -1) return 1;
    if (bIndex == -1) return -1;

    return aIndex.compareTo(bIndex);
  });

  return groups;
}

// HRM PERFORMANCE group order
List<GroupEntity> _reorderHRMGroups(List<GroupEntity> groups) {
  final groupOrder = [
    'Absenteeism Rate',
    'Turnover Rate',
    'Gender Equity index',
  ];

  groups.sort((a, b) {
    final aIndex = groupOrder.indexOf(a.name);
    final bIndex = groupOrder.indexOf(b.name);

    // handle that group name are not in the order list
    if (aIndex == -1) return 1;
    if (bIndex == -1) return -1;

    return aIndex.compareTo(bIndex);
  });

  return groups;
}
