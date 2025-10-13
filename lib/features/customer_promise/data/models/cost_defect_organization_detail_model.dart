import '../../domain/entities/cost_defect_organization_detail_entity.dart';

class CostDefectOrganizationDetailModel
    extends CostDefectOrganizationDetailEntity {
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
}
