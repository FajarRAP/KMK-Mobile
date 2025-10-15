import 'package:equatable/equatable.dart';

class DailyAuditComplianceEntity extends Equatable {
  const DailyAuditComplianceEntity({
    required this.category,
    required this.target,
    required this.result,
    required this.achievement,
  });

  final String category;
  final String target;
  final String result;
  final String achievement;

  @override
  List<Object?> get props => [category, target, result, achievement];
}
