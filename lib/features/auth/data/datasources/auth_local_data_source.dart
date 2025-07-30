import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:kmk/core/configs/constants/hive_box.dart';
import 'package:kmk/features/auth/data/models/access_credentials_model.dart';
import 'package:kmk/features/auth/data/models/employee_data_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveAccessToken(String accessToken);
  Future<void> saveEmployeeData(EmployeeDataModel employeeData);
  Future<void> saveAcccessList(AccessCredentialsModel accessList);
  String? getAccessToken();
  Future<void> logout();
}

class AuthLocalDataSourceImpl extends AuthLocalDataSource {
  final HiveInterface hive;

  AuthLocalDataSourceImpl({required this.hive});

  @override
  Future<void> saveAccessToken(String accessToken) async {
    final accessTokenBox = hive.box(HiveBox.accessTokenBox);
    await accessTokenBox.put(HiveBox.getAccessTokenKey, accessToken);
  }

  @override
  Future<void> saveEmployeeData(EmployeeDataModel employeeData) async {
    final employeeBox = hive.box(HiveBox.employeeBox);
    await employeeBox.put(HiveBox.getEmployeeDataKey, employeeData);
  }

  @override
  Future<void> saveAcccessList(AccessCredentialsModel accessList) async {
    final employeeBox = hive.box(HiveBox.employeeBox);
    await employeeBox.put(HiveBox.getAccessListKey, accessList);
  }

  @override
  String? getAccessToken() {
    final accessTokenBox = hive.box(HiveBox.accessTokenBox);
    return accessTokenBox.get(HiveBox.getAccessTokenKey);
  }

  @override
  Future<void> logout() async {
    // Clear access token box
    final accessTokenBox = hive.box(HiveBox.accessTokenBox);
    await accessTokenBox.clear();

    // Clear employee box
    final employeeBox = hive.box(HiveBox.employeeBox);
    await employeeBox.clear();
  }
}
