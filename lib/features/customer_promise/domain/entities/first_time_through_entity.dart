import 'package:equatable/equatable.dart';

import 'quality_report_detail_entity.dart';
import 'quality_report_entity.dart';

class FirstTimeThroughEntity extends Equatable {
  const FirstTimeThroughEntity({
    required this.organizationId,
    required this.firstTimeThrough,
    required this.bottom,
  });

  factory FirstTimeThroughEntity.empty(String organizationId) {
    return FirstTimeThroughEntity(
      organizationId: organizationId,
      firstTimeThrough: QualityReportEntity.empty([
        QualityReportDetailEntity.empty('REWORK'),
        QualityReportDetailEntity.empty('FG B-GRADE'),
        QualityReportDetailEntity.empty('FG C-GRADE'),
      ]),
      bottom: QualityReportEntity.empty([
        QualityReportDetailEntity.empty('REWORK'),
        QualityReportDetailEntity.empty('C-GRADE'),
      ]),
    );
  }

  final String organizationId;
  final QualityReportEntity firstTimeThrough;
  final QualityReportEntity bottom;
  // final QualityReportEntity sewing;

  @override
  List<Object?> get props => [organizationId, firstTimeThrough, bottom];
}
