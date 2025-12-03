import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/customer_promise/data/models/quality_report_detail_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/quality_report_detail_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  final tQualityReportDetailModel = QualityReportDetailModel(
    name: 'name',
    rate: 'rate',
    result: 0,
    plan: 0,
  );

  group(
    'quality report detail model test',
    () {
      test('should be a subclass of QualityReportDetailEntity', () {
        expect(tQualityReportDetailModel, isA<QualityReportDetailEntity>());
      });

      test('should not bring implementation details', () {
        expect(tQualityReportDetailModel.toEntity(),
            isNot(isA<QualityReportDetailModel>()));
      });

      test(
        'should return valid model from json',
        () {
          // arrange
          final jsonString = fixtureReader(
              'customer_promise/models/quality_report_detail.json');
          final json = jsonDecode(jsonString);

          // act
          final result = QualityReportDetailModel.fromJson(json);

          // assert
          expect(result, isA<QualityReportDetailModel>());
        },
      );
    },
  );
}
