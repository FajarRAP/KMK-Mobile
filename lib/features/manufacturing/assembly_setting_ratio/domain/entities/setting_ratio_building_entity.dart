import '../../../../../core/enums/enums.dart';

class SettingRatioBuildingEntity {
  final String building;
  final String rate;
  final double result;
  final double plan;
  final ThresholdColor? color;

  SettingRatioBuildingEntity({
    required this.building,
    required this.rate,
    required this.result,
    required this.plan,
    this.color,
  });

  SettingRatioBuildingEntity copyWith({
    String? building,
    String? rate,
    double? result,
    double? plan,
    ThresholdColor? color,
  }) {
    return SettingRatioBuildingEntity(
      building: building ?? this.building,
      rate: rate ?? this.rate,
      result: result ?? this.result,
      plan: plan ?? this.plan,
      color: color ?? this.color,
    );
  }
}
