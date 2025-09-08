import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:kmk/core/configs/constants/hive_box.dart';
import 'package:kmk/features/auth/data/models/access_credentials_model.dart';
import 'package:kmk/features/auth/data/models/employee_data_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveAccessToken(String accessToken);
  Future<void> saveEmployeeData(EmployeeDataModel employeeData);
  Future<void> saveAcccessList(AccessCredentialsModel accessCredentials);
  Future<void> saveRememberMe(bool rememberMe);
  bool? getRememberMe();
  String? getAccessToken();
  String? getOrganizationId();
  AccessCredentialsModel? getAccessCridentials();
  Future<void> clearAllBoxes();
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
    await employeeBox.put(HiveBox.getAccessCredentialsKey, accessList);
  }

  @override
  String? getAccessToken() {
    final accessTokenBox = hive.box(HiveBox.accessTokenBox);
    return accessTokenBox.get(HiveBox.getAccessTokenKey);
  }

  @override
  Future<void> clearAllBoxes() async {
    // Clear access token box
    final accessTokenBox = hive.box(HiveBox.accessTokenBox);
    await accessTokenBox.clear();

    // Clear employee box
    final employeeBox = hive.box(HiveBox.employeeBox);
    await employeeBox.clear();
  }

  @override
  AccessCredentialsModel? getAccessCridentials() {
    final employeeBox = hive.box(HiveBox.employeeBox);
    return employeeBox.get(HiveBox.getAccessCredentialsKey);
  }

  @override
  Future<void> saveRememberMe(bool rememberMe) {
    final employeeBox = hive.box(HiveBox.employeeBox);
    return employeeBox.put(HiveBox.getRememberMeKey, rememberMe);
  }

  @override
  bool? getRememberMe() {
    final employeeBox = hive.box(HiveBox.employeeBox);
    return employeeBox.get(HiveBox.getRememberMeKey);
  }

  @override
  String? getOrganizationId() {
    final employeeBox = hive.box(HiveBox.employeeBox);
    final EmployeeDataModel employeeData = employeeBox.get(
      HiveBox.getEmployeeDataKey,
    );
    return employeeData.orgId;
  }
}
