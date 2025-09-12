import 'package:equatable/equatable.dart';

class QualityReportDetailEntity extends Equatable {
  const QualityReportDetailEntity({
    required this.name,
    required this.rate,
    required this.result,
    required this.plan,
  });

  final String name;
  final String rate;
  final num result;
  final num plan;

  @override
  List<Object?> get props => [name, rate, result, plan];
}
