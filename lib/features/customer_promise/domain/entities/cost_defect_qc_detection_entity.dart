import 'package:equatable/equatable.dart';

import 'cost_defect_qc_detection_detail_entity.dart';

class CostDefectQcDetectionEntity extends Equatable {
  const CostDefectQcDetectionEntity({required this.data});

  factory CostDefectQcDetectionEntity.empty() {
    return const CostDefectQcDetectionEntity(data: {});
  }

  final Map<String, CostDefectQcDetectionDetailEntity> data;

  @override
  List<Object?> get props => [data];
}
