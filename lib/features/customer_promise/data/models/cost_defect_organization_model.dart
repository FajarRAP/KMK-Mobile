import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_defect_organization_entity.dart';
import 'cost_defect_organization_detail_model.dart';

class CostDefectOrganizationModel extends CostDefectOrganizationEntity
    with HiveObjectMixin {
  CostDefectOrganizationModel({
    required super.type,
    required super.rate,
    required super.actual,
    required super.target,
    required super.copq,
    required super.details,
  });

  factory CostDefectOrganizationModel.fromMap(Map<String, dynamic> map) {
    return CostDefectOrganizationModel(
      type: map['type'] as String? ?? '',
      rate: map['rate'] as String? ?? '',
      actual: map['actual'] as String? ?? '',
      target: map['target'] as String? ?? '',
      copq: map['copq'] as String? ?? '',
      details: (map['detail'] as List<dynamic>?)
              ?.map((e) => CostDefectOrganizationDetailModel.fromMap(e))
              .toList() ??
          [],
    );
  }

  factory CostDefectOrganizationModel.fromEntity(
      CostDefectOrganizationEntity entity) {
    return CostDefectOrganizationModel(
      type: entity.type,
      rate: entity.rate,
      actual: entity.actual,
      target: entity.target,
      copq: entity.copq,
      details: entity.details
          .map(CostDefectOrganizationDetailModel.fromEntity)
          .toList(),
    );
  }

  static List<CostDefectOrganizationModel> fromList(List data) {
    if (data.isEmpty) return [];
    return data.map((e) => CostDefectOrganizationModel.fromMap(e)).toList();
  }

  CostDefectOrganizationEntity toEntity() {
    return CostDefectOrganizationEntity(
      type: type,
      rate: rate,
      actual: actual,
      target: target,
      copq: copq,
      details: details
          .map((e) => (e as CostDefectOrganizationDetailModel).toEntity())
          .toList(),
    );
  }
}
