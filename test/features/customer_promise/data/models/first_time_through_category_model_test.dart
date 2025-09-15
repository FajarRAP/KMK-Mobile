import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/customer_promise/data/models/first_time_through_category_model.dart';
import 'package:kmk/features/customer_promise/data/models/quality_report_detail_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_category_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  const tQualityReportDetailModel = QualityReportDetailModel(
    name: 'name',
    rate: 'rate',
    result: 0,
    plan: 0,
  );
  const tFirstTimeThroughModel = FirstTimeThroughCategoryModel(
    report: tQualityReportDetailModel,
    details: [],
  );
  group(
    'first time through category model test',
    () {
      test('should be a subclass of FirstTimeThroughCategoryEntity', () {
        expect(tFirstTimeThroughModel, isA<FirstTimeThroughCategoryEntity>());
      });

      test('should not bring implementation details', () {
        expect(tFirstTimeThroughModel.toEntity(),
            isNot(isA<FirstTimeThroughCategoryModel>()));
      });

      test('should create a valid model from JSON', () {
        final jsonString = fixtureReader(
            'customer_promise/success_get_first_time_through_by_category.json');
        final json = jsonDecode(jsonString);
        final contents = List<Map<String, dynamic>>.from(json['data']);

        final model =
            contents.map(FirstTimeThroughCategoryModel.fromJson).toList();

        expect(model, isA<List<FirstTimeThroughCategoryModel>>());
      });
    },
  );
}
