import 'package:hive_ce/hive.dart';

import '../../domain/entities/first_time_through_entity.dart';
import 'quality_report_model.dart';

class FirstTimeThroughModel extends FirstTimeThroughEntity
    with HiveObjectMixin {
  FirstTimeThroughModel({
    required super.organizationId,
    required super.firstTimeThrough,
    required super.bottom,
  });

  factory FirstTimeThroughModel.fromJson(
      String organizationId, Map<String, dynamic> json) {
    return FirstTimeThroughModel(
      organizationId: organizationId,
      firstTimeThrough: QualityReportModel.fromJson(json['FTT']),
      bottom: QualityReportModel.fromJson(json['bottom']),
    );
  }

  factory FirstTimeThroughModel.fromEntity(FirstTimeThroughEntity entity) {
    return FirstTimeThroughModel(
      organizationId: entity.organizationId,
      firstTimeThrough: entity.firstTimeThrough,
      bottom: entity.bottom,
    );
  }

  FirstTimeThroughEntity toEntity() {
    return FirstTimeThroughEntity(
      organizationId: organizationId,
      firstTimeThrough: firstTimeThrough,
      bottom: bottom,
    );
  }
}
