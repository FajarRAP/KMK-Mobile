import 'package:equatable/equatable.dart';

class ThresholdEntity extends Equatable {
  const ThresholdEntity({
    required this.orgId,
    required this.periodMonth,
    required this.category,
    required this.thresholdName,
    required this.thresholdType,
    required this.min,
    required this.mid,
    required this.max,
  });

  factory ThresholdEntity.empty() {
    return const ThresholdEntity(
      orgId: '-',
      periodMonth: '-',
      category: '-',
      thresholdName: '-',
      thresholdType: '-',
      min: -1,
      mid: -1,
      max: -1,
    );
  }

  final String orgId, periodMonth, category, thresholdName, thresholdType;
  final int min, mid, max;

  String get loweredName => thresholdName.toLowerCase();
  String get loweredCategory => category.toLowerCase();

  @override
  List<Object?> get props => [
        orgId,
        periodMonth,
        category,
        thresholdName,
        thresholdType,
        min,
        mid,
        max,
      ];
}
