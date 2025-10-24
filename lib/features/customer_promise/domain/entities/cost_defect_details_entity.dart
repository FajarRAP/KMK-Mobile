import 'package:equatable/equatable.dart';

import 'cost_defect_details_detail_entity.dart';

class CostDefectDetailsEntity extends Equatable {
  const CostDefectDetailsEntity({required this.data});

  factory CostDefectDetailsEntity.empty() {
    return const CostDefectDetailsEntity(data: {});
  }

  final Map<String, CostDefectDetailsDetailEntity> data;

  @override
  List<Object?> get props => [data];
}
