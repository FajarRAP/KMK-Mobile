import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/bucket_entity.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/entities/group_entity.dart';
import '../../domain/entities/sustainability_detail_entity.dart';
import '../../domain/entities/sustainability_entity.dart';
import '../../domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
import '../../domain/usecases/fetch_sustainability_detail_use_case.dart';
import '../../domain/usecases/fetch_sustainability_use_case.dart';
import '../models/bucket_model.dart';
import '../models/first_time_through_category_model.dart';
import '../models/first_time_through_model.dart';
import '../models/sustainability_detail_model.dart';
import '../models/sustainability_model.dart';

abstract class CustomerPromiseRemoteDataSource {
  Future<FirstTimeThroughEntity> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params);
  Future<List<FirstTimeThroughCategoryEntity>> fetchFirstTimeThroughCategories(
      FetchFirstTimeThroughCategoriesUseCaseParams params);
  Future<SustainabilityEntity> fetchSustainability(
      FetchSustainabilityUseCaseParams params);
  Future<List<SustainabilityDetailEntity>> fetchSustainabilityDetails(
      FetchSustainabilityDetailUseCaseParams params);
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
