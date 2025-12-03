import 'package:equatable/equatable.dart';

class SettingRatioByBuildingEntity extends Equatable {
  SettingRatioByBuildingEntity({
    required this.line,
    required this.rate,
    required this.result,
    required this.plan,
  });

  final String line;
  final String rate;
  final double result;
  final double plan;

  @override
  List<Object?> get props => [line, rate, result, plan];
}
