import '../../domain/entities/first_time_through_entity.dart';
import 'quality_report_model.dart';

class FirstTimeThroughModel extends FirstTimeThroughEntity {
  const FirstTimeThroughModel({
    required super.firstTimeThrough,
    required super.bottom,
  });

  FirstTimeThroughEntity toEntity() {
    return FirstTimeThroughEntity(
      firstTimeThrough: firstTimeThrough,
      bottom: bottom,
    );
  }

  factory FirstTimeThroughModel.fromJson(Map<String, dynamic> json) {
    return FirstTimeThroughModel(
      firstTimeThrough: QualityReportModel.fromJson(json['FTT']),
      bottom: QualityReportModel.fromJson(json['bottom']),
    );
  }
}
