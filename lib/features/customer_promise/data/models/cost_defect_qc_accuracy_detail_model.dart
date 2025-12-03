import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_defect_qc_accuracy_detail_entity.dart';
import 'cost_defect_qc_accuracy_line_model.dart';

class CostDefectQcAccuracyDetailModel extends CostDefectQcAccuracyDetailEntity
    with HiveObjectMixin {
  CostDefectQcAccuracyDetailModel({
    required super.accuracy,
    required super.target,
    required super.achievement,
    required super.lines,
  });

  factory CostDefectQcAccuracyDetailModel.fromMap(Map<String, dynamic> map) {
    return CostDefectQcAccuracyDetailModel(
      accuracy: map['accuracy'] as String? ?? '',
      target: map['target'] as String? ?? '',
      achievement: map['achievement'] as String? ?? '',
      lines: (map['line'] as List<dynamic>?)
              ?.map((e) => CostDefectQcAccuracyLineModel.fromMap(e))
              .toList() ??
          [],
    );
  }

  factory CostDefectQcAccuracyDetailModel.fromEntity(
      CostDefectQcAccuracyDetailEntity entity) {
    return CostDefectQcAccuracyDetailModel(
      accuracy: entity.accuracy,
      target: entity.target,
      achievement: entity.achievement,
      lines:
          entity.lines.map(CostDefectQcAccuracyLineModel.fromEntity).toList(),
    );
  }

  CostDefectQcAccuracyDetailEntity toEntity() {
    return CostDefectQcAccuracyDetailEntity(
      accuracy: accuracy,
      target: target,
      achievement: achievement,
      lines: lines
          .map((e) => (e as CostDefectQcAccuracyLineModel).toEntity())
          .toList(),
    );
  }
}
