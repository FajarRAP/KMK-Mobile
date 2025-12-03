import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/customer_promise/data/models/quality_report_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/quality_report_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  final tQualityReportModel = QualityReportModel(
    rate: 'rate',
    result: 0,
    plan: 0,
    details: [],
  );

  group('quality report model test', () {
    test('should be a subclass of QualityReportEntity', () {
      expect(tQualityReportModel, isA<QualityReportEntity>());
    });

    test('should not bring implementation details', () {
      expect(tQualityReportModel.toEntity(),
          isNot(isA<QualityReportModel>()));
    });

    test(
      'should return valid model from json',
      () {
        // arrange
        final jsonString =
            fixtureReader('customer_promise/models/quality_report.json');
        final json = jsonDecode(jsonString);

        // act
        final result = QualityReportModel.fromJson(json);

        // assert
        expect(result, isA<QualityReportModel>());
      },
    );
  });
}
