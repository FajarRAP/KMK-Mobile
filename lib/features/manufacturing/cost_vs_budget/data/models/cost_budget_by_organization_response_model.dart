import 'package:json_annotation/json_annotation.dart';

import 'cost_budget_type_model.dart';

part 'cost_budget_by_organization_response_model.g.dart';

@JsonSerializable()
class CostBudgetByOrganizationResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<CostBudgetTypeModel>? data;

  CostBudgetByOrganizationResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory CostBudgetByOrganizationResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$CostBudgetByOrganizationResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CostBudgetByOrganizationResponseModelToJson(this);
}
