import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/dashboard/data/models/summary_model.dart';
import 'package:kmk/features/dashboard/domain/entities/summary_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  const tSummaryModel = SummaryModel(
    name: 'production',
    rate: '99.04%',
    result: '1519479',
    target: '1534282',
    lastResult: '99%',
  );

  group('Summary model test', () {
    test('should be a subclass of SummaryEntity', () {
      expect(tSummaryModel, isA<SummaryEntity>());
    });

    test('should not bring implementation details', () {
      expect(tSummaryModel.toEntity(), isA<SummaryEntity>());
      expect(tSummaryModel.toEntity(), isNot(isA<SummaryModel>()));
    });

    test('should return valid model from json', () {
      // arrange
      final jsonString = fixtureReader('dashboard/models/summary.json');
      final json = Map<String, dynamic>.from(jsonDecode(jsonString));

      // act
      final result = SummaryModel.fromJson(
        json.entries.first.key,
        json.entries.first.value,
      );

      // assert
      expect(result.toEntity(), tSummaryModel.toEntity());
    });
  });
}
