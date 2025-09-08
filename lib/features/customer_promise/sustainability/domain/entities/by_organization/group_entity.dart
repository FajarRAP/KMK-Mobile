// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'injury_illness_detail_entity.dart';
import 'ltir_detail_entity.dart';
import 'safe_machine_rate_detail_entity.dart';
import 'safety_facilitator_rate_detail_entity.dart';

class GroupEntity {
  final String groupName;
  final String format;
  final String achievement;
  final String actual;
  final String target;
  final Object? detail;
  final String? color;

  GroupEntity({
    required this.groupName,
    required this.format,
    required this.achievement,
    required this.actual,
    required this.target,
    required this.detail,
    this.color,
  });

  InjuryIllnessDetailEntity? get injuryIllnessDetailEntity =>
      detail is InjuryIllnessDetailEntity
      ? detail as InjuryIllnessDetailEntity
      : null;

  LtirDetailEntity? get ltirDetailEntity =>
      detail is LtirDetailEntity ? detail as LtirDetailEntity : null;

  SafeMachineRateDetailEntity? get safeMachineRateDetailEntity =>
      detail is SafeMachineRateDetailEntity
      ? detail as SafeMachineRateDetailEntity
      : null;

  SafetyFacilitatorRateDetailEntity? get safetyFacilitatorRateDetailEntity =>
      detail is SafetyFacilitatorRateDetailEntity
      ? detail as SafetyFacilitatorRateDetailEntity
      : null;

  GroupEntity copyWith({
    String? groupName,
    String? format,
    String? achievement,
    String? actual,
    String? target,
    Object? detail,
    String? color,
  }) {
    return GroupEntity(
      groupName: groupName ?? this.groupName,
      format: format ?? this.format,
      achievement: achievement ?? this.achievement,
      actual: actual ?? this.actual,
      target: target ?? this.target,
      detail: detail ?? this.detail,
      color: color ?? this.color,
    );
  }
}
