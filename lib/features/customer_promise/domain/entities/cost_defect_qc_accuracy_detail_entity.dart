import 'package:equatable/equatable.dart';

import 'cost_defect_qc_accuracy_line_entity .dart';

class CostDefectQcAccuracyDetailEntity extends Equatable {
  const CostDefectQcAccuracyDetailEntity({
    required this.accuracy,
    required this.target,
    required this.achievement,
    required this.lines,
  });

  final String accuracy;
  final String target;
  final String achievement;
  final List<CostDefectQcAccuracyLineEntity> lines;

  @override
  List<Object?> get props => [accuracy, target, achievement, lines];
}
