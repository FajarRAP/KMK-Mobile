import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/customer_promise/data/models/bucket_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/bucket_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  final tBucketModel = BucketModel(
    name: 'name',
    rate: 'rate',
    groups: [],
  );
  group(
    'bucket model test',
    () {
      test(
        'should be a subclass of BucketEntity',
        () => expect(tBucketModel, isA<BucketEntity>()),
      );
      test(
        'should not bring implementation details',
        () => expect(tBucketModel.toEntity(), isNot(isA<BucketModel>())),
      );
      test(
        'should return a valid model from JSON',
        () {
          final jsonString =
              fixtureReader('customer_promise/models/bucket.json');
          final json = jsonDecode(jsonString);

          final result = BucketModel.fromJson(json);

          expect(result, isA<BucketModel>());
        },
      );
    },
  );
}
