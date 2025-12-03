import 'cost_defect_organization_detail_entity.dart';

class CostDefectOrganizationEntity {
  CostDefectOrganizationEntity({
    required this.type,
    required this.rate,
    required this.actual,
    required this.target,
    required this.copq,
    required this.details,
  });

  final String type;
  final String rate;
  final String actual;
  final String target;
  final String copq;
  final List<CostDefectOrganizationDetailEntity> details;
}
