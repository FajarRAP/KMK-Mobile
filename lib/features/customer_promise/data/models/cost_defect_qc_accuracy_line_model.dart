import '../../domain/entities/cost_defect_qc_accuracy_line_entity .dart';

class CostDefectQcAccuracyLineModel extends CostDefectQcAccuracyLineEntity {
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
}
