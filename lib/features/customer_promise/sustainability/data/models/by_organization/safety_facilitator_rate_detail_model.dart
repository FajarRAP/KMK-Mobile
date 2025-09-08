import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/entities/by_organization/safety_facilitator_rate_detail_entity.dart';

part 'safety_facilitator_rate_detail_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SafetyFacilitatorRateDetailModel {
  @JsonKey(name: 'certifiedsafetyfacilitator')
  final String certifiedSafetyFacilitator;
  @JsonKey(name: 'totalemployee')
  final String totalEmployee;

  SafetyFacilitatorRateDetailModel({
    required this.certifiedSafetyFacilitator,
    required this.totalEmployee,
  });

  factory SafetyFacilitatorRateDetailModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SafetyFacilitatorRateDetailModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SafetyFacilitatorRateDetailModelToJson(this);

  SafetyFacilitatorRateDetailEntity toEntity() {
    return SafetyFacilitatorRateDetailEntity(
      certifiedSafetyFacilitator: certifiedSafetyFacilitator,
      totalEmployee: totalEmployee,
    );
  }
}
