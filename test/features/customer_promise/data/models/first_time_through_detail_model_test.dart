import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/customer_promise/data/models/first_time_through_detail_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_detail_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  const tFirstTimeThroughDetailModel = FirstTimeThroughDetailModel(
    name: 'name',
    rate: "rate",
    result: 0,
    plan: 0,
  );

  group(
    'first time through detail model test',
    () {
      test('should be a subclass of FirstTimeThroughDetailEntity', () {
        expect(
            tFirstTimeThroughDetailModel, isA<FirstTimeThroughDetailEntity>());
      });

      test('should not bring implementation details', () {
        expect(tFirstTimeThroughDetailModel.toEntity(),
            isNot(isA<FirstTimeThroughDetailModel>()));
      });

      test(
        'should return valid model from json',
        () {
          // arrange
          final jsonString =
              fixtureReader('customer_promise/first_time_through_detail.json');
          final json = jsonDecode(jsonString);

          // act
          final result = FirstTimeThroughDetailModel.fromJson(json);

          // assert
          expect(result, isA<FirstTimeThroughDetailModel>());
        },
      );
    },
  );
}
