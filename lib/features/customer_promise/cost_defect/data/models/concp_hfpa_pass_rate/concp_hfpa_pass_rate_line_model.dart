import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_hfpa_pass_rate/concp_hfpa_pass_rate_line_entity.dart';

class ConcpHfpaPassRateLineModel {
  final String line;
  final String aGrade;
  final String rework;
  final String achievement;

  ConcpHfpaPassRateLineModel({
    required this.line,
    required this.aGrade,
    required this.rework,
    required this.achievement,
  });

  factory ConcpHfpaPassRateLineModel.fromMap(Map<String, dynamic> json) =>
      ConcpHfpaPassRateLineModel(
        line: json["line"],
        aGrade: json["a-grade"],
        rework: json["rework"],
        achievement: json["achievement"],
      );

  Map<String, dynamic> toMap() => {
        "line": line,
        "a-grade": aGrade,
        "rework": rework,
        "achievement": achievement,
      };

  ConcpHfpaPassRateLineEntity toEntity() {
    return ConcpHfpaPassRateLineEntity(
      aGrade: aGrade,
      rework: rework,
      line: line,
      achievement: achievement,
    );
  }
}
