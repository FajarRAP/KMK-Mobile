import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/features/dashboard/data/models/treshold_response_model.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../models/summary_dashboard_response_model.dart';

abstract class DashboardRemoteDataSource {
  Future<Either<Failure, SummaryDashboardResponseModel>> getSummaryDashboard(
    String accessToken,
    String startDate,
    String endDate,
    String periodCategory,
  );
  Future<Either<Failure, TresholdResponseModel>> getTresholdSettings(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  );
}

class DashboardRemoteDataSourceImpl extends DashboardRemoteDataSource {
  @override
  Future<Either<Failure, SummaryDashboardResponseModel>> getSummaryDashboard(
    String accessToken,
    String startDate,
    String endDate,
    String periodCategory,
  ) async {
    log('token: $accessToken');

    final url = Uri.parse('https://api.kmk.co.id/api/dashboard');
    final header = {'Authorization': 'Bearer $accessToken'};
    final Map<String, dynamic> requestBody = {
      'startDate': startDate,
      'endDate': endDate,
      'periodCategory': periodCategory,
    };
    final response = await http.post(url, body: requestBody, headers: header);
    log('status code /dashboard: ${response.statusCode}, ${response.body}');

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getSummaryDashboard: $dataBody');

      return Right(SummaryDashboardResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getTresholdSettings: $dataBody');

      final summaryDashboardResponse = SummaryDashboardResponseModel.fromJson(
        dataBody,
      );

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: summaryDashboardResponse.message!,
          code: summaryDashboardResponse.code,
        ),
      );
    } else {
      return Left(
        Failure(
          type: ErrorType.unexpected,
          message: 'An unexpected error occurred, try again later',
          code: response.statusCode,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, TresholdResponseModel>> getTresholdSettings(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  ) async {
    final url = Uri.parse('https://api.kmk.co.id/api/basic/threshold');
    final header = {'Authorization': 'Bearer $accessToken'};
    final Map<String, dynamic> requestBody = {
      'orgId': orgId,
      'startDate': startDate,
      'endDate': endDate,
    };
    final response = await http.post(url, body: requestBody, headers: header);
    log('status code /treshold: ${response.statusCode} ${response.body}');

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getTresholdSettings: $dataBody');

      return Right(TresholdResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getTresholdSettings: $dataBody');

      final tresholdResponse = TresholdResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: tresholdResponse.message!,
          code: tresholdResponse.code,
        ),
      );
    } else {
      return Left(
        Failure(
          type: ErrorType.unexpected,
          message: 'An unexpected error occurred, try again later',
          code: response.statusCode,
        ),
      );
    }
  }
}

class DashboardRemoteDataSourcesImpl extends DashboardRemoteDataSource {
  DashboardRemoteDataSourcesImpl({required this.client});

  final Dio client;

  @override
  Future<Either<Failure, SummaryDashboardResponseModel>> getSummaryDashboard(
      String accessToken,
      String startDate,
      String endDate,
      String periodCategory) async {
    try {
      final response = await client.post(
        'dashboard',
        data: {
          'startDate': startDate,
          'endDate': endDate,
          'periodCategory': periodCategory,
        },
      );

      return Right(SummaryDashboardResponseModel.fromJson(response.data));
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<Either<Failure, TresholdResponseModel>> getTresholdSettings(
      String accessToken,
      String orgId,
      String startDate,
      String endDate) async {
    try {
      final response = await client.post(
        'basic/threshold',
        data: {
          'orgId': orgId,
          'startDate': startDate,
          'endDate': endDate,
        },
      );

      return Right(TresholdResponseModel.fromJson(response.data));
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
