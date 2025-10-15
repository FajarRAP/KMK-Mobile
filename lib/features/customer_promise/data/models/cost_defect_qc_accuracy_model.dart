import '../../domain/entities/cost_defect_qc_accuracy_entity.dart';
import 'cost_defect_qc_accuracy_detail_model.dart';

class CostDefectQcAccuracyModel extends CostDefectQcAccuracyEntity {
  CostDefectQcAccuracyModel({required super.data});

  factory CostDefectQcAccuracyModel.fromMap(Map<String, dynamic> map) {
    final parsedData = <String, CostDefectQcAccuracyDetailModel>{};

    map.forEach(
      (key, value) {
        parsedData[key] = CostDefectQcAccuracyDetailModel.fromMap(value);
      },
    );

    return CostDefectQcAccuracyModel(data: parsedData);
  }
}
