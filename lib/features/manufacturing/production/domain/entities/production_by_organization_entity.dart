import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_building_entity.dart';

class ProductionByOrganizationEntity {
  final ThresholdColor color;
  final List<ProductionBuildingEntity> buildings;

  ProductionByOrganizationEntity({
    required this.color,
    required this.buildings,
  });
}
