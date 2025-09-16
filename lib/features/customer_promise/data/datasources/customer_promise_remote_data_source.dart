import 'package:dio/dio.dart';

import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
import '../models/first_time_through_category_model.dart';
import '../models/first_time_through_model.dart';

abstract class CustomerPromiseRemoteDataSource {
  Future<FirstTimeThroughEntity> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params);
  Future<List<FirstTimeThroughCategoryEntity>> fetchFirstTimeThroughCategories(
      FetchFirstTimeThroughCategoriesUseCaseParams params);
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

      return FirstTimeThroughModel.fromJson(content).toEntity();
    } on DioException catch (de) {
      throw handleDioException(de);
    } on ServerException catch (_) {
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
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
