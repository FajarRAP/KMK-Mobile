import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/manufacturing/production/data/models/production_building_model.dart';

part 'production_by_organization_response_model.g.dart';

@JsonSerializable()
class ProductionByOrganizationResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<ProductionBuildingModel>? data;

  ProductionByOrganizationResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory ProductionByOrganizationResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$ProductionByOrganizationResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ProductionByOrganizationResponseModelToJson(this);
}
