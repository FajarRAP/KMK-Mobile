import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/customer_promise/data/models/sustainability_model.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  final tSustainabilityModel = SustainabilityModel(
    organizationId: 'K1',
    index: 'index',
    buckets: [],
  );

  group(
    'sustainability model test',
    () {
      test(
        'should be a subclass of SustainabilityEntity',
        () => expect(tSustainabilityModel, isA<SustainabilityModel>()),
      );

      test(
        'should not bring implementation details',
        () => expect(
            tSustainabilityModel.toEntity(), isNot(isA<SustainabilityModel>())),
      );

      test(
        'should return valid model from json',
        () {
          final jsonString =
              fixtureReader('customer_promise/models/sustainabillity.json');
          final json = jsonDecode(jsonString);

          final result = SustainabilityModel.fromJson('K1', json);

          expect(result, isA<SustainabilityModel>());
        },
      );
    },
  );
}
