import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/features/health_and_safety/data/models/daily_audit_compliance_model.dart';
import 'package:kmk/features/health_and_safety/domain/entities/daily_audit_compliance_entity.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  const tDailyAuditCompliance = DailyAuditComplianceModel(
    category: 'category',
    target: 'target',
    result: 'result',
    achievement: 'achievement',
  );

  group(
    'audit compliance model test',
    () {
      test(
        'should be a subclass of audit compliance entity',
        () => expect(tDailyAuditCompliance, isA<DailyAuditComplianceEntity>()),
      );
      test(
        'should not bring implementation details',
        () => expect(tDailyAuditCompliance.toEntity(),
            isNot(isA<DailyAuditComplianceModel>())),
      );
      test(
        'should return a valid model from JSON',
        () {
          final jsonString = fixtureReader(
              'health_and_safety/models/daily_audit_compliance.json');
          final json = Map<String, dynamic>.from(jsonDecode(jsonString));

          final result = DailyAuditComplianceModel.fromJson(json);

          expect(result, isA<DailyAuditComplianceModel>());
        },
      );
    },
  );
}
