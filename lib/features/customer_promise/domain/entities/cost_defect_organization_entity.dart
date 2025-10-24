import 'package:equatable/equatable.dart';

import 'cost_defect_organization_detail_entity.dart';

class CostDefectOrganizationEntity extends Equatable {
  const CostDefectOrganizationEntity({
    required this.type,
    required this.rate,
    required this.actual,
    required this.target,
    required this.copq,
    required this.details,
  });

  factory CostDefectOrganizationEntity.emptyWithDetails(String type) {
    return CostDefectOrganizationEntity(
      type: type,
      rate: 'N/A',
      actual: '-',
      target: '-',
      copq: '-',
      details: [
        CostDefectOrganizationDetailEntity.empty('FG Rework'),
        CostDefectOrganizationDetailEntity.empty('FG B-Grade'),
        CostDefectOrganizationDetailEntity.empty('FG C-Grade'),
        CostDefectOrganizationDetailEntity.empty('Bottom Rework'),
        CostDefectOrganizationDetailEntity.empty('Bottom C-Grade'),
        CostDefectOrganizationDetailEntity.empty('Total'),
      ],
    );
  }

  factory CostDefectOrganizationEntity.empty(String type) {
    return CostDefectOrganizationEntity(
      type: type,
      rate: 'N/A',
      actual: '-',
      target: '-',
      copq: '-',
      details: [],
    );
  }

  final String type;
  final String rate;
  final String actual;
  final String target;
  final String copq;
  final List<CostDefectOrganizationDetailEntity> details;

  @override
  List<Object?> get props => [type, rate, actual, target, copq, details];
}
