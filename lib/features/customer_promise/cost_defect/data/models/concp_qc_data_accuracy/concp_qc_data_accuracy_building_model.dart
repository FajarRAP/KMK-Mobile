import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_qc_data_accuracy/concp_qc_data_accuracy_building_entity.dart';

import 'concp_qc_data_accuracy_line_model.dart';

class ConcpQcDataAccuracyBuildingModel {
  final String accuracy;
  final String target;
  final String achievement;
  final List<ConcpQcDataAccuracyLineModel> line;

  ConcpQcDataAccuracyBuildingModel({
    required this.accuracy,
    required this.target,
    required this.achievement,
    required this.line,
  });

  factory ConcpQcDataAccuracyBuildingModel.fromMap(Map<String, dynamic> json) =>
      ConcpQcDataAccuracyBuildingModel(
        accuracy: json["accuracy"],
        target: json["target"],
        achievement: json["achievement"],
        line: List<ConcpQcDataAccuracyLineModel>.from(
            json["line"].map((x) => ConcpQcDataAccuracyLineModel.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "accuracy": accuracy,
        "target": target,
        "achievement": achievement,
        "line": List<dynamic>.from(line.map((x) => x.toMap())),
      };

  ConcpQcDataAccuracyBuildingEntity toEntity() {
    return ConcpQcDataAccuracyBuildingEntity(
      accuracy: accuracy,
      target: target,
      achievement: achievement,
      line: line.map((e) => e.toEntity()).toList(),
    );
  }
}
