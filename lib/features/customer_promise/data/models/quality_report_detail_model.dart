import 'package:hive_ce_flutter/adapters.dart';

import '../../domain/entities/quality_report_detail_entity.dart';

class QualityReportDetailModel extends QualityReportDetailEntity
    with HiveObjectMixin {
  QualityReportDetailModel({
    required super.name,
    required super.rate,
    required super.result,
    required super.plan,
  });

  factory QualityReportDetailModel.fromJson(Map<String, dynamic> json) {
    return QualityReportDetailModel(
      name: json['name'],
      rate: json['rate'],
      result: json['result'],
      plan: json['plan'],
    );
  }

  factory QualityReportDetailModel.fromLineJson(Map<String, dynamic> json) {
    return QualityReportDetailModel(
      name: json['line'],
      rate: json['rate'],
      result: json['result'],
      plan: json['plan'],
    );
  }

  factory QualityReportDetailModel.fromEntity(
      QualityReportDetailEntity entity) {
    return QualityReportDetailModel(
      name: entity.name,
      rate: entity.rate,
      result: entity.result,
      plan: entity.plan,
    );
  }

  QualityReportDetailEntity toEntity() {
    return QualityReportDetailEntity(
      name: name,
      rate: rate,
      result: result,
      plan: plan,
    );
  }
}
