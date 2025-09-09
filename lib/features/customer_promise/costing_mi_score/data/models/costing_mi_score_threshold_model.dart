import 'dart:convert';

import '../../domain/entities/costing_mi_score_threshold_entity.dart';

class CostingMiScoreThresholdModel {
  final String orgId;
  final String periodMonth;
  final String category;
  final String thresholdName;
  final String thresholdType;
  final int min;
  final int mid;
  final int max;

  CostingMiScoreThresholdModel({
    required this.orgId,
    required this.periodMonth,
    required this.category,
    required this.thresholdName,
    required this.thresholdType,
    required this.min,
    required this.mid,
    required this.max,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orgId': orgId,
      'periodMonth': periodMonth,
      'category': category,
      'thresholdName': thresholdName,
      'thresholdType': thresholdType,
      'min': min,
      'mid': mid,
      'max': max,
    };
  }

  factory CostingMiScoreThresholdModel.fromMap(Map<String, dynamic> map) {
    return CostingMiScoreThresholdModel(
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

  String toJson() => json.encode(toMap());

  factory CostingMiScoreThresholdModel.fromJson(String source) =>
      CostingMiScoreThresholdModel.fromMap(
          json.decode(source) as Map<String, dynamic>);

  CostingMiScoreThresholdEntity toEntity() => CostingMiScoreThresholdEntity(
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
