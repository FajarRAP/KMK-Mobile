import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/auth/data/models/user_access_model.dart';
import 'package:kmk/features/auth/data/models/user_model.dart';
import 'package:kmk/features/auth/domain/entities/user_entity.dart';

import '../../../fixtures/fixture_reader.dart';

void main() {
  const tUserAccessModel = UserAccessModel(
    production: false,
    settingRatio: false,
    fotp: false,
    ftt: false,
    concp: false,
    sustainability: false,
    miScore: false,
    accidents: false,
    nearmiss: false,
    compliance: false,
    costBudget: false,
  );

  const tUserModel = UserModel(
      organizationId: 'organizationId',
      companyType: 'companyType',
      employeeNumber: 'employeeNumber',
      employeeName: 'employeeName',
      departmentDetail: null,
      departmentName: null,
      jobName: null,
      levelName: null,
      profilePicture: null,
      sex: null,
      access: tUserAccessModel);
  group('user model test', () {
    test('should be a subclass of UserEntity', () {
      expect(tUserModel, isA<UserEntity>());
    });

    test('should not bring implementation details', () {
      expect(tUserModel.toEntity(), isA<UserEntity>());
      expect(tUserModel.toEntity(), isNot(isA<UserModel>()));
    });

    test('should return valid model from json', () {
      // arrange
      final jsonString = fixtureReader('auth/models/user.json');
      final json = jsonDecode(jsonString);

      // act
      final result = UserModel.fromJson(json);

      // assert
      expect(result.toEntity(), isA<UserEntity>());
    });

    test('should return valid model from local storage json', () {
      // arrange
      final jsonString = fixtureReader('auth/models/user_local.json');
      final json = jsonDecode(jsonString);

      // act
      final result = UserModel.fromLocalJson(json);

      // assert
      expect(result.toEntity(), isA<UserEntity>());
    });

    test('should return Map<String, dynamic> to json', () {
      // act
      final result = tUserModel.toJson();

      // assert
      final expectedJsonMap = {
        'orgId': 'organizationId',
        'compType': 'companyType',
        'empNo': 'employeeNumber',
        'empName': 'employeeName',
        'sex': null,
        'deptNm': null,
        'deptDetail': null,
        'jobName': null,
        'levelName': null,
        'profilePicture': null,
        'access': tUserAccessModel.toJson(),
      };

      expect(result, expectedJsonMap);
      expect(jsonEncode(result), isA<String>());
    });
  });
}
