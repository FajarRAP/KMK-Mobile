import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_detail/concp_detail_line_entity.dart';

class ConcpDetailLineModel {
  final String line;
  final String copq;
  final String concp;
  final String achievement;

  ConcpDetailLineModel({
    required this.line,
    required this.copq,
    required this.concp,
    required this.achievement,
  });

  factory ConcpDetailLineModel.fromMap(Map<String, dynamic> json) =>
      ConcpDetailLineModel(
        line: json["line"],
        copq: json["copq"],
        concp: json["concp"],
        achievement: json["achievement"],
      );

  Map<String, dynamic> toMap() => {
        "line": line,
        "copq": copq,
        "concp": concp,
        "achievement": achievement,
      };

  ConcpDetailLineEntity toEntity() {
    return ConcpDetailLineEntity(
      line: line,
      copq: copq,
      concp: concp,
      achievement: achievement,
    );
  }
}
