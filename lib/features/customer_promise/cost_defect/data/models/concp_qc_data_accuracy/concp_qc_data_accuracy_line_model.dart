import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_qc_data_accuracy/concp_qc_data_accuracy_line_entity.dart';

class ConcpQcDataAccuracyLineModel {
  final String line;
  final String accuracy;
  final String target;
  final String achievement;

  ConcpQcDataAccuracyLineModel({
    required this.line,
    required this.accuracy,
    required this.target,
    required this.achievement,
  });

  factory ConcpQcDataAccuracyLineModel.fromMap(Map<String, dynamic> json) =>
      ConcpQcDataAccuracyLineModel(
        line: json["line"],
        accuracy: json["accuracy"],
        target: json["target"],
        achievement: json["achievement"],
      );

  Map<String, dynamic> toMap() => {
        "line": line,
        "accuracy": accuracy,
        "target": target,
        "achievement": achievement,
      };

  ConcpQcDataAccuracyLineEntity toEntity() {
    return ConcpQcDataAccuracyLineEntity(
      line: line,
      accuracy: accuracy,
      target: target,
      achievement: achievement,
    );
  }
}
