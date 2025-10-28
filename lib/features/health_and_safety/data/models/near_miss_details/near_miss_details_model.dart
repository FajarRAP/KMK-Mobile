import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../../domain/entities/near_miss_details/near_miss_detail_entity.dart';

class NearMissDetailsModel extends NearMissDetailsEntity with HiveObjectMixin {
  NearMissDetailsModel({
    required super.no,
    required super.caseId,
    required super.occuredDate,
    required super.caseDescription,
    required super.location,
    required super.type,
    required super.personInvolve,
    required super.status,
    required super.updates,
    required super.deadline,
  });

  factory NearMissDetailsModel.fromJson(Map<String, dynamic> json) {
    return NearMissDetailsModel(
      no: json['no'] as int,
      caseId: json['caseId'] as String,
      occuredDate: json['occuredDate'] as String,
      caseDescription: json['caseDescription'] as String,
      location: json['location'] as String,
      type: json['type'] as String,
      personInvolve: json['personInvolve'] as String,
      status: json['status'] as String,
      updates: json['updates'] as String,
      deadline: json['deadline'] as String,
    );
  }

  factory NearMissDetailsModel.fromEntity(NearMissDetailsEntity entity) {
    return NearMissDetailsModel(
      no: entity.no,
      caseId: entity.caseId,
      occuredDate: entity.occuredDate,
      caseDescription: entity.caseDescription,
      location: entity.location,
      type: entity.type,
      personInvolve: entity.personInvolve,
      status: entity.status,
      updates: entity.updates,
      deadline: entity.deadline,
    );
  }

  NearMissDetailsEntity toEntity() {
    return NearMissDetailsEntity(
      no: no,
      caseId: caseId,
      occuredDate: occuredDate,
      caseDescription: caseDescription,
      location: location,
      type: type,
      personInvolve: personInvolve,
      status: status,
      updates: updates,
      deadline: deadline,
    );
  }
}
