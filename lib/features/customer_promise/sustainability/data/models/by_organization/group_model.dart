import 'dart:developer';

import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/customer_promise/sustainability/data/models/by_organization/injury_illness_detail_model.dart';
import 'package:kmk/features/customer_promise/sustainability/data/models/by_organization/ltir_detail_model.dart';
import 'package:kmk/features/customer_promise/sustainability/data/models/by_organization/safe_machine_rate_detail_model.dart';
import 'package:kmk/features/customer_promise/sustainability/data/models/by_organization/safety_facilitator_rate_detail_model.dart';

import '../../../domain/entities/by_organization/group_entity.dart';

part 'group_model.g.dart';

@JsonSerializable(createFactory: false)
class GroupModel {
  final String groupName;
  final String format;
  final String achievement;
  final String actual;
  final String target;
  final Object? detail;

  GroupModel({
    required this.groupName,
    required this.format,
    required this.achievement,
    required this.actual,
    required this.target,
    required this.detail,
  });

  factory GroupModel.fromJson(Map<String, dynamic> json) {
    final groupName = json['groupName'] as String;
    final detailJson = json['detail'];

    Object? parsedDetail;

    if (detailJson is Map<String, dynamic>) {
      switch (groupName) {
        case 'Injury Illness Rate':
          parsedDetail = InjuryIllnessDetailModel.fromJson(detailJson);
          break;
        case 'LTIR':
          parsedDetail = LtirDetailModel.fromJson(detailJson);
          break;
        case 'Safe Machine Rate':
          parsedDetail = SafeMachineRateDetailModel.fromJson(detailJson);
          break;
        case 'Safety Facilitator Rate':
          parsedDetail = SafetyFacilitatorRateDetailModel.fromJson(detailJson);
          break;
        default:
          parsedDetail = null;
      }
    } else {
      parsedDetail = [];
    }
    log('parsedDetail: $parsedDetail');

    return GroupModel(
      groupName: groupName,
      format: json['format'] as String,
      achievement: json['achievement'] as String,
      actual: json['actual'] as String,
      target: json['target'] as String,
      detail: parsedDetail,
    );
  }

  Map<String, dynamic> toJson() => _$GroupModelToJson(this);

  GroupEntity toEntity() {
    return GroupEntity(
      groupName: groupName,
      format: format,
      achievement: achievement,
      actual: actual,
      target: target,
      detail: switch (detail) {
        InjuryIllnessDetailModel _ =>
          (detail as InjuryIllnessDetailModel).toEntity(),
        LtirDetailModel _ => (detail as LtirDetailModel).toEntity(),
        SafeMachineRateDetailModel _ =>
          (detail as SafeMachineRateDetailModel).toEntity(),
        SafetyFacilitatorRateDetailModel _ =>
          (detail as SafetyFacilitatorRateDetailModel).toEntity(),
        _ => detail,
      },
    );
  }
}
