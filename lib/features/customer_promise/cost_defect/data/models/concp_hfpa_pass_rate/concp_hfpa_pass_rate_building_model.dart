import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_hfpa_pass_rate/concp_hfpa_pass_rate_building_entity.dart';

import 'concp_hfpa_pass_rate_line_model.dart';

class ConcpHfpaPassRateBuildingModel {
  final String aGrade;
  final String rework;
  final String target;
  final String achievement;
  final List<ConcpHfpaPassRateLineModel> line;

  ConcpHfpaPassRateBuildingModel({
    required this.aGrade,
    required this.rework,
    required this.target,
    required this.achievement,
    required this.line,
  });

  factory ConcpHfpaPassRateBuildingModel.fromMap(Map<String, dynamic> json) =>
      ConcpHfpaPassRateBuildingModel(
        aGrade: json["a-grade"],
        rework: json["rework"],
        target: json["target"],
        achievement: json["achievement"],
        line: List<ConcpHfpaPassRateLineModel>.from(
            json["line"].map((x) => ConcpHfpaPassRateLineModel.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "a-grade": aGrade,
        "rework": rework,
        "target": target,
        "achievement": achievement,
        "line": List<dynamic>.from(line.map((x) => x.toMap())),
      };

  ConcpHfpaPassRateBuildingEntity toEntity() {
    return ConcpHfpaPassRateBuildingEntity(
      aGrade: aGrade,
      rework: rework,
      target: target,
      achievement: achievement,
      line: line.map((e) => e.toEntity()).toList(),
    );
  }
}
