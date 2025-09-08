// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'safe_machine_rate_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SafeMachineRateDetailModel _$SafeMachineRateDetailModelFromJson(
  Map<String, dynamic> json,
) => SafeMachineRateDetailModel(
  allMachines: json['allmachines'] as String,
  certifiedMachines: json['certifiedmachines'] as String,
  nonCertifiedMachines: json['noncertifiedmachines'] as String,
);

Map<String, dynamic> _$SafeMachineRateDetailModelToJson(
  SafeMachineRateDetailModel instance,
) => <String, dynamic>{
  'allmachines': instance.allMachines,
  'certifiedmachines': instance.certifiedMachines,
  'noncertifiedmachines': instance.nonCertifiedMachines,
};
