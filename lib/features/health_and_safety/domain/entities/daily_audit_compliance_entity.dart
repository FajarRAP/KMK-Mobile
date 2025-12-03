import 'package:equatable/equatable.dart';

class DailyAuditComplianceEntity extends Equatable {
  const DailyAuditComplianceEntity({
    required this.category,
    required this.target,
    required this.result,
    required this.achievement,
  });

  factory DailyAuditComplianceEntity.empty() {
    return const DailyAuditComplianceEntity(
      category: '-',
      target: '0',
      result: '0',
      achievement: '0',
    );
  }

  final String category;
  final String target;
  final String result;
  final String achievement;

  @override
  List<Object?> get props => [category, target, result, achievement];
}
