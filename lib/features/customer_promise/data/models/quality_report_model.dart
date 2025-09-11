import '../../domain/entities/quality_report_entity.dart';
import 'quality_report_detail_model.dart';

class QualityReportModel extends QualityReportEntity {
  const QualityReportModel({
    required super.rate,
    required super.result,
    required super.plan,
    required super.details,
  });

  QualityReportEntity toEntity() {
    return QualityReportEntity(
      rate: rate,
      result: result,
      plan: plan,
      details: details,
    );
  }

  factory QualityReportModel.fromJson(Map<String, dynamic> json) {
    final details = List<Map<String, dynamic>>.from(json['detail']);

    return QualityReportModel(
      rate: json['rate'],
      result: json['result'],
      plan: json['plan'],
      details: details.map(QualityReportDetailModel.fromJson).toList(),
    );
  }
}
