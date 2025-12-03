import 'package:equatable/equatable.dart';

class ProductionBuildingEntity extends Equatable {
  ProductionBuildingEntity({
    required this.building,
    required this.rate,
    required this.result,
    required this.plan,
  });

  factory ProductionBuildingEntity.empty(final String building) {
    return ProductionBuildingEntity(
      building: building,
      rate: 'N/A',
      result: 0,
      plan: 0,
    );
  }

  final String building;
  final String rate;
  final int result;
  final int plan;

  @override
  List<Object?> get props => [building, rate, result, plan];
}
