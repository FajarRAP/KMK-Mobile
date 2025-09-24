import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/auth/data/models/user_access_model.dart';
import 'package:kmk/features/auth/domain/entities/user_access_entity.dart';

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
  group('user acceess model test', () {
    test('should be a subclass of UserAccessEntity', () {
      expect(tUserAccessModel, isA<UserAccessEntity>());
    });

    test('should not bring implementation details', () {
      expect(tUserAccessModel.toEntity(), isA<UserAccessEntity>());
      expect(tUserAccessModel.toEntity(), isNot(isA<UserAccessModel>()));
    });

    test('should return valid model from json', () {
      // arrange
      final jsonString = fixtureReader('auth/models/user_access.json');
      final json = jsonDecode(jsonString);

      // act
      final result = UserAccessModel.fromJson(json);

      // assert
      expect(result.toEntity(), isA<UserAccessEntity>());
    });

    test('should return Map<String, dynamic> to json', () {
      // act
      final result = tUserAccessModel.toJson();

      // assert
      final expectedJsonMap = {
        'production': false,
        'settingRatio': false,
        'fotp': false,
        'ftt': false,
        'concp': false,
        'sustainability': false,
        'miScore': false,
        'accidents': false,
        'nearmiss': false,
        'compliance': false,
        'costBudget': false,
      };

      // assert
      expect(result, expectedJsonMap);
      expect(jsonEncode(result), isA<String>());
    });
  });
}
