import '../../domain/entities/cost_defect_qc_detection_detail_entity.dart';
import 'cost_defect_qc_detection_line_model.dart';

class CostDefectQcDetectionDetailModel
    extends CostDefectQcDetectionDetailEntity {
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
}
