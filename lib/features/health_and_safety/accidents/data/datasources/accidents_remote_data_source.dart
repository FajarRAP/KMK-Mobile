import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/features/health_and_safety/accidents/data/models/accidents/accidents_response_model.dart';
import 'package:kmk/features/health_and_safety/accidents/data/models/threshold/accidents_threshold_response_model.dart';

abstract class AccidentsRemoteDataSource {
  Future<Either<Failure, AccidentsResponseModel>> getAccidentsByOrganization(
    GetDataByOrganizationParams params,
  );
  Future<Either<Failure, AccidentsThresholdResponseModel>>
      getAccidentsThreshold(ThresholdParams params);
}

class AccidentsRemoteDataSourceImpl extends AccidentsRemoteDataSource {
  @override
  Future<Either<Failure, AccidentsResponseModel>> getAccidentsByOrganization(
    GetDataByOrganizationParams params,
  ) async {
    final url = Uri.parse(
      'https://api.kmk.co.id/api/hseAccidents/getDataByOrg',
    );
    final header = {'Authorization': 'Bearer ${params.accessToken}'};
    final Map<String, dynamic> requestBody = {
      'orgId': params.orgId,
      'startDate': params.startDate,
      'endDate': params.endDate,
    };

    final response = await http.post(url, body: requestBody, headers: header);
    log(
      'status code /hseAccidents/getDataByOrg: ${response.statusCode}, ${response.body}',
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getAccidentsByOrganization: $dataBody');

      return Right(AccidentsResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getAccidentsByOrganization: $dataBody');

      final accidentsResponseModel = AccidentsResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: accidentsResponseModel.message!,
          code: accidentsResponseModel.code,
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
  Future<Either<Failure, AccidentsThresholdResponseModel>>
      getAccidentsThreshold(ThresholdParams params) async {
    final url = Uri.parse('https://api.kmk.co.id/api/basic/threshold');
    final header = {'Authorization': 'Bearer ${params.accessToken}'};
    final Map<String, dynamic> requestBody = {
      'orgId': params.orgId,
      'startDate': params.startDate,
      'endDate': params.endDate,
      'category': params.category,
    };
    final response = await http.post(url, body: requestBody, headers: header);
    log(
      'status code /basic/threshold: ${response.statusCode}, ${response.body}',
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getAccidentsThreshold: $dataBody');

      return Right(AccidentsThresholdResponseModel.fromJson(dataBody));
    } else if (response.statusCode == 401) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);
      log('dataBody getAccidentsThreshold: $dataBody');

      final accidentsThresholdResponseModel =
          AccidentsThresholdResponseModel.fromJson(dataBody);

      return Left(
        Failure(
          type: ErrorType.unauthorized,
          message: accidentsThresholdResponseModel.message!,
          code: accidentsThresholdResponseModel.code,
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
