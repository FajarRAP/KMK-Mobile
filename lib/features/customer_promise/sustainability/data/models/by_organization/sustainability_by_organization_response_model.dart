import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/customer_promise/sustainability/data/models/by_organization/sustainability_by_organization_model.dart';

part 'sustainability_by_organization_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SustainabilityByOrganizationResponseModel {
  final String kind;
  final bool error;
  final String message;
  final int code;
  final SustainabilityByOrganizationModel? data;

  SustainabilityByOrganizationResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory SustainabilityByOrganizationResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SustainabilityByOrganizationResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SustainabilityByOrganizationResponseModelToJson(this);
}
