import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/health_and_safety/data/models/audit_compliance_detail_model.dart';
import 'package:kmk/features/health_and_safety/domain/entities/audit_compliance_detail_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  final tAuditComplianceDetailModel = AuditComplianceDetailModel(
    name: 'COSMA 1ST QUARTER',
    result: 'Comply',
  );

  group(
    'audit compliance detail model test',
    () {
      test(
        'should be a subclass of audit compliance detail entity',
        () => expect(
            tAuditComplianceDetailModel, isA<AuditComplianceDetailEntity>()),
      );
      test(
        'should not bring implementation details',
        () => expect(tAuditComplianceDetailModel.toEntity(),
            isNot(isA<AuditComplianceDetailModel>())),
      );
      test(
        'should return a valid model from JSON',
        () {
          final jsonString = fixtureReader(
              'health_and_safety/models/audit_compliance_detail.json');
          final json = jsonDecode(jsonString);

          final result = AuditComplianceDetailModel.fromJson(json);

          expect(result, isA<AuditComplianceDetailModel>());
        },
      );
    },
  );
}
