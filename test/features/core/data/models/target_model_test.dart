import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/core/data/models/target_model.dart';
import 'package:kmk/core/domain/entities/target_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  final tTargetModel = TargetModel(
    organizationId: 'K1',
    periodMonth: '2025-08',
    category: 'CoNCP',
    targetName: 'CoNCP',
    yearTarget: 0,
    monthTarget: .0567,
  );
  group('target model test', () {
    test('should be a subclass of TargetEntity', () {
      expect(tTargetModel, isA<TargetEntity>());
    });

    test('should return valid model from json', () {
      // arrange
      final jsonString = fixtureReader('core/models/target.json');
      final json = jsonDecode(jsonString);

      // act
      final result = TargetModel.fromJson(json);

      // assert
      expect(result, tTargetModel);
    });

    test('should return model from entity', () {
      // act
      final result = TargetModel.fromEntity(tTargetModel);

      // assert
      expect(result, isA<TargetModel>());
      expect(result, tTargetModel);
    });

    test('should not bring implementation details', () {
      expect(tTargetModel.toEntity(), isNot(isA<TargetModel>()));
      expect(tTargetModel.toEntity(), isA<TargetEntity>());
    });
  });
}
