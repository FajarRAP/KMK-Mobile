import 'concp_detail_line_entity.dart';

class ConcpDetailBuildingEntity {
  final String copq;
  final String concp;
  final String plan;
  final String target;
  final String achievement;
  final List<ConcpDetailLineEntity> line;

  ConcpDetailBuildingEntity({
    required this.copq,
    required this.concp,
    required this.plan,
    required this.target,
    required this.achievement,
    required this.line,
  });
}
