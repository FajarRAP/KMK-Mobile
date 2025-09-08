import 'package:json_annotation/json_annotation.dart';

import 'production_line_model.dart';

part 'production_by_building_response_model.g.dart';

@JsonSerializable()
class ProductionByBuildingResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<ProductionLineModel>? data;

  ProductionByBuildingResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory ProductionByBuildingResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$ProductionByBuildingResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ProductionByBuildingResponseModelToJson(this);
}
