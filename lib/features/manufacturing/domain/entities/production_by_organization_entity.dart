import 'production_building_entity.dart';

class ProductionByOrganizationEntity {
  ProductionByOrganizationEntity({
    required this.organizationId,
    required this.buildings,
  });

  factory ProductionByOrganizationEntity.empty(String organizationId) {
    return ProductionByOrganizationEntity(
      organizationId: organizationId,
      buildings: [],
    );
  }

  final String organizationId;
  final List<ProductionBuildingEntity> buildings;
}
