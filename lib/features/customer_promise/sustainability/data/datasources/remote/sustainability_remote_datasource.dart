import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:kmk/features/customer_promise/sustainability/data/models/threshold/sustainability_threshold_response_model.dart';

import '../../../../../../core/configs/constants/api_endpoints.dart';
import '../../../../../../core/params/params.dart';
import '../../models/by_organization/sustainability_by_organization_response_model.dart';

abstract class SustainabilityRemoteDataSource {
  Future<SustainabilityByOrganizationResponseModel>
  getSustainabilityByOrganization(GetDataByOrganizationParams params);
  Future<SustainabilityThresholdResponseModel> getSustainabilityThresholds(
    ThresholdParams params,
  );
}

class SustainabilityRemoteDatasourceImpl
    extends SustainabilityRemoteDataSource {
  @override
  Future<SustainabilityByOrganizationResponseModel>
  getSustainabilityByOrganization(GetDataByOrganizationParams params) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.sustainabilityByOrganization),
        headers: {'Authorization': 'Bearer ${params.accessToken}'},
        body: {
          'orgId': params.orgId,
          'startDate': params.startDate,
          'endDate': params.endDate,
        },
      );
      log(
        'status code getSustainabilityByOrganization: ${response.statusCode}',
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        log('response getSustainabilityByOrganization: $responseBody');
        return SustainabilityByOrganizationResponseModel.fromJson(responseBody);
      } else if (response.statusCode == 401) {
        final responseBody = jsonDecode(response.body);
        log('response getSustainabilityByOrganization: $responseBody');
        return SustainabilityByOrganizationResponseModel.fromJson(responseBody);
      } else {
        throw Exception('Unexpected error');
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<SustainabilityThresholdResponseModel> getSustainabilityThresholds(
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
      log('status code getSustainabilityThresholds: ${response.statusCode}');
      log('response getSustainabilityThresholds: ${response.body}');

      if (response.statusCode == 200) {
        return SustainabilityThresholdResponseModel.fromJson(response.body);
      } else if (response.statusCode == 401) {
        return SustainabilityThresholdResponseModel.fromJson(response.body);
      } else {
        throw Exception('Unexpected error');
      }
    } catch (e) {
      rethrow;
    }
  }
}
