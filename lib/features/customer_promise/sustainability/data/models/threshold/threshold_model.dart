// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:kmk/features/customer_promise/sustainability/domain/entities/threshold/threshold_entity.dart';

class ThresholdModel {
  final String orgId;
  final String periodMonth;
  final String category;
  final String thresholdName;
  final String thresholdType;
  final int min;
  final int mid;
  final int max;

  ThresholdModel({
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

  factory ThresholdModel.fromMap(Map<String, dynamic> map) {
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

  String toJson() => json.encode(toMap());

  factory ThresholdModel.fromJson(String source) =>
      ThresholdModel.fromMap(json.decode(source) as Map<String, dynamic>);

  ThresholdEntity toEntity() => ThresholdEntity(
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
