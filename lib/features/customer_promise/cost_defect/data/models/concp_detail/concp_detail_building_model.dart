import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_detail/concp_detail_building_entity.dart';

import 'concp_detail_line_model.dart';

class ConcpDetailBuildingModel {
  final String copq;
  final String concp;
  final String plan;
  final String target;
  final String achievement;
  final List<ConcpDetailLineModel> line;

  ConcpDetailBuildingModel({
    required this.copq,
    required this.concp,
    required this.plan,
    required this.target,
    required this.achievement,
    required this.line,
  });

  factory ConcpDetailBuildingModel.fromMap(Map<String, dynamic> json) =>
      ConcpDetailBuildingModel(
        copq: json["copq"],
        concp: json["concp"],
        plan: json["plan"],
        target: json["target"],
        achievement: json["achievement"],
        line: List<ConcpDetailLineModel>.from(
            json["line"].map((x) => ConcpDetailLineModel.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "copq": copq,
        "concp": concp,
        "plan": plan,
        "target": target,
        "achievement": achievement,
        "line": List<dynamic>.from(line.map((x) => x.toMap())),
      };

  ConcpDetailBuildingEntity toEntity() {
    return ConcpDetailBuildingEntity(
      copq: copq,
      concp: concp,
      plan: plan,
      target: target,
      achievement: achievement,
      line: line.map((e) => e.toEntity()).toList(),
    );
  }
}
