import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_defect_qc_detection_detail_entity.dart';
import '../../domain/entities/cost_defect_qc_detection_entity.dart';
import 'cost_defect_qc_detection_detail_model.dart';

class CostDefectQcDetectionModel extends CostDefectQcDetectionEntity with HiveObjectMixin {
  CostDefectQcDetectionModel({required super.data});

  factory CostDefectQcDetectionModel.fromMap(Map<String, dynamic> map) {
    final parsedData = <String, CostDefectQcDetectionDetailModel>{};

    map.forEach(
      (key, value) {
        parsedData[key] = CostDefectQcDetectionDetailModel.fromMap(value);
      },
    );

    return CostDefectQcDetectionModel(data: parsedData);
  }

  factory CostDefectQcDetectionModel.fromEntity(
      CostDefectQcDetectionEntity entity) {
    final mappedData = <String, CostDefectQcDetectionDetailModel>{};

    entity.data.forEach(
      (key, value) {
        mappedData[key] = CostDefectQcDetectionDetailModel.fromEntity(value);
      },
    );

    return CostDefectQcDetectionModel(data: mappedData);
  }

  CostDefectQcDetectionEntity toEntity() {
    final mappedData = <String, CostDefectQcDetectionDetailEntity>{};

    data.forEach(
      (key, value) {
        mappedData[key] =
            (value as CostDefectQcDetectionDetailModel).toEntity();
      },
    );

    return CostDefectQcDetectionEntity(data: mappedData);
  }
}
