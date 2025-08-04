import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../models/summary_dashboard_response_model.dart';

abstract class DashboardRemoteDataSource {
  Future<Either<Failure, SummaryDashboardResponseModel>> getSummaryDashboard(
    DashboardParams params,
    String? accessToken,
  );
}

class DashboardRemoteDataSourceImpl extends DashboardRemoteDataSource {
  @override
  Future<Either<Failure, SummaryDashboardResponseModel>> getSummaryDashboard(
    DashboardParams params,
    String? accessToken,
  ) async {
    final url = Uri.parse('https://api.kmk.co.id/api/dashboard');
    final header = {'Authorization': 'Bearer $accessToken'};
    final Map<String, dynamic> requestBody = {
      'startDate': params.startDate,
      'endDate': params.endDate,
      'periodCategory': params.periodCategory,
    };
    final response = await http.post(url, body: requestBody, headers: header);

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getSummaryDashboard: $dataBody');

      return Right(SummaryDashboardResponseModel.fromJson(dataBody));
    } else {
      return Left(Failure(message: 'Token expired', code: response.statusCode));
    }
  }
}
