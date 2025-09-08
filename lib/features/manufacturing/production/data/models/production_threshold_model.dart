import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_threshold_entity.dart';

part 'production_threshold_model.g.dart';

@JsonSerializable()
class ProductionThresholdModel {
  final String orgId;
  final String periodMonth;
  final String category;
  final String thresholdName;
  final String thresholdType;
  final double min;
  final double mid;
  final double max;

  ProductionThresholdModel({
    required this.orgId,
    required this.periodMonth,
    required this.category,
    required this.thresholdName,
    required this.thresholdType,
    required this.min,
    required this.mid,
    required this.max,
  });

  factory ProductionThresholdModel.fromJson(Map<String, dynamic> json) =>
      _$ProductionThresholdModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductionThresholdModelToJson(this);

  ProductionThresholdEntity toEntity() => ProductionThresholdEntity(
    orgId: orgId,
    periodMonth: periodMonth,
    category: category,
    thresholdName: thresholdName,
    thresholdType: thresholdType,
    min: min,
    mid: mid,
    max: max,
  );
}
