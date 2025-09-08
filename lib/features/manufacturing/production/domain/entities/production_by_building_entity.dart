import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_line_entity.dart';

class ProductionByBuildingEntity {
  final ThresholdColor color;
  final List<ProductionLineEntity> lines;

  ProductionByBuildingEntity({required this.color, required this.lines});
}
