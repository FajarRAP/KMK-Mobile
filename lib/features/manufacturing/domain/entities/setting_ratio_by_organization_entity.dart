class SettingRatioByOrganizationEntity {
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

  final String organizationId;
  final List<BuildingEntity> buildings;
}

class BuildingEntity {
  BuildingEntity({
    required this.building,
    required this.rate,
    required this.result,
    required this.plan,
  });

  final String building;
  final String rate;
  final double result;
  final double plan;
}
