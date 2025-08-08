enum TresholdColor { red, yellow, green, grey }

class TresholdEntity {
  final String orgId;
  final String periodMonth;
  final String category;
  final String thresholdName;
  final String thresholdType;
  final int min;
  final int mid;
  final int max;

  TresholdEntity({
    required this.orgId,
    required this.periodMonth,
    required this.category,
    required this.thresholdName,
    required this.thresholdType,
    required this.min,
    required this.mid,
    required this.max,
  });
}
