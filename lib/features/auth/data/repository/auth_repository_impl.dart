import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:hive_ce/hive.dart';

import '../../../../core/configs/constants/hive_box.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/data_model.dart';

class AuthRepositoryImpl extends AuthRepository {
  final AuthRemoteDataSource authRemoteDatasource;
  final AuthLocalDataSource authLocalDataSource;
  final HiveInterface hive;

  AuthRepositoryImpl({
    required this.authRemoteDatasource,
    required this.authLocalDataSource,
    required this.hive,
  });

  @override
  Future<Either<Failure, String>> login(LoginParams params) async {
    try {
      // Check internet
      final List<ConnectivityResult> connectivityResult = await (Connectivity()
          .checkConnectivity());

      if (connectivityResult.contains(ConnectivityResult.none)) {
        // No available network
      } else {
        // Available network
        // Get data from remote datasource
        final loginResponse = await authRemoteDatasource.login(params);
        log('loginResponse: ${loginResponse.toJson()}');

        // Check whether the login response return error or not
        if (loginResponse.error) {
          return Left(
            Failure(message: loginResponse.message!, code: loginResponse.code),
          );
        } else {
          final data = loginResponse.data;
          log('data: $data');

          if (data is DataModel) {
            if (params.rememberMe) {
              // Save access token to local storage
              await authLocalDataSource.saveAccessToken(data.accessToken);

              // Save employee data to local storage
              await authLocalDataSource.saveEmployeeData(data.employeeData);

              // Save access list to local storage
              await authLocalDataSource.saveAcccessList(data.accessList);
            } else {
              // Save employee data to local storage
              await authLocalDataSource.saveEmployeeData(data.employeeData);

              // Save access list to local storage
              await authLocalDataSource.saveAcccessList(data.accessList);
            }
          } else if (loginResponse.data is String) {
            //
          } else {
            //
          }
        }
      }
      return const Right('Login Berhasil');
    } catch (e) {
      return Left(Failure(message: 'Login error: $e'));
    }
  }

  @override
  Future<Either<Failure, String>> logout() async {
    try {
      await authLocalDataSource.logout();
      return const Right('Logout berhasil');
    } catch (e) {
      return Left(Failure(message: 'getAuthenticationStatus error: $e'));
    }
  }

  @override
  Future<Either<Failure, String>> getAccessCredentials() async {
    // Check internet
    final List<ConnectivityResult> connectivityResult = await Connectivity()
        .checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network
      return const Left(Failure(message: 'Koneksi terputus'));
    } else {
      // Available network
      // Get data from remote datasource
      final result = await authRemoteDatasource.getAccessCredentials();

      return result.fold(
        (failure) async {
          // Clear employee box
          final employeeBox = hive.box(HiveBox.employeeBox);
          await employeeBox.clear();
          log('employee box cleared');

          return Left(Failure(message: failure.message, code: failure.code));
        },
        (authResponse) async {
          // Check whether the login response return error or not
          if (authResponse.error) {
            return Left(
              Failure(message: authResponse.message!, code: authResponse.code),
            );
          } else {
            // Call login box
            final employeeBox = hive.box(HiveBox.employeeBox);

            // Get user data and store it in hive local storage
            final accessList = authResponse.data!.first;
            await employeeBox.put(HiveBox.getAccessListKey, accessList);

            return const Right('Auth Berhasil');
          }
        },
      );
    }
  }
}
