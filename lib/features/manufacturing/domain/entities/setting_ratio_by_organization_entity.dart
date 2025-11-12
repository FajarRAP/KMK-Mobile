import 'package:equatable/equatable.dart';

class SettingRatioByOrganizationEntity extends Equatable {
  SettingRatioByOrganizationEntity({
    required this.organizationId,
    required this.buildings,
  });

  factory SettingRatioByOrganizationEntity.empty(String organizationId) {
    return SettingRatioByOrganizationEntity(
      organizationId: organizationId,
      buildings: [],
    );
  }

  SettingRatioByOrganizationEntity copyWith({
    String? organizationId,
    List<BuildingEntity>? buildings,
  }) {
    return SettingRatioByOrganizationEntity(
      organizationId: organizationId ?? this.organizationId,
      buildings: buildings ?? this.buildings,
    );
  }

  final String organizationId;
  final List<BuildingEntity> buildings;

  @override
  List<Object?> get props => [organizationId, buildings];
}

class BuildingEntity extends Equatable {
  const BuildingEntity({
    required this.building,
    required this.rate,
    required this.result,
    required this.plan,
  });

  factory BuildingEntity.empty(String building) {
    return BuildingEntity(
      building: building,
      rate: 'N/A',
      result: 0.0,
      plan: 0.0,
    );
  }

  final String building;
  final String rate;
  final double result;
  final double plan;

  @override
  List<Object?> get props => [building, rate, result, plan];
}
