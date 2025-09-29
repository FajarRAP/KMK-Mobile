class ThresholdEntity {
  ThresholdEntity({
    required this.orgId,
    required this.periodMonth,
    required this.category,
    required this.thresholdName,
    required this.thresholdType,
    required this.min,
    required this.mid,
    required this.max,
  });

  final String orgId, periodMonth, category, thresholdName, thresholdType;
  final int min, mid, max;
}
