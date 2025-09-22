import 'package:equatable/equatable.dart';

import 'quality_report_detail_entity.dart';

class FirstTimeThroughCategoryEntity extends Equatable {
  const FirstTimeThroughCategoryEntity({
    required this.report,
    required this.details,
  });

  final QualityReportDetailEntity report;
  final List<QualityReportDetailEntity> details;

  @override
  List<Object?> get props => [report, details];
}
