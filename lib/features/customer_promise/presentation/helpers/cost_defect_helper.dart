import '../../domain/entities/cost_defect_details_entity.dart';
import '../../domain/entities/cost_defect_qc_accuracy_entity.dart';
import '../../domain/entities/cost_defect_qc_detection_entity.dart';

(List<String>, List<dynamic>) extractCostDefectByType(dynamic costDefect) {
  List<String> keys = [];
  List<dynamic> values = [];

  if (costDefect is CostDefectDetailsEntity) {
    keys = costDefect.data.keys.toList();
    values = costDefect.data.values.toList();
    return (keys, values);
  } else if (costDefect is CostDefectQcDetectionEntity) {
    keys = costDefect.data.keys.toList();
    values = costDefect.data.values.toList();
    return (keys, values);
  } else if (costDefect is CostDefectQcAccuracyEntity) {
    keys = costDefect.data.keys.toList();
    values = costDefect.data.values.toList();
    return (keys, values);
  }

  return (keys, values);
}
