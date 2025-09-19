import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/production/data/models/production_by_building_response_model.dart';
import 'package:kmk/features/manufacturing/production/data/models/production_by_organization_response_model.dart';
import 'package:kmk/features/manufacturing/production/data/models/production_threshold_response_model.dart';

abstract class ProductionRemoteDataSource {
  Future<Either<Failure, ProductionByOrganizationResponseModel>>
      getProductionByOrganizationId(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    // String periodCategory,
  );
  Future<Either<Failure, ProductionByBuildingResponseModel>>
      getProductionByBuilding(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  );
  Future<Either<Failure, ProductionThresholdResponseModel>>
      getProductionThreshold(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  );
}

class ProductionRemoteDataSourceImpl extends ProductionRemoteDataSource {
  @override
  Future<Either<Failure, ProductionByOrganizationResponseModel>>
      getProductionByOrganizationId(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    // String periodCategory,
  ) async {
    log('token: $accessToken');

    final url = Uri.parse('https://api.kmk.co.id/api/production/getDataByOrg');
    final header = {'Authorization': 'Bearer $accessToken'};
    final Map<String, dynamic> requestBody = {
      'orgId': orgId,
      'startDate': startDate,
      'endDate': endDate,
      // 'periodCategory': periodCategory,
    };
    final response = await http.post(url, body: requestBody, headers: header);
    log(
      'status code /production/getDataByOrg: ${response.statusCode}, ${response.body}',
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getProductionByOrganizationId: $dataBody');

      return Right(ProductionByOrganizationResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getProductionByOrganizationId: $dataBody');

      final productionByOrganizationResponseModel =
          ProductionByOrganizationResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: productionByOrganizationResponseModel.message!,
          code: productionByOrganizationResponseModel.code,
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
  Future<Either<Failure, ProductionByBuildingResponseModel>>
      getProductionByBuilding(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  ) async {
    log('token: $accessToken');

    final url = Uri.parse(
      'https://api.kmk.co.id/api/production/getDataByBuilding',
    );
    final header = {'Authorization': 'Bearer $accessToken'};
    final Map<String, dynamic> requestBody = {
      'orgId': orgId,
      'startDate': startDate,
      'endDate': endDate,
      'building': building,
    };
    final response = await http.post(url, body: requestBody, headers: header);
    log(
      'status code /production/getDataByBuilding: ${response.statusCode}, ${response.body}',
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getProductionByBuilding: $dataBody');

      return Right(ProductionByBuildingResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getProductionByBuilding: $dataBody');

      final productionByBuildingResponseModel =
          ProductionByBuildingResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: productionByBuildingResponseModel.message!,
          code: productionByBuildingResponseModel.code,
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
  Future<Either<Failure, ProductionThresholdResponseModel>>
      getProductionThreshold(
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
      log('dataBody getProductionThreshold: $dataBody');

      return Right(ProductionThresholdResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getProductionThreshold: $dataBody');

      final productionThresholdResponse =
          ProductionThresholdResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: productionThresholdResponse.message!,
          code: productionThresholdResponse.code,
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
