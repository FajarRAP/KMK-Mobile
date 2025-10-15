import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/health_and_safety/data/models/audit_compliance_model.dart';
import 'package:kmk/features/health_and_safety/domain/entities/audit_compliance_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  const tAuditComplianceModel = AuditComplianceModel(
    category: '',
    details: [],
  );

  group(
    'audit compliance model test',
    () {
      test(
        'should be a subclass of audit compliance entity',
        () => expect(tAuditComplianceModel, isA<AuditComplianceEntity>()),
      );
      test(
        'should not bring implementation details',
        () => expect(tAuditComplianceModel.toEntity(),
            isNot(isA<AuditComplianceModel>())),
      );
      test(
        'should return a valid model from JSON',
        () {
          final jsonString =
              fixtureReader('health_and_safety/models/audit_compliance.json');
          final json = Map<String, dynamic>.from(jsonDecode(jsonString));

          final result = AuditComplianceModel.fromJson(json);

          expect(result, isA<AuditComplianceModel>());
        },
      );
    },
  );
}
