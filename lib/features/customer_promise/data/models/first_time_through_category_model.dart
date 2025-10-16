import 'package:hive_ce/hive.dart';

import '../../domain/entities/first_time_through_category_entity.dart';
import 'quality_report_detail_model.dart';

class FirstTimeThroughCategoryModel extends FirstTimeThroughCategoryEntity
    with HiveObjectMixin {
  FirstTimeThroughCategoryModel({
    required super.report,
    required super.details,
  });

  factory FirstTimeThroughCategoryModel.fromJson(Map<String, dynamic> json) {
    final details = List<Map<String, dynamic>>.from(json['detail']);

    return FirstTimeThroughCategoryModel(
      report: QualityReportDetailModel(
              name: json['building'],
              rate: json['rate'],
              result: json['result'],
              plan: json['plan'])
          .toEntity(),
      details: details
          .map((e) => QualityReportDetailModel.fromLineJson(e).toEntity())
          .toList(),
    );
  }

  factory FirstTimeThroughCategoryModel.fromEntity(
      FirstTimeThroughCategoryEntity entity) {
    return FirstTimeThroughCategoryModel(
      report: QualityReportDetailModel.fromEntity(entity.report),
      details: entity.details
          .map((e) => QualityReportDetailModel.fromEntity(e))
          .toList(),
    );
  }

  FirstTimeThroughCategoryEntity toEntity() =>
      FirstTimeThroughCategoryEntity(report: report, details: details);
}
