import 'package:equatable/equatable.dart';

import 'audit_compliance_detail_entity.dart';

class AuditComplianceEntity extends Equatable{
  const AuditComplianceEntity({
    required this.category,
    required this.details,
  });

  final String category;
  final List<AuditComplianceDetailEntity> details;
  
  @override
  List<Object?> get props => [category, details];
}
