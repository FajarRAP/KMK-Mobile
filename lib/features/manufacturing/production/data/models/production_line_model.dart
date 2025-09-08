import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_line_entity.dart';

part 'production_line_model.g.dart';

@JsonSerializable()
class ProductionLineModel {
  final String line;
  final String rate;
  final double result;
  final double plan;

  ProductionLineModel({
    required this.line,
    required this.rate,
    required this.result,
    required this.plan,
  });

  factory ProductionLineModel.fromJson(Map<String, dynamic> json) =>
      _$ProductionLineModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductionLineModelToJson(this);

  ProductionLineEntity toEntity() =>
      ProductionLineEntity(line: line, rate: rate, result: result, plan: plan);
}
