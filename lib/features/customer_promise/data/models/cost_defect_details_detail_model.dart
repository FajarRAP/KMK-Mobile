import '../../domain/entities/cost_defect_details_detail_entity.dart';
import 'cost_defect_details_line_model.dart';

class CostDefectDetailsDetailModel extends CostDefectDetailsDetailEntity {
  CostDefectDetailsDetailModel({
    required super.copq,
    required super.concp,
    required super.plan,
    required super.target,
    required super.achievement,
    required super.lines,
  });

  factory CostDefectDetailsDetailModel.fromMap(Map<String, dynamic> map) {
    return CostDefectDetailsDetailModel(
      copq: map['copq'] as String? ?? '',
      concp: map['concp'] as String? ?? '',
      plan: map['plan'] as String? ?? '',
      target: map['target'] as String? ?? '',
      achievement: map['achievement'] as String? ?? '',
      lines: (map['line'] as List<dynamic>?)
              ?.map((e) => CostDefectDetailsLineModel.fromMap(e))
              .toList() ??
          [],
    );
  }
}
