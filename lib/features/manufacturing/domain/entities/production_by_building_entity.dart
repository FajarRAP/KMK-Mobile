import 'package:equatable/equatable.dart';

class ProductionByBuildingEntity extends Equatable {
  const ProductionByBuildingEntity({
    required this.line,
    required this.rate,
    required this.result,
    required this.plan,
  });

  final String line;
  final String rate;
  final int result;
  final int plan;

  @override
  List<Object?> get props => [line, rate, result, plan];
}
