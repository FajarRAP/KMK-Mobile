import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/health_and_safety/data/models/near_miss_by_org/near_miss_detail_model.dart';
import 'package:kmk/features/health_and_safety/domain/entities/near_miss_by_org/near_miss_detail_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  final tNearMissDetailModel = NearMissDetailModel(
    location: 'location',
    opened: 0,
    closed: 0,
  );
  group(
    'near miss detail model test',
    () {
      test(
        'should be a subclass of near miss detail entity',
        () => expect(tNearMissDetailModel, isA<NearMissDetailEntity>()),
      );
      test(
        'should not bring implementation details',
        () => expect(
            tNearMissDetailModel.toEntity(), isNot(isA<NearMissDetailModel>())),
      );
      test(
        'should return a valid model from JSON',
        () {
          final jsonString =
              fixtureReader('health_and_safety/models/near_miss_detail.json');
          final json = jsonDecode(jsonString);

          final result = NearMissDetailModel.fromJson(json);

          expect(result, isA<NearMissDetailModel>());
        },
      );
    },
  );
}
