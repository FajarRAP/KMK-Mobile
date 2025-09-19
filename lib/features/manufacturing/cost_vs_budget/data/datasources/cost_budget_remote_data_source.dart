import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../../core/enums/enums.dart';
import '../../../../../core/error/failure.dart';
import '../models/cost_budget_by_category_response_model.dart';
import '../models/cost_budget_by_organization_response_model.dart';
import '../models/cost_budget_threshold_response_model.dart';

abstract class CostBudgetRemoteDataSource {
  Future<Either<Failure, CostBudgetByOrganizationResponseModel>>
      getCostBudgetByOrganization(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  );
  Future<Either<Failure, CostBudgetByCategoryResponseModel>>
      getCostBudgetByCategory(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  );
  Future<Either<Failure, CostBudgetThresholdResponseModel>>
      getCostBudgetThreshold(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  );
}

class CostBudgetRemoteDataSourceImpl extends CostBudgetRemoteDataSource {
  @override
  Future<Either<Failure, CostBudgetByCategoryResponseModel>>
      getCostBudgetByCategory(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  ) async {
    final url = Uri.parse(
      'https://api.kmk.co.id/api/costing/getDataByCategory',
    );
    final header = {'Authorization': 'Bearer $accessToken'};
    final Map<String, dynamic> requestBody = {
      'orgId': orgId,
      'startDate': startDate,
      'endDate': endDate,
      'category': category,
    };
    final response = await http.post(url, body: requestBody, headers: header);
    log(
      'status code /costing/getDataByBuilding: ${response.statusCode}, ${response.body}',
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getCostBudgetByBuilding: $dataBody');

      return Right(CostBudgetByCategoryResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getCostBudgetByBuilding: $dataBody');

      final costBudgetByCategoryResponseModel =
          CostBudgetByCategoryResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: costBudgetByCategoryResponseModel.message!,
          code: costBudgetByCategoryResponseModel.code,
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
  Future<Either<Failure, CostBudgetByOrganizationResponseModel>>
      getCostBudgetByOrganization(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  ) async {
    final url = Uri.parse('https://api.kmk.co.id/api/costing/getDataByOrg');
    final header = {'Authorization': 'Bearer $accessToken'};
    final Map<String, dynamic> requestBody = {
      'orgId': orgId,
      'startDate': startDate,
      'endDate': endDate,
    };
    final response = await http.post(url, body: requestBody, headers: header);
    log(
      'status code /costing/getDataByOrg: ${response.statusCode}, ${response.body}',
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getCostBudgetByOrganization: $dataBody');

      return Right(CostBudgetByOrganizationResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getCostBudgetByOrganization: $dataBody');

      final costBudgetByOrganizationResponseModel =
          CostBudgetByOrganizationResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: costBudgetByOrganizationResponseModel.message!,
          code: costBudgetByOrganizationResponseModel.code,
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
  Future<Either<Failure, CostBudgetThresholdResponseModel>>
      getCostBudgetThreshold(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  ) async {
    final url = Uri.parse('https://api.kmk.co.id/api/basic/threshold');
    final header = {'Authorization': 'Bearer $accessToken'};
    final Map<String, dynamic> requestBody = {
      'orgId': orgId,
      'startDate': startDate,
      'endDate': endDate,
      'category': category,
    };
    final response = await http.post(url, body: requestBody, headers: header);
    log(
      'status code /basic/threshold: ${response.statusCode}, ${response.body}',
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getCostBudgetThreshold: $dataBody');

      return Right(CostBudgetThresholdResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getCostBudgetThreshold: $dataBody');

      final costBudgetThresholdResponseModel =
          CostBudgetThresholdResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: costBudgetThresholdResponseModel.message!,
          code: costBudgetThresholdResponseModel.code,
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
