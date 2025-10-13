import '../../domain/entities/cost_defect_qc_detection_entity.dart';
import 'cost_defect_qc_detection_detail_model.dart';

class CostDefectQcDetectionModel extends CostDefectQcDetectionEntity {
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
}
