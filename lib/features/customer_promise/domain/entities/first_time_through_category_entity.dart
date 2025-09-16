import 'package:equatable/equatable.dart';

import 'quality_report_detail_entity.dart';

class FirstTimeThroughCategoryEntity extends Equatable {
  final QualityReportDetailEntity report;
  final List<QualityReportDetailEntity> details;

  const FirstTimeThroughCategoryEntity({
    required this.report,
    required this.details,
  });

  @override
  List<Object?> get props => [report, details];
}
