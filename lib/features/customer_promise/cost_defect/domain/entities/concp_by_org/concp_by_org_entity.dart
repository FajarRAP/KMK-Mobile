import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_by_org/concp_by_org_detail_entity.dart';

class ConcpByOrgEntity {
  final String type;
  final String rate;
  final String actual;
  final String target;
  final String copq;
  final List<ConcpByOrgDetailEntity> detail;

  ConcpByOrgEntity({
    required this.type,
    required this.rate,
    required this.actual,
    required this.target,
    required this.copq,
    required this.detail,
  });
}
