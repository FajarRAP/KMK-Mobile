import '../../domain/entities/threshold_entity.dart';

class ThresholdModel extends ThresholdEntity {
  ThresholdModel({
    required super.orgId,
    required super.periodMonth,
    required super.category,
    required super.thresholdName,
    required super.thresholdType,
    required super.min,
    required super.mid,
    required super.max,
  });

  factory ThresholdModel.fromJson(Map<String, dynamic> map) {
    return ThresholdModel(
      orgId: map['orgId'] as String,
      periodMonth: map['periodMonth'] as String,
      category: map['category'] as String,
      thresholdName: map['thresholdName'] as String,
      thresholdType: map['thresholdType'] as String,
      min: map['min'] as int,
      mid: map['mid'] as int,
      max: map['max'] as int,
    );
  }

  static List<ThresholdEntity> fromJsonList(List data) {
    if (data.isEmpty) return [];

    return data.map((e) => ThresholdModel.fromJson(e).toEntity()).toList();
  }

  ThresholdEntity toEntity() {
    return ThresholdEntity(
      orgId: orgId,
      periodMonth: periodMonth,
      category: category,
      thresholdName: thresholdName,
      thresholdType: thresholdType,
      min: min,
      mid: mid,
      max: max,
    );
  }
}
