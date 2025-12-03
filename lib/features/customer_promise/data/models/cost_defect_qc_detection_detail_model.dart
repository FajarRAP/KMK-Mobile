import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_defect_qc_detection_detail_entity.dart';
import 'cost_defect_qc_detection_line_model.dart';

class CostDefectQcDetectionDetailModel extends CostDefectQcDetectionDetailEntity
    with HiveObjectMixin {
  CostDefectQcDetectionDetailModel({
    required super.aGrade,
    required super.rework,
    required super.target,
    required super.achievement,
    required super.lines,
  });

  factory CostDefectQcDetectionDetailModel.fromMap(Map<String, dynamic> map) {
    return CostDefectQcDetectionDetailModel(
      aGrade: map['a-grade'] as String? ?? '',
      rework: map['rework'] as String? ?? '',
      target: map['target'] as String? ?? '',
      achievement: map['achievement'] as String? ?? '',
      lines: (map['line'] as List<dynamic>?)
              ?.map((e) => CostDefectQcDetectionLineModel.fromMap(e))
              .toList() ??
          [],
    );
  }

  factory CostDefectQcDetectionDetailModel.fromEntity(
      CostDefectQcDetectionDetailEntity entity) {
    return CostDefectQcDetectionDetailModel(
      aGrade: entity.aGrade,
      rework: entity.rework,
      target: entity.target,
      achievement: entity.achievement,
      lines:
          entity.lines.map(CostDefectQcDetectionLineModel.fromEntity).toList(),
    );
  }

  CostDefectQcDetectionDetailEntity toEntity() {
    return CostDefectQcDetectionDetailEntity(
      aGrade: aGrade,
      rework: rework,
      target: target,
      achievement: achievement,
      lines: lines
          .map((e) => (e as CostDefectQcDetectionLineModel).toEntity())
          .toList(),
    );
  }
}
