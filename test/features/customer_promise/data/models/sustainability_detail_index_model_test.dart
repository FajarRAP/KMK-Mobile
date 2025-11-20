import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/customer_promise/data/models/sustainability_detail_index_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/sustainability_detail_index_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  group('sustainability detail index model test', () {
    final tSustainabilityDetailIndexModel = SustainabilityDetailIndexModel(
      indexName: 'Leadership acknowledgement of Hoshin Kanri process ',
      target: '10.0000',
      result: '6.0000',
      resultLabel: '',
      achievement: '60.00%',
    );

    test('should be a subclass of SustainabilityDetailIndexEntity', () {
      expect(tSustainabilityDetailIndexModel,
          isA<SustainabilityDetailIndexEntity>());
    });

    test('should not bring implementation details', () {
      expect(tSustainabilityDetailIndexModel.toEntity(),
          isA<SustainabilityDetailIndexEntity>());
      expect(tSustainabilityDetailIndexModel.toEntity(),
          isNot(isA<SustainabilityDetailIndexModel>()));
    });

    test('should return valid model from json', () {
      // arrange
      final jsonString = fixtureReader(
          'customer_promise/models/sustainability_detail_index.json');
      final json = jsonDecode(jsonString);

      // act
      final result = SustainabilityDetailIndexModel.fromJson(json);

      // assert
      expect(result.toEntity(), tSustainabilityDetailIndexModel.toEntity());
    });
  });
}
