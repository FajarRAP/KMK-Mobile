import 'package:equatable/equatable.dart';

import 'quality_report_detail_entity.dart';

class QualityReportEntity extends Equatable {
  const QualityReportEntity({
    required this.rate,
    required this.result,
    required this.plan,
    required this.details,
  });

  final String rate;
  final num result;
  final num plan;
  final List<QualityReportDetailEntity> details;

  @override
  List<Object?> get props => [rate, result, plan, details];
}
