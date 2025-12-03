import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/customer_promise/data/models/sustainability_detail_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/sustainability_detail_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/sustainability_detail_index_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  group('sustainability detail model test', () {
    const tSustainabilityDetailIndices = <SustainabilityDetailIndexEntity>[
      SustainabilityDetailIndexEntity(
        indexName: 'Leadership acknowledgement of Hoshin Kanri process ',
        target: '10.0000',
        result: '6.0000',
        resultLabel: '',
        achievement: '60.00%',
      ),
      SustainabilityDetailIndexEntity(
        indexName:
            'Leadership acknowledgement of multi-year safety strategy/priorities',
        target: '10.0000',
        result: '8.0000',
        resultLabel: '',
        achievement: '80.00%',
      ),
      SustainabilityDetailIndexEntity(
        indexName:
            'Leadership engagement in safety issue identification & resolution',
        target: '10.0000',
        result: '8.0000',
        resultLabel: '',
        achievement: '80.00%',
      ),
      SustainabilityDetailIndexEntity(
        indexName:
            'Leadership engagement in safety visibility & monitoring & compliance',
        target: '10.0000',
        result: '6.0000',
        resultLabel: '',
        achievement: '60.00%',
      ),
      SustainabilityDetailIndexEntity(
        indexName: 'Leadership safety awareness & execution',
        target: '10.0000',
        result: '7.0000',
        resultLabel: '',
        achievement: '70.00%',
      ),
      SustainabilityDetailIndexEntity(
        indexName: 'Leadership safety mission/vision recognition',
        target: '10.0000',
        result: '10.0000',
        resultLabel: '',
        achievement: '100.00%',
      ),
      SustainabilityDetailIndexEntity(
        indexName: 'Safety included in performance evaluation',
        target: '10.0000',
        result: '4.0000',
        resultLabel: '',
        achievement: '40.00%',
      ),
    ];
    final tSustainabilityDetailModel = SustainabilityDetailModel(
      categoryName: 'Leadership Engagement and Accountability',
      total: '10.0000',
      format: '%',
      indices: tSustainabilityDetailIndices,
    );

    test('should be a subclass of SustainabilityDetailEntity', () {
      expect(tSustainabilityDetailModel, isA<SustainabilityDetailEntity>());
    });

    test('should not bring implementation details', () {
      expect(
        tSustainabilityDetailModel.toEntity(),
        isA<SustainabilityDetailEntity>(),
      );
      expect(
        tSustainabilityDetailModel.toEntity(),
        isNot(isA<SustainabilityDetailModel>()),
      );
    });

    test('should return valid model from json', () {
      // arrange
      final jsonString = fixtureReader(
        'customer_promise/models/sustainability_detail.json',
      );
      final json = jsonDecode(jsonString);

      // act
      final result = SustainabilityDetailModel.fromJson(json);

      // assert
      expect(result.toEntity(), tSustainabilityDetailModel.toEntity());
    });
  });
}
