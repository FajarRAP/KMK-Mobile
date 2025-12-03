import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_defect_qc_detection_line_entity.dart';

class CostDefectQcDetectionLineModel extends CostDefectQcDetectionLineEntity
    with HiveObjectMixin {
  CostDefectQcDetectionLineModel({
    required super.line,
    required super.aGrade,
    required super.rework,
    required super.achievement,
  });

  factory CostDefectQcDetectionLineModel.fromMap(Map<String, dynamic> map) {
    return CostDefectQcDetectionLineModel(
      line: map['line'] as String? ?? '',
      aGrade: map['a-grade'] as String? ?? '',
      rework: map['rework'] as String? ?? '',
      achievement: map['achievement'] as String? ?? '',
    );
  }

  factory CostDefectQcDetectionLineModel.fromEntity(
      CostDefectQcDetectionLineEntity entity) {
    return CostDefectQcDetectionLineModel(
      line: entity.line,
      aGrade: entity.aGrade,
      rework: entity.rework,
      achievement: entity.achievement,
    );
  }

  CostDefectQcDetectionLineEntity toEntity() {
    return CostDefectQcDetectionLineEntity(
      line: line,
      aGrade: aGrade,
      rework: rework,
      achievement: achievement,
    );
  }
}
