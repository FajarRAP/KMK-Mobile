import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_defect_qc_accuracy_line_entity .dart';

class CostDefectQcAccuracyLineModel extends CostDefectQcAccuracyLineEntity
    with HiveObjectMixin {
  CostDefectQcAccuracyLineModel({
    required super.line,
    required super.accuracy,
    required super.target,
    required super.achievement,
  });

  factory CostDefectQcAccuracyLineModel.fromMap(Map<String, dynamic> map) {
    return CostDefectQcAccuracyLineModel(
      line: map['line'] as String? ?? '',
      accuracy: map['accuracy'] as String? ?? '',
      target: map['target'] as String? ?? '',
      achievement: map['achievement'] as String? ?? '',
    );
  }

  factory CostDefectQcAccuracyLineModel.fromEntity(
      CostDefectQcAccuracyLineEntity entity) {
    return CostDefectQcAccuracyLineModel(
      line: entity.line,
      accuracy: entity.accuracy,
      target: entity.target,
      achievement: entity.achievement,
    );
  }

  CostDefectQcAccuracyLineEntity toEntity() {
    return CostDefectQcAccuracyLineEntity(
      line: line,
      accuracy: accuracy,
      target: target,
      achievement: achievement,
    );
  }
}
