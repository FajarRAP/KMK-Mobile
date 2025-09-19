import 'concp_qc_data_accuracy_line_entity.dart';

class ConcpQcDataAccuracyBuildingEntity {
  final String accuracy;
  final String target;
  final String achievement;
  final List<ConcpQcDataAccuracyLineEntity> line;

  ConcpQcDataAccuracyBuildingEntity({
    required this.accuracy,
    required this.target,
    required this.achievement,
    required this.line,
  });
}
