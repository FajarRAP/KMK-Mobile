import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../models/auth_response_model.dart';
import '../models/login_response_model.dart';
import 'auth_local_data_source.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login(LoginParams params);
  Future<Either<Failure, AuthResponseModel>> getAccessCredentials();
}

class AuthRemoteDataSourceImpl extends AuthRemoteDataSource {
  final AuthLocalDataSource authLocalDataSource;

  AuthRemoteDataSourceImpl({required this.authLocalDataSource});

  @override
  Future<LoginResponseModel> login(LoginParams params) async {
    final url = Uri.parse('https://api.kmk.co.id/api/login');
    final Map<String, dynamic> requestBody = {
      'uId': params.userId,
      'password': params.password,
      'rememberMe': params.rememberMe ? 'Y' : 'N',
    };
    final response = await http.post(url, body: requestBody);

    final Map<String, dynamic> dataBody = jsonDecode(response.body);
    log('dataBody login: $dataBody');

    return LoginResponseModel.fromJson(dataBody);
  }

  @override
  Future<Either<Failure, AuthResponseModel>> getAccessCredentials() async {
    final accessToken = authLocalDataSource.getAccessToken();
    log('accessToken: $accessToken');

    final url = Uri.parse('https://api.kmk.co.id/api/auth');
    final header = {'Authorization': 'Bearer $accessToken'};
    final response = await http.post(url, headers: header);
    log('response getAccessList: ${response.statusCode}, ${response.body}');

    if (response.statusCode == 200) {
      final Map<String, dynamic> dataBody = jsonDecode(response.body);

      return Right(AuthResponseModel.fromJson(dataBody));
    } else {
      return Left(Failure(message: 'Token expired', code: response.statusCode));
    }
  }
}
