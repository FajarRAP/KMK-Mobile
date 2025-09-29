import 'production_building_entity.dart';

class ProductionByOrganizationEntity {
  ProductionByOrganizationEntity({
    required this.organizationId,
    required this.buildings,
  });

  final String organizationId;
  final List<ProductionBuildingEntity> buildings;
}
