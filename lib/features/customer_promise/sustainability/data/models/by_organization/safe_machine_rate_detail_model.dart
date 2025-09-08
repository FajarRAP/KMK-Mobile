import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/by_organization/safe_machine_rate_detail_entity.dart';

part 'safe_machine_rate_detail_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SafeMachineRateDetailModel {
  @JsonKey(name: 'allmachines')
  final String allMachines;
  @JsonKey(name: 'certifiedmachines')
  final String certifiedMachines;
  @JsonKey(name: 'noncertifiedmachines')
  final String nonCertifiedMachines;

  SafeMachineRateDetailModel({
    required this.allMachines,
    required this.certifiedMachines,
    required this.nonCertifiedMachines,
  });

  factory SafeMachineRateDetailModel.fromJson(Map<String, dynamic> json) =>
      _$SafeMachineRateDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$SafeMachineRateDetailModelToJson(this);

  SafeMachineRateDetailEntity toEntity() {
    return SafeMachineRateDetailEntity(
      allMachines: allMachines,
      certifiedMachines: certifiedMachines,
      nonCertifiedMachines: nonCertifiedMachines,
    );
  }
}
