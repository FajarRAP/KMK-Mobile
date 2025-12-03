import 'package:equatable/equatable.dart';

import 'cost_defect_qc_detection_line_entity.dart';

class CostDefectQcDetectionDetailEntity extends Equatable {
  const CostDefectQcDetectionDetailEntity({
    required this.aGrade,
    required this.rework,
    required this.target,
    required this.achievement,
    required this.lines,
  });

  final String aGrade;
  final String rework;
  final String target;
  final String achievement;
  final List<CostDefectQcDetectionLineEntity> lines;

  @override
  List<Object?> get props => [aGrade, rework, target, achievement, lines];
}
