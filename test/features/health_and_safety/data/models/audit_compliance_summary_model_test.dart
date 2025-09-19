import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/health_and_safety/data/models/audit_compliance_summary_model.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  const tAuditComplianceSummary = AuditComplianceSummaryModel(
    dailyAudits: [],
    otherAudits: [],
  );

  group(
    'audit compliance summary model test',
    () {
      test(
        'should be a subclass of audit compliance summary entity',
        () =>
            expect(tAuditComplianceSummary, isA<AuditComplianceSummaryModel>()),
      );
      test(
        'should not bring implementation details',
        () => expect(tAuditComplianceSummary.toEntity(),
            isNot(isA<AuditComplianceSummaryModel>())),
      );
      test(
        'should return a valid model from JSON',
        () {
          final jsonString = fixtureReader(
              'health_and_safety/models/audit_compliance_summary.json');
          final json = Map<String, dynamic>.from(jsonDecode(jsonString));

          final result = AuditComplianceSummaryModel.fromJson(json);

          expect(result, isA<AuditComplianceSummaryModel>());
        },
      );
    },
  );
}
