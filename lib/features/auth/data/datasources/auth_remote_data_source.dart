import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/user_access_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../models/login_response_model.dart';
import '../models/user_access_model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login(LoginUseCaseParams params);
  Future<UserAccessEntity> fetchUserAccess();
}

class AuthRemoteDataSourcesImpl extends AuthRemoteDataSource {
  AuthRemoteDataSourcesImpl({required this.client});

  final Dio client;
  @override
  Future<UserAccessEntity> fetchUserAccess() async {
    try {
      final response = await client.post('auth');
      final contents = List.from(response.data['data']);

      return UserAccessModel.fromJson(contents.first).toEntity();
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

  @override
  Future<LoginResponseModel> login(LoginUseCaseParams params) async {
    try {
      final response = await client.post(
        'login',
        data: {
          'uId': params.userId,
          'password': params.password,
          'rememberMe': params.rememberMe ? 'Y' : 'N',
        },
      );

      return LoginResponseModel.fromJson(response.data['data']);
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
