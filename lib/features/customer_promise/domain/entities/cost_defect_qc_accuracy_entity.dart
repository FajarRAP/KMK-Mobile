import 'package:equatable/equatable.dart';

import 'cost_defect_qc_accuracy_detail_entity.dart';

class CostDefectQcAccuracyEntity extends Equatable {
  const CostDefectQcAccuracyEntity({required this.data});

  factory CostDefectQcAccuracyEntity.empty() {
    return const CostDefectQcAccuracyEntity(data: {});
  }

  final Map<String, CostDefectQcAccuracyDetailEntity> data;

  @override
  List<Object?> get props => [data];
}
