import '../../domain/entities/cost_defect_qc_accuracy_detail_entity.dart';
import 'cost_defect_qc_accuracy_line_model.dart';

class CostDefectQcAccuracyDetailModel extends CostDefectQcAccuracyDetailEntity {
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
}
