import 'package:equatable/equatable.dart';

import 'cost_defect_details_line_entity .dart';

class CostDefectDetailsDetailEntity extends Equatable {
  const CostDefectDetailsDetailEntity({
    required this.copq,
    required this.concp,
    required this.plan,
    required this.target,
    required this.achievement,
    required this.lines,
  });

  final String copq;
  final String concp;
  final String plan;
  final String target;
  final String achievement;
  final List<CostDefectDetailsLineEntity> lines;

  @override
  List<Object?> get props => [copq, concp, plan, target, achievement, lines];
}
