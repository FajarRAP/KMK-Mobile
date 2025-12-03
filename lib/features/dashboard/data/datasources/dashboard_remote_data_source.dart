import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/summary_entity.dart';
import '../../domain/usecases/fetch_dashboard_summaries_map_use_case.dart';
import '../models/summary_model.dart';

abstract interface class DashboardRemoteDataSource {
  Future<Map<String, SummaryEntity>> fetchDashboardSummariesMap(
      FetchDashboardSummariesMapUseCaseParams params);
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  const DashboardRemoteDataSourceImpl({required this.client});

  final Dio client;

  @override
  Future<Map<String, SummaryEntity>> fetchDashboardSummariesMap(
      FetchDashboardSummariesMapUseCaseParams params) async {
    try {
      final response = await client.post(
        'dashboard',
        data: {
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
          'periodCategory': params.periodCategory,
        },
      );

      final contents = List.from(response.data['data']);
      final content = Map.from(contents.first ?? {});

      return content.map((key, value) => MapEntry(
          '$key'.toLowerCase(), SummaryModel.fromJson(key, value).toEntity()));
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
