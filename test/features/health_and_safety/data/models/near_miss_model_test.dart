import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/health_and_safety/data/models/near_miss_by_org/near_miss_model.dart';
import 'package:kmk/features/health_and_safety/domain/entities/near_miss_by_org/near_miss_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  const tNearMisslModel = NearMissModel(
    opened: 0,
    closed: 0,
    details: [],
  );

  group(
    'near miss model test',
    () {
      test(
        'should be a subclass of near miss entity',
        () => expect(tNearMisslModel, isA<NearMissEntity>()),
      );
      test(
        'should not bring implementation details',
        () => expect(tNearMisslModel.toEntity(), isNot(isA<NearMissModel>())),
      );
      test(
        'should return a valid model from JSON',
        () {
          final jsonString =
              fixtureReader('health_and_safety/models/near_miss.json');
          final json = jsonDecode(jsonString);

          final result = NearMissModel.fromJson(json);

          expect(result, isA<NearMissModel>());
        },
      );
    },
  );
}
