import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/customer_promise/data/models/group_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/group_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  final tGroupModel = GroupModel(
    achievement: 'achievement',
    actual: 'actual',
    format: 'format',
    name: 'name',
    target: 'target',
    details: ['detail1', 'detail2'],
  );

  group(
    'group model test',
    () {
      test(
        'should be a subclass of GroupEntity',
        () => expect(tGroupModel, isA<GroupEntity>()),
      );
      test(
        'should not bring implementation details',
        () => expect(tGroupModel.toEntity(), isNot(isA<GroupModel>())),
      );
      test(
        'should return a valid model from JSON',
        () {
          final jsonString =
              fixtureReader('customer_promise/models/group.json');
          final json = jsonDecode(jsonString);

          final result = GroupModel.fromJson(json);

          expect(result, isA<GroupModel>());
        },
      );
    },
  );
}
