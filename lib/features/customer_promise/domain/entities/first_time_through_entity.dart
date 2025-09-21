import 'package:equatable/equatable.dart';

import 'quality_report_entity.dart';

class FirstTimeThroughEntity extends Equatable {
  const FirstTimeThroughEntity({
    required this.organizationId,
    required this.firstTimeThrough,
    required this.bottom,
  });

  final String organizationId;
  final QualityReportEntity firstTimeThrough;
  final QualityReportEntity bottom;
  // final QualityReportEntity sewing;

  @override
  List<Object?> get props => [firstTimeThrough];
}
