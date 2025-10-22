import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_defect_organization_detail_entity.dart';

class CostDefectOrganizationDetailModel
    extends CostDefectOrganizationDetailEntity with HiveObjectMixin {
  CostDefectOrganizationDetailModel({
    required super.type,
    required super.concp,
    required super.pairs,
  });

  factory CostDefectOrganizationDetailModel.fromMap(Map<String, dynamic> map) {
    return CostDefectOrganizationDetailModel(
      type: map['type'] as String? ?? '',
      concp: map['concp'] as String? ?? '',
      pairs: map['pairs'] as String? ?? '',
    );
  }

  factory CostDefectOrganizationDetailModel.fromEntity(
      CostDefectOrganizationDetailEntity entity) {
    return CostDefectOrganizationDetailModel(
      type: entity.type,
      concp: entity.concp,
      pairs: entity.pairs,
    );
  }

  CostDefectOrganizationDetailEntity toEntity() {
    return CostDefectOrganizationDetailEntity(
      type: type,
      concp: concp,
      pairs: pairs,
    );
  }
}
