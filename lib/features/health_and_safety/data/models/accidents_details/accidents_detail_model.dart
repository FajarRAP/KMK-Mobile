import 'package:hive_ce/hive.dart';

import '../../../domain/entities/accidents_details/accidents_detail_entity.dart';

class AccidentsDetailL2Model extends AccidentsDetailL2Entity
    with HiveObjectMixin {
  AccidentsDetailL2Model({
    required super.no,
    required super.caseId,
    required super.occuredDate,
    required super.caseDescription,
    required super.location,
    required super.type,
    required super.personInvolve,
    required super.status,
    required super.updates,
  });

  factory AccidentsDetailL2Model.fromJson(Map<String, dynamic> json) {
    return AccidentsDetailL2Model(
      no: json['no'] as int? ?? 0,
      caseId: json['caseId'] as String? ?? '',
      occuredDate: json['occuredDate'] as String? ?? '',
      caseDescription: json['caseDescription'] as String? ?? '',
      location: json['location'] as String? ?? '',
      type: json['type'] as String? ?? '',
      personInvolve: json['personInvolve'] as String? ?? '',
      status: json['status'] as String? ?? '',
      updates: json['updates'] as String? ?? '',
    );
  }

  factory AccidentsDetailL2Model.fromEntity(AccidentsDetailL2Entity entity) {
    return AccidentsDetailL2Model(
      no: entity.no,
      caseId: entity.caseId,
      occuredDate: entity.occuredDate,
      caseDescription: entity.caseDescription,
      location: entity.location,
      type: entity.type,
      personInvolve: entity.personInvolve,
      status: entity.status,
      updates: entity.updates,
    );
  }

  AccidentsDetailL2Entity toEntity() {
    return AccidentsDetailL2Entity(
      no: no,
      caseId: caseId,
      occuredDate: occuredDate,
      caseDescription: caseDescription,
      location: location,
      type: type,
      personInvolve: personInvolve,
      status: status,
      updates: updates,
    );
  }
}
