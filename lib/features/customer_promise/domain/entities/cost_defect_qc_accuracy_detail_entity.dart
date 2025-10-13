import 'cost_defect_qc_accuracy_line_entity .dart';

class CostDefectQcAccuracyDetailEntity {
  CostDefectQcAccuracyDetailEntity({
    required this.accuracy,
    required this.target,
    required this.achievement,
    required this.lines,
  });

  final String accuracy;
  final String target;
  final String achievement;
  final List<CostDefectQcAccuracyLineEntity> lines;
}
