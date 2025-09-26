import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/health_and_safety/data/models/audit_finding_model.dart';
import 'package:kmk/features/health_and_safety/domain/entities/audit_finding_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  final tAuditFindingModel = AuditFindingModel(
    order: 1,
    description: 'description',
    area: 'area',
    actionPlan: 'actionPlan',
    personInCharge: 'personInCharge',
    status: 'status',
    date: DateTime.now(),
    dueDate: DateTime.now(),
  );

  group('audit finding model test', () {
    test('should be a subclass of AuditFindingEntity', () {
      expect(tAuditFindingModel, isA<AuditFindingEntity>());
    });

    test('should not bring implementation details', () {
      expect(tAuditFindingModel.toEntity(), isA<AuditFindingEntity>());
      expect(tAuditFindingModel.toEntity(), isNot(isA<AuditFindingModel>()));
    });

    test('should return valid model from json', () {
      // arrange
      final jsonString =
          fixtureReader('health_and_safety/models/audit_finding.json');
      final json = jsonDecode(jsonString);

      // act
      final result = AuditFindingModel.fromJson(json);

      // assert
      expect(result.toEntity(), isA<AuditFindingEntity>());
    });
  });
}
