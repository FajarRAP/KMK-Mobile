import 'package:equatable/equatable.dart';

class TargetEntity extends Equatable {
  const TargetEntity({
    required this.organizationId,
    required this.periodMonth,
    required this.category,
    required this.targetName,
    required this.yearTarget,
    required this.monthTarget,
  });

  final String organizationId;
  final String periodMonth;
  final String category;
  final String targetName;
  final num yearTarget;
  final num monthTarget;

  @override
  List<Object?> get props => [
        organizationId,
        periodMonth,
        category,
        targetName,
        yearTarget,
        monthTarget,
      ];
}
