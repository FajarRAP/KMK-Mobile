import 'package:equatable/equatable.dart';

class QualityReportDetailEntity extends Equatable {
  const QualityReportDetailEntity({
    required this.name,
    required this.rate,
    required this.result,
    required this.plan,
  });

  factory QualityReportDetailEntity.empty(String name) {
    return QualityReportDetailEntity(
      name: name,
      rate: 'N/A',
      result: 0,
      plan: 0,
    );
  }

  final String name;
  final String rate;
  final num result;
  final num plan;

  @override
  List<Object?> get props => [name, rate, result, plan];
}
