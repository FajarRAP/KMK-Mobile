import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../domain/entities/production_by_organization_entity.dart';
import 'production_building_model.dart';

class ProductionByOrganizationModel extends ProductionByOrganizationEntity
    with HiveObjectMixin {
  ProductionByOrganizationModel({
    required super.organizationId,
    required super.buildings,
  });

  factory ProductionByOrganizationModel.fromEntity(
      ProductionByOrganizationEntity entity) {
    return ProductionByOrganizationModel(
      organizationId: entity.organizationId,
      buildings: entity.buildings
          .map((e) => ProductionBuildingModel.fromEntity(e))
          .toList(),
    );
  }

  ProductionByOrganizationEntity toEntity() {
    return ProductionByOrganizationEntity(
      organizationId: organizationId,
      buildings: buildings,
    );
  }
}
