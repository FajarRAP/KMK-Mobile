import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_defect_qc_accuracy_detail_entity.dart';
import '../../domain/entities/cost_defect_qc_accuracy_entity.dart';
import 'cost_defect_qc_accuracy_detail_model.dart';

class CostDefectQcAccuracyModel extends CostDefectQcAccuracyEntity
    with HiveObjectMixin {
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

  factory CostDefectQcAccuracyModel.fromEntity(
      CostDefectQcAccuracyEntity entity) {
    final parsedData = <String, CostDefectQcAccuracyDetailModel>{};

    entity.data.forEach(
      (key, value) {
        parsedData[key] = CostDefectQcAccuracyDetailModel.fromEntity(value);
      },
    );

    return CostDefectQcAccuracyModel(data: parsedData);
  }

  CostDefectQcAccuracyEntity toEntity() {
    final parsedData = <String, CostDefectQcAccuracyDetailEntity>{};

    data.forEach(
      (key, value) {
        parsedData[key] = (value as CostDefectQcAccuracyDetailModel).toEntity();
      },
    );

    return CostDefectQcAccuracyEntity(data: parsedData);
  }
}
