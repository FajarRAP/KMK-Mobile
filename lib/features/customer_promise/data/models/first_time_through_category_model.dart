import '../../domain/entities/first_time_through_category_entity.dart';
import 'quality_report_detail_model.dart';

class FirstTimeThroughCategoryModel extends FirstTimeThroughCategoryEntity {
  const FirstTimeThroughCategoryModel({
    required super.report,
    required super.details,
  });

  FirstTimeThroughCategoryEntity toEntity() =>
      FirstTimeThroughCategoryEntity(report: report, details: details);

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
}
