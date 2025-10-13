import '../../domain/entities/cost_defect_details_line_entity .dart';

class CostDefectDetailsLineModel extends CostDefectDetailsLineEntity {
  CostDefectDetailsLineModel({
    required super.line,
    required super.copq,
    required super.concp,
    required super.achievement,
  });

  factory CostDefectDetailsLineModel.fromMap(Map<String, dynamic> map) {
    return CostDefectDetailsLineModel(
      line: map['line'] as String? ?? '',
      copq: map['copq'] as String? ?? '',
      concp: map['concp'] as String? ?? '',
      achievement: map['achievement'] as String? ?? '',
    );
  }
}
