import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/customer_promise/data/models/first_time_through_model.dart';
import 'package:kmk/features/customer_promise/data/models/quality_report_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  const tQualityReportModel = QualityReportModel(
    rate: 'rate',
    result: 0,
    plan: 0,
    details: [],
  );
  const tFirstTimeThroughModel = FirstTimeThroughModel(
    organizationId: 'K1',
    firstTimeThrough: tQualityReportModel,
    bottom: tQualityReportModel,
  );

  group('first time through model test', () {
    test('should be a subclass of FirstTimeThroughEntity', () {
      expect(tFirstTimeThroughModel, isA<FirstTimeThroughEntity>());
    });

    test('should not bring implementation details', () {
      expect(tFirstTimeThroughModel.toEntity(),
          isNot(isA<FirstTimeThroughModel>()));
    });

    test(
      'should return valid model from json',
      () {
        // arrange
        final jsonString =
            fixtureReader('customer_promise/models/first_time_through.json');
        final json = jsonDecode(jsonString);

        // act
        final result = FirstTimeThroughModel.fromJson('K1', json);

        // assert
        expect(result, isA<FirstTimeThroughModel>());
      },
    );
  });
}
