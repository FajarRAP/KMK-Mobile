import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../../core/enums/enums.dart';
import '../../../../../core/error/failure.dart';
import '../models/setting_ratio_by_building_response_model.dart';
import '../models/setting_ratio_by_organization_response_model.dart';
import '../models/setting_ratio_threshold_response_model.dart';

abstract class SettingRatioRemoteDataSource {
  Future<Either<Failure, SettingRatioByOrganizationResponseModel>>
      getSettingRatioByOrganization(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  );
  Future<Either<Failure, SettingRatioByBuildingResponseModel>>
      getSettingRatioByBuilding(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  );
  Future<Either<Failure, SettingRatioThresholdResponseModel>>
      getSettingRatioThreshold(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  );
}

class SettingRatioRemoteDataSourceImpl extends SettingRatioRemoteDataSource {
  @override
  Future<Either<Failure, SettingRatioByBuildingResponseModel>>
      getSettingRatioByBuilding(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  ) async {
    final url = Uri.parse(
      'https://api.kmk.co.id/api/settingRatio/getDataByBuilding',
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
      'status code /settingRatio/getDataByBuilding: ${response.statusCode}, ${response.body}',
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getSettingRatioByBuilding: $dataBody');

      return Right(SettingRatioByBuildingResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getSettingRatioByBuilding: $dataBody');

      final settingRatioByBuildingResponseModel =
          SettingRatioByBuildingResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: settingRatioByBuildingResponseModel.message!,
          code: settingRatioByBuildingResponseModel.code,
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
  Future<Either<Failure, SettingRatioByOrganizationResponseModel>>
      getSettingRatioByOrganization(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  ) async {
    final url = Uri.parse(
      'https://api.kmk.co.id/api/settingRatio/getDataByOrg',
    );
    final header = {'Authorization': 'Bearer $accessToken'};
    final Map<String, dynamic> requestBody = {
      'orgId': orgId,
      'startDate': startDate,
      'endDate': endDate,
    };
    final response = await http.post(url, body: requestBody, headers: header);
    log(
      'status code /settingRatio/getDataByOrg: ${response.statusCode}, ${response.body}',
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getSettingRatioByOrganization: $dataBody');

      return Right(SettingRatioByOrganizationResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getSettingRatioByOrganization: $dataBody');

      final settingRatioByOrganizationResponseModel =
          SettingRatioByOrganizationResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: settingRatioByOrganizationResponseModel.message!,
          code: settingRatioByOrganizationResponseModel.code,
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
  Future<Either<Failure, SettingRatioThresholdResponseModel>>
      getSettingRatioThreshold(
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
      log('dataBody getSettingRatioThreshold: $dataBody');

      return Right(SettingRatioThresholdResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getSettingRatioThreshold: $dataBody');

      final settingRatioThresholdResponseModel =
          SettingRatioThresholdResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: settingRatioThresholdResponseModel.message!,
          code: settingRatioThresholdResponseModel.code,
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
