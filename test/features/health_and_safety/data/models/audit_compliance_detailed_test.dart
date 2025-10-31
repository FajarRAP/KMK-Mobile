import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/health_and_safety/data/models/audit_compliance_detailed_model.dart';
import 'package:kmk/features/health_and_safety/domain/entities/audit_compliance_detailed_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  final tAuditComplianceDetailedModel = AuditComplianceDetailedModel(
    order: 1,
    date: '2025-08-07',
    description:
        'It was found that the UV machine cooling system required repair, and although mechanics had been informed, there was no evidence ensuring that the machine cover was properly installed before operation',
    area: 'Plant D7',
    actionPlan:
        'Communication to mechanics regarding the repair of the UV machine cooling system could be improved by establishing documented evidence and routine verification to ensure that the machine cover is always installed before operation',
    personInCharge: 'Mechanic Plant D7',
    dueDate: '2025-08-11',
    actionStatus: 'DONE',
    photoUrl: '3d80dd20db8eaeb820250908114234.sci',
    category: 'MESH',
    type: 'MESH August',
  );

  group(
    'audit compliance detail model test',
    () {
      test(
        'should be a subclass of audit compliance detail entity',
        () => expect(tAuditComplianceDetailedModel,
            isA<AuditComplianceDetailedEntity>()),
      );
      test(
        'should not bring implementation details',
        () => expect(tAuditComplianceDetailedModel.toEntity(),
            isNot(isA<AuditComplianceDetailedModel>())),
      );
      test(
        'should return a valid model from JSON',
        () {
          final jsonString = fixtureReader(
              'health_and_safety/models/audit_compliance_detailed.json');
          final json = jsonDecode(jsonString);

          final result = AuditComplianceDetailedModel.fromJson(json);

          expect(result, tAuditComplianceDetailedModel);
        },
      );
    },
  );
}
