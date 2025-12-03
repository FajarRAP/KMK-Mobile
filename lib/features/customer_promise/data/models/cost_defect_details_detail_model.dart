import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_defect_details_detail_entity.dart';
import 'cost_defect_details_line_model.dart';

class CostDefectDetailsDetailModel extends CostDefectDetailsDetailEntity
    with HiveObjectMixin {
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

  factory CostDefectDetailsDetailModel.fromEntity(
      CostDefectDetailsDetailEntity entity) {
    return CostDefectDetailsDetailModel(
      copq: entity.copq,
      concp: entity.concp,
      plan: entity.plan,
      target: entity.target,
      achievement: entity.achievement,
      lines: entity.lines.map(CostDefectDetailsLineModel.fromEntity).toList(),
    );
  }

  CostDefectDetailsDetailEntity toEntity() {
    return CostDefectDetailsDetailEntity(
      copq: copq,
      concp: concp,
      plan: plan,
      target: target,
      achievement: achievement,
      lines: lines
          .map((e) => (e as CostDefectDetailsLineModel).toEntity())
          .toList(),
    );
  }
}
