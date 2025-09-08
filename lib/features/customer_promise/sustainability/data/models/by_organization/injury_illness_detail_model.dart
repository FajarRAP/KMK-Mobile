import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/by_organization/injury_illness_detail_entity.dart';

part 'injury_illness_detail_model.g.dart';

@JsonSerializable(explicitToJson: true)
class InjuryIllnessDetailModel {
  final String total;
  final String minor;
  final String medium;
  final String serious;
  @JsonKey(name: 'totalemployee')
  final String totalEmployee;

  InjuryIllnessDetailModel({
    required this.total,
    required this.minor,
    required this.medium,
    required this.serious,
    required this.totalEmployee,
  });

  factory InjuryIllnessDetailModel.fromJson(Map<String, dynamic> json) =>
      _$InjuryIllnessDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$InjuryIllnessDetailModelToJson(this);

  InjuryIllnessDetailEntity toEntity() {
    return InjuryIllnessDetailEntity(
      total: total,
      minor: minor,
      medium: medium,
      serious: serious,
      totalEmployee: totalEmployee,
    );
  }
}
