import 'package:equatable/equatable.dart';

class AuditComplianceDetailEntity extends Equatable {
  const AuditComplianceDetailEntity({
    required this.name,
    required this.result,
  });

  final String name;
  final String result;

  @override
  List<Object?> get props => [name, result];
}
