import 'package:equatable/equatable.dart';

import 'production_building_entity.dart';

class ProductionByOrganizationEntity extends Equatable {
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

  ProductionByOrganizationEntity copyWith({
    String? organizationId,
    List<ProductionBuildingEntity>? buildings,
  }) {
    return ProductionByOrganizationEntity(
      organizationId: organizationId ?? this.organizationId,
      buildings: buildings ?? this.buildings,
    );
  }

  final String organizationId;
  final List<ProductionBuildingEntity> buildings;

  @override
  List<Object?> get props => [organizationId, buildings];
}
