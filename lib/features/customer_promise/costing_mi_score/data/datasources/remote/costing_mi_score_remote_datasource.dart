import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:kmk/features/customer_promise/costing_mi_score/data/models/costing_mi_score_threshold_response_model.dart';

import '../../../../../../core/configs/constants/api_endpoints.dart';
import '../../../../../../core/params/params.dart';
import '../../models/costing_mi_score_response_model.dart';

abstract class CostingMiScoreRemoteDataSource {
  Future<CostingMiScoreResponseModel> getCostingMiScore(
    GetDataByOrganizationParams params,
  );
  Future<CostingMiScoreThresholdResponseModel> getCostingMiScoreThreshold(
    ThresholdParams params,
  );
}

class CostingMiScoreRemoteDataSourceImpl
    implements CostingMiScoreRemoteDataSource {
  @override
  Future<CostingMiScoreResponseModel> getCostingMiScore(
    GetDataByOrganizationParams params,
  ) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.costingMiScoreByOrganization),
        headers: {'Authorization': 'Bearer ${params.accessToken}'},
        body: {
          'orgId': params.orgId,
          'startDate': params.startDate,
          'endDate': params.endDate,
        },
      );
      log('status code getCostingMiScore: ${response.statusCode}');

      if (response.statusCode == 200) {
        log('response getCostingMiScore: ${response.body}');
        return CostingMiScoreResponseModel.fromJson(response.body);
      } else if (response.statusCode == 401) {
        log('response getCostingMiScore: ${response.body}');
        return CostingMiScoreResponseModel.fromJson(response.body);
      } else {
        throw Exception('Unexpected error');
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CostingMiScoreThresholdResponseModel> getCostingMiScoreThreshold(
    ThresholdParams params,
  ) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.thresholdSettings),
        headers: {'Authorization': 'Bearer ${params.accessToken}'},
        body: {
          'orgId': params.orgId,
          'startDate': params.startDate,
          'endDate': params.endDate,
          'category': params.category,
        },
      );
      log('status code getCostingMiScoreThreshold: ${response.statusCode}');

      if (response.statusCode == 200) {
        log('response getCostingMiScoreThreshold: ${response.body}');
        return CostingMiScoreThresholdResponseModel.fromJson(response.body);
      } else if (response.statusCode == 401) {
        log('response getCostingMiScoreThreshold: ${response.body}');
        return CostingMiScoreThresholdResponseModel.fromJson(response.body);
      } else {
        throw Exception('Unexpected error');
      }
    } catch (e) {
      rethrow;
    }
  }
}
