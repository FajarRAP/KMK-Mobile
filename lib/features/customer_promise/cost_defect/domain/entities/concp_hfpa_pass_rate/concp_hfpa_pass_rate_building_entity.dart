import 'concp_hfpa_pass_rate_line_entity.dart';

class ConcpHfpaPassRateBuildingEntity {
  final String aGrade;
  final String rework;
  final String target;
  final String achievement;
  final List<ConcpHfpaPassRateLineEntity> line;

  ConcpHfpaPassRateBuildingEntity({
    required this.aGrade,
    required this.rework,
    required this.target,
    required this.achievement,
    required this.line,
  });
}
